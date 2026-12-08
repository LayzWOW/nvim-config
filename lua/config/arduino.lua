-- Arduino build & flash helper commands for Neovim
local M = {}

local function get_sketch_dir()
  local file = vim.api.nvim_buf_get_name(0)
  if file:match("%.ino$") or file:match("%.cpp$") or file:match("%.h$") then
    return vim.fs.dirname(file)
  end
  return vim.fn.getcwd()
end

-- Default FQBN and port (matches MKR WAN 1310)
local default_fqbn = "arduino:samd:mkrwan1310"
local default_port = "/dev/ttyACM0"

function M.compile(fqbn)
  fqbn = fqbn or default_fqbn
  local dir = get_sketch_dir()
  vim.cmd("w")
  vim.notify("Compiling " .. vim.fs.basename(dir) .. " (" .. fqbn .. ")...", vim.log.levels.INFO)
  local cmd = string.format("arduino-cli compile --fqbn %s %s", fqbn, vim.fn.shellescape(dir))
  vim.fn.jobstart(cmd, {
    stdout_buffered = true,
    stderr_buffered = true,
    on_stdout = function(_, data)
      if data and #data > 0 and data[1] ~= "" then
        print(table.concat(data, "\n"))
      end
    end,
    on_stderr = function(_, data)
      if data and #data > 0 and data[1] ~= "" then
        vim.notify(table.concat(data, "\n"), vim.log.levels.WARN)
      end
    end,
    on_exit = function(_, code)
      if code == 0 then
        vim.notify("✔ Compilation successful!", vim.log.levels.INFO)
      else
        vim.notify("✖ Compilation failed with exit code " .. code, vim.log.levels.ERROR)
      end
    end,
  })
end

function M.upload(port, fqbn)
  port = port or default_port
  fqbn = fqbn or default_fqbn
  local dir = get_sketch_dir()
  vim.cmd("w")
  vim.notify("Uploading " .. vim.fs.basename(dir) .. " to " .. port .. "...", vim.log.levels.INFO)
  local cmd = string.format("arduino-cli upload -p %s --fqbn %s %s", port, fqbn, vim.fn.shellescape(dir))
  vim.fn.jobstart(cmd, {
    stdout_buffered = true,
    stderr_buffered = true,
    on_stdout = function(_, data)
      if data and #data > 0 and data[1] ~= "" then
        print(table.concat(data, "\n"))
      end
    end,
    on_stderr = function(_, data)
      if data and #data > 0 and data[1] ~= "" then
        vim.notify(table.concat(data, "\n"), vim.log.levels.WARN)
      end
    end,
    on_exit = function(_, code)
      if code == 0 then
        vim.notify("✔ Upload successful!", vim.log.levels.INFO)
      else
        vim.notify("✖ Upload failed! Double-tap reset if in bad bootloader state.", vim.log.levels.ERROR)
      end
    end,
  })
end

return M
