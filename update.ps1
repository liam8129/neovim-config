#! Use this script to download and update all plugins.

# Check if es.exe exists. Needed for telescope-everything.nvim. 
try {
    es.exe --version
} catch {
    '`es.exe` doesnt exist. Download it from https://www.voidtools.com/downloads/#cli and add it to system path.'
}

$plugins = (
    "nvim-telescope/telescope.nvim", 
    "nvim-lua/plenary.nvim", 
    "Verf/telescope-everything.nvim"
)

# Update each plugin if found, if not then install it in pack\plugins\start.
foreach ($plugin in $plugins) {
    $pluginName = $plugin.Split('/')[-1]
    $pluginPath = "pack/plugins/start/$pluginName"
    if (Test-Path $pluginPath) {
        Write-Host "Updating $pluginName"
        git -C $pluginPath pull
    } else {
        Write-Host "Installing $pluginName"
        git clone "https://github.com/$plugin" $pluginPath
    }
}