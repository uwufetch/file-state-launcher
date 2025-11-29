-- constants
local OpenIfHiddenExecutablePath = '' -- program to run if hidden file is detected 
local OpenIfNotHiddenExecutablePath = '' -- normal program to run if file is not hidden
local HiddenFilePath = '' -- path to the hidden file

function os.capture(cmd, raw)
  local f = assert(io.popen(cmd, 'r'))
  local s = assert(f:read('*a'))
  f:close()
  if raw then return s end
  s = string.gsub(s, '^%s+', '')
  s = string.gsub(s, '%s+$', '')
  s = string.gsub(s, '[\n\r]+', ' ')
  return s
end

function IsFileHidden(Path)
    CommandOutput = os.capture('attrib '.. Path .. '| findstr " H "')
    if CommandOutput ~= '' then
        return true
    else
        return false
    end
end

function Main()
    local Hidden = IsFileHidden(HiddenFilePath)
    if Hidden then
        os.execute('start '.. OpenIfHiddenExecutablePath)
    else
        os.execute('start ' .. OpenIfNotHiddenExecutablePath)
    end
end

Main()