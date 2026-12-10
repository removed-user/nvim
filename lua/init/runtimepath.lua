local v = vim.version()
local current_version = string.format('v%d.%d.%d', v.major, v.minor, v.patch)
local runtime_path_root = vim.fn.stdpath 'data' .. '/runtime/'
local runtime_path = runtime_path_root .. '/' .. current_version
-- [[ clone neovim runtime files, in case your distro sucks at shipping good ones ]]

-- Add any versions you want pre-fetched here
local versions_to_fetch = {
  'v0.10.4',
  'v0.11.0',
  'v0.12.0',
  current_version, -- Always ensure the active version is included
}

local function git(...)
  local cmd = { 'git', '-C', runtime_path, ... }
  local out = vim.fn.system(cmd)
  if vim.v.shell_error ~= 0 then
    error(string.format('Git command failed (%s):\n%s', table.concat(cmd, ' '), out))
  end
  return out
end


-- 1. Generate the table of refspecs
local refspecs = vim.tbl_map(function(ver)
  return string.format('+refs/tags/%s:refs/tags/%s', ver, ver)
end, versions)

-- 2. Pass each generated refspec to your git helper
for _, refspec in ipairs(refspecs) do
  git('config', '--add', 'remote.origin.fetch', refspec)
end


if not (vim.uv or vim.loop).fs_stat(runtime_path) then
    local nvimrepo = 'https://github.com/neovim/neovim.git'
    local fetchOpts = '+refs/tags/' .. current_version .. ':refs/tags/' .. current_version
    vim.fn.system { 'git', 'init', runtime_path,}
    vim.fn.system { 'git', '-C', runtime_path, 'sparse-checkout', 'set','runtime' }
        
    vim.fn.system { 'git', '-C', runtime_path, 'config', 'remote.origin.url', nvimrepo }
    vim.fn.system { 'git', '-C', runtime_path, 'config', 'remote.origin.tagOpt', '--no-tags' }
    vim.fn.system { 'git', '-C', runtime_path, 'config', 'remote.origin.fetch', fetchOpts    }


# When extensions.worktreeConfig
# $GIT_DIR/worktrees/<name>/info/sparse-checkout
 
 

    
local clone_out = vim.fn.system {
    'git',
    'clone',
    '--sparse',
    '--depth=1',
    '--filter=blob:none',
    '--branch', current_version,
    nvimrepo,
    runtime_path,
  }
  if vim.v.shell_error ~= 0 then error('Error cloning runtime files for ' .. current_version .. ':\n' .. clone_out) end
end

---@type vim.Option

--[[
local rtp = vim.opt.rtp
rtp:prepend(runtime_path)
--]]

-- vim: ts=2 sts=2 sw=2 et
