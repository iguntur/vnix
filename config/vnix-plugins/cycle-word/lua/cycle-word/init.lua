--- Cycle words through predefined groups.
--- A "swap" is simply a cycle of length 2, so both share one code path.

local api, fn = vim.api, vim.fn

local M = {}

-- Write lowercase only: Title and UPPER variants are generated.
local default_groups = {
	{ "above", "below" },
	{ "before", "after" },
	{ "first", "last" },
	{ "forward", "backward" },
	{ "front", "back" },
	{ "frontend", "backend" },
	{ "left", "right" },
	{ "next", "previous" },
	{ "pass", "fail" },
	{ "start", "end" },
	{ "success", "error" },
	{ "top", "bottom" },
	{ "true", "false" },
	{ "up", "down" },

	{ "nil", "none", "null" },
	{ "play", "stop", "pause" },
}

local user_groups = {}
local lookup -- { [1] = next-word map, [-1] = previous-word map }, built lazily

local variants = {
	function(w)
		return w
	end,
	function(w)
		return (w:gsub("^%l", string.upper))
	end,
	string.upper,
}

local function build()
	local maps = { [1] = {}, [-1] = {} }
	-- User groups come last, so they override the defaults.
	for _, groups in ipairs({ default_groups, user_groups }) do
		for _, group in ipairs(groups) do
			for _, variant in ipairs(variants) do
				local n = #group
				for i = 1, n do
					local word = variant(group[i])
					maps[1][word] = variant(group[i % n + 1])
					maps[-1][word] = variant(group[(i - 2) % n + 1])
				end
			end
		end
	end
	return maps
end

--- Keyword (per 'iskeyword') under the cursor.
--- @return string|nil word, integer|nil start_col, integer|nil end_col (0-based bytes, end exclusive)
local function word_under_cursor()
	local col = api.nvim_win_get_cursor(0)[2]
	-- `\%Nc` anchors the match to the cursor's byte column.
	local pattern = [[\k*\%]] .. (col + 1) .. [[c\k\+]]
	local match = fn.matchstrpos(api.nvim_get_current_line(), pattern)
	local word, s, e = match[1], match[2], match[3]
	if s < 0 then
		return nil
	end
	return word, s, e
end

local function cycle(direction, count)
	local word, s, e = word_under_cursor()
	if not word then
		return
	end

	lookup = lookup or build()
	local map = lookup[direction]
	local new = map[word]
	if not new then
		return
	end
	for _ = 2, count do
		new = map[new] or new
	end

	local row = api.nvim_win_get_cursor(0)[1]
	api.nvim_buf_set_text(0, row - 1, s, row - 1, e, { new })
	-- Stay on the last character of the new word (like `ciw...<Esc>`).
	api.nvim_win_set_cursor(0, { row, s + #new - 1 })
end

-- 'operatorfunc' targets. Going through g@ makes `.` repeat work.
function M._next()
	cycle(1, vim.v.count1)
end
function M._prev()
	cycle(-1, vim.v.count1)
end

local function operator(name)
	vim.go.operatorfunc = "v:lua.require'cycle-word'." .. name
	return "g@l"
end

--- Expression mappings: use with `{ expr = true }`.
function M.next()
	return operator("_next")
end
function M.prev()
	return operator("_prev")
end

--- Optional. @param opts? { groups?: string[][] }
function M.setup(opts)
	user_groups = (opts and opts.groups) or {}
	lookup = nil
end

return M
