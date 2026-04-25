-- /cm/shared/modulefiles/slurmjob-diag.lua
help([[Gemini Slurm Diagnostic Tool]])

local home     = os.getenv("HOME")
local env_path = home .. "/.gemini/.env"

-- Check if file exists using a shell test
local file_exists = capture("test -f " .. env_path .. " && echo 'yes' || echo 'no'"):gsub("%s+", "")

if file_exists == "yes" then
    -- Extract the key using grep and cut
    -- We use 'head -n 1' just in case there are multiple lines
    local key = capture("grep GOOGLE_API_KEY " .. env_path .. " | cut -d'=' -f2 | head -n 1"):gsub("%s+", "")
    
    if key ~= "" then
        -- Set BOTH variables so the CLI tool is happy
        setenv("GOOGLE_API_KEY", key)
        setenv("GEMINI_API_KEY", key)
    end
else
    LmodMessage("\n[!] Gemini API Key not found. Please run: gemini-setup\n")
end

prepend_path("PATH", "/cm/shared/apps/slurmjob-diag")
