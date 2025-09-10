--1、先安装Chocolatey
-- Set-ExecutionPolicy Bypass -Scope Process -Force; [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.SecurityProtocolType]::Tls12; iex ((New-Object System.Net.WebClient).DownloadString(\'https://community.chocolatey.org/install.ps1\'))



-- 再安装lua（以管理员权限运行 PowerShell：）
-- choco install lua -y


--之后就可以
--lua workspace.lua


-- 2、检测是否能够执行命令
function executeCommand(command)
    print("执行命令：…".. command)
    local result = os.execute(command)
    if result == 0 then 
        print("命令执行成功！")
    else
        print("命令执行失败！")
    end
end

-- 3、法一 开始安装oh-my-posh
print("正在安装 oh-my-posh...")
executeCommand('winget install JanDeDobbeleer.OhMyPosh --source winget --scope user --force')



-- --先安装个 Chocolatey
-- local function isChocolateyInstalled()
--     local checkResult = os.execute("choco -v")
--     return checkResult == 0
-- end

-- if not isChocolateyInstalled() then
--     print("由于Chocolatey没有安装，现在开始安装哦~")
--     executeCommand('Set-ExecutionPolicy Bypass -Scope Process -Force; [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.SecurityProtocolType]::Tls12; iex ((New-Object System.Net.WebClient).DownloadString(\'https://community.chocolatey.org/install.ps1\'))')
-- end


-- -- 开始安装oh-my-posh
-- print("现在开始安装：oh-my-posh……")
-- executeCommand('winget install JanDeDobbeleer.OhMyPosh --source winget --scope user --force')



-- 4. 安装 oh-my-posh 字体
print("正在安装 oh-my-posh 字体...")
executeCommand("oh-my-posh font install")

-- 5. 选择安装 FiraCode 字体
print("选择 FiraCode 字体安装...")
executeCommand("oh-my-posh font install FiraCode")

-- 6. 安装 Craver 主题
print("正在安装 Craver 主题...")
executeCommand('Invoke-Expression (oh-my-posh --init --shell pwsh --config "C:\\Program Files (x86)\\oh-my-posh\\themes\\craver.omp.json")')

-- 7. 图标配置
-- 如果主题自带图标，则无需额外配置，否则可以在此进行配置
-- 这里假设主题已自带图标，无需额外安装

print("所有步骤已完成！请重启 PowerShell 以应用更改。")

