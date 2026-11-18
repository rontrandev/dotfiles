local ns = vim.api.nvim_create_namespace("elixir-syntax")
vim.diagnostic.config({ virtual_text = true, update_in_insert = true }, ns)

local parser = [[
case Code.string_to_quoted(IO.read(:stdio, :eof)) do
  {:ok, _} ->
    :ok

  {:error, {location, message, token}} ->
    text = case message do
      {prefix, suffix} -> prefix <> token <> suffix
      prefix -> prefix <> token
    end

    IO.puts("#{location[:line] || 1}\n#{text}")
end
]]

vim.api.nvim_create_autocmd({ "TextChanged", "TextChangedI", "TextChangedP" }, {
  group = vim.api.nvim_create_augroup("ElixirSyntax", { clear = true }),
  callback = function(event)
    local buf = event.buf
    if vim.bo[buf].filetype ~= "elixir" or vim.fn.executable("elixir") == 0 then
      return
    end

    local tick = vim.api.nvim_buf_get_changedtick(buf)
    local function is_current()
      return vim.api.nvim_buf_is_loaded(buf) and vim.api.nvim_buf_get_changedtick(buf) == tick
    end

    vim.defer_fn(function()
      if not is_current() then
        return
      end

      local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
      vim.system(
        { "elixir", "-e", parser },
        {
          stdin = table.concat(lines, "\n"),
          text = true,
          timeout = 3000,
        },
        vim.schedule_wrap(function(result)
          if result.code ~= 0 or not is_current() then
            return
          end

          local line, message = (result.stdout or ""):match("^(%d+)\n(.+)")
          vim.diagnostic.set(ns, buf, line and {
            {
              lnum = math.max(0, math.min(tonumber(line), #lines) - 1),
              col = 0,
              message = vim.trim(message),
              severity = vim.diagnostic.severity.ERROR,
              source = "Elixir",
            },
          } or {})
        end)
      )
    end, 350)
  end,
})
