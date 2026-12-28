---@type vim.lsp.Config

local data_dir = vim.fn.stdpath("data")
local jdtls_dir = data_dir .. "/mason/packages/jdtls"

local launcher_jars = vim.fn.glob(
    jdtls_dir .. "/plugins/org.eclipse.equinox.launcher_*.jar",
    false,
    true
)

assert(#launcher_jars > 0, "JDTLS launcher JAR not found")

return {
    --cmd = function(dispatchers, config)
    --    local root_dir = config.root_dir or vim.fn.getcwd()
    --    local project_name = vim.fn.fnamemodify(root_dir, "")
    --    local project_hash = vim.fn.sha256(root_dir)(1, 8)

    --    local workspace_dir = vim.fs.joinpath(
    --        vim.fn.stdpath("cache"),
    --        "jdtls",
    --        project_name .. "-" .. project_hash
    --    )

    --    vim.fn.mkdir(workspace_dir, "p")
    --    print("trying to start the jdtls command")

    --    local command = {
    --        "java",
    --        "-Declipse.application=org.eclipse.jdt.ls.core.id1",
    --        "-Dosgi.bundles.defaultStartLevel=4",
    --        "-Declipse.product=org.eclipse.jdt.ls.core.product",
    --        "-Dlog.protocol=true",
    --        "-Dlog.level=ALL",
    --        "-Xmx1g",
    --        "--add-modules=ALL-SYSTEM",
    --        "--add-opens", "java.base/java.util=ALL-UNNAMED",
    --        "--add-opens", "java.base/java.lang=ALL-UNNAMED",
    --        "-jar", launcher_jars[1],
    --        "-configuration", jdtls_dir .. "/config_win",
    --        "-data", workspace_dir,
    --    }

    --    return vim.lsp.rpc.start(command, dispatchers, config)
    --end,
    cmd = {
        "java",
        "-Declipse.application=org.eclipse.jdt.ls.core.id1",
        "-Dosgi.bundles.defaultStartLevel=4",
        "-Declipse.product=org.eclipse.jdt.ls.core.product",
        "-Dlog.protocol=true",
        "-Dlog.level=ALL",
        "-Xmx1g",
        "--add-modules=ALL-SYSTEM",
        "--add-opens", "java.base/java.util=ALL-UNNAMED",
        "--add-opens", "java.base/java.lang=ALL-UNNAMED",
        "-jar", launcher_jars[1],
        "-configuration", jdtls_dir .. "/config_win",
        "-data", vim.fn.stdpath("cache") .. "/jdtls-workspace-test2",
    },
    filetypes = { "java" },
    root_markers = {
        "mvnw",
        "gradlew",
        "pom.xml",
        "build.gradle",
        "build.gradle.kts",
        "settings.gradle",
        "settings.gradle.kts",
        ".git",
    },
    settings = {
        java = {},
    },
}
