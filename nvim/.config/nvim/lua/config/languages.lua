-- Single source of truth for language support.
--
-- Each entry may provide:
--   lsp      lspconfig server names: installed by Mason and enabled
--   install  lspconfig server names: installed by Mason but enabled elsewhere
--            (rust_analyzer is driven by rustaceanvim)
--   parsers  nvim-treesitter parsers
--   format   conform filetype -> formatter(s)
--   lint     nvim-lint filetype -> linter(s)
--   tools    extra Mason packages (formatters/linters; LSP packages are implied)
--   external toolchains Mason cannot provide, for documentation
--
-- Adding a language here is enough to wire all four layers.

local languages = {
	{
		name = "Editing",
		parsers = { "vim", "vimdoc", "query", "comment", "regex" },
	},
	{
		name = "Lua",
		lsp = { "lua_ls" },
		parsers = { "lua", "luadoc" },
		format = { lua = { "stylua" } },
		tools = { "stylua" },
	},

	-- Systems & compiled
	{
		name = "C / C++ / CUDA",
		lsp = { "clangd" },
		parsers = { "c", "cpp", "cuda" },
		format = {
			c = { "clang-format" },
			cpp = { "clang-format" },
			cuda = { "clang-format" },
		},
		lint = { c = { "clangtidy" }, cpp = { "clangtidy" } },
		tools = { "clang-format", "clang-tidy" },
		external = { "a compiler and compile_commands.json for clangd" },
	},
	{
		name = "Rust",
		install = { "rust_analyzer" },
		parsers = { "rust" },
		format = { rust = { "rustfmt" } },
		external = { "rustup (rust-analyzer, rustfmt, clippy)" },
	},
	{
		name = "Zig",
		lsp = { "zls" },
		parsers = { "zig" },
		format = { zig = { "zigfmt" } },
		external = { "zig" },
	},
	{
		name = "Go",
		lsp = { "gopls" },
		parsers = { "go", "gomod", "gowork", "gosum" },
		format = { go = { "gofumpt", "goimports" } },
		lint = { go = { "golangcilint" } },
		tools = { "gofumpt", "goimports", "golangci-lint" },
		external = { "go" },
	},
	{
		name = "Odin",
		lsp = { "ols" },
		parsers = { "odin" },
		format = { odin = { "odinfmt" } },
		external = { "odin, odinfmt" },
	},
	{
		name = "D",
		lsp = { "serve_d" },
		parsers = { "d" },
		format = { d = { "dfmt" } },
		external = { "dmd or ldc, dfmt" },
	},
	{
		name = "Nim",
		lsp = { "nim_langserver" },
		parsers = { "nim", "nim_format_string" },
		format = { nim = { "nimpretty" } },
		external = { "nim (nimpretty)" },
	},
	{
		name = "Fortran",
		lsp = { "fortls" },
		parsers = { "fortran" },
		format = { fortran = { "fprettify" } },
		lint = { fortran = { "fortitude" } },
		tools = { "fprettify", "fortitude" },
		external = { "gfortran for project builds" },
	},
	{
		name = "Assembly",
		lsp = { "asm_lsp" },
		parsers = { "asm" },
		format = { asm = { "asmfmt" } },
		tools = { "asmfmt" },
	},

	-- Web & JavaScript
	{
		name = "TypeScript / JavaScript / React",
		lsp = { "ts_ls", "eslint", "tailwindcss" },
		parsers = { "javascript", "jsx", "typescript", "tsx" },
		format = {
			javascript = { "prettier" },
			javascriptreact = { "prettier" },
			typescript = { "prettier" },
			typescriptreact = { "prettier" },
		},
		lint = {
			javascript = { "eslint_d" },
			javascriptreact = { "eslint_d" },
			typescript = { "eslint_d" },
			typescriptreact = { "eslint_d" },
		},
		tools = { "prettier", "eslint_d" },
		external = { "node/npm for project dependencies" },
	},
	{
		name = "Vue",
		lsp = { "vue_ls" },
		parsers = { "vue" },
		format = { vue = { "prettier" } },
		lint = { vue = { "eslint_d" } },
	},
	{
		name = "Astro",
		lsp = { "astro" },
		parsers = { "astro" },
		format = { astro = { "prettier" } },
		lint = { astro = { "eslint_d" } },
	},
	{
		name = "HTML / CSS / SCSS",
		lsp = { "html", "cssls" },
		parsers = { "html", "css", "scss" },
		format = {
			html = { "prettier" },
			css = { "prettier" },
			scss = { "prettier" },
		},
		lint = {
			html = { "htmlhint" },
			css = { "stylelint" },
			scss = { "stylelint" },
		},
		tools = { "prettier", "htmlhint", "stylelint" },
	},
	{
		name = "Tailwind CSS",
		lsp = { "tailwindcss" },
	},

	-- Backend & scripting
	{
		name = "Python",
		lsp = { "basedpyright", "ruff" },
		parsers = { "python" },
		format = { python = { "ruff_format" } },
		lint = { python = { "ruff" } },
		external = { "python3" },
	},
	{
		name = "Bash",
		lsp = { "bashls" },
		parsers = { "bash" },
		format = { sh = { "shfmt" }, bash = { "shfmt" } },
		lint = { sh = { "shellcheck" }, bash = { "shellcheck" } },
		tools = { "shfmt", "shellcheck" },
	},
	{
		name = "Fish",
		lsp = { "fish_lsp" },
		parsers = { "fish" },
		format = { fish = { "fish_indent" } },
		lint = { fish = { "fish" } },
		external = { "fish (fish_indent)" },
	},
	{
		name = "Zsh",
		lsp = { "bashls" },
		parsers = { "zsh" },
		lint = { zsh = { "zsh" } },
		external = { "zsh" },
	},
	{
		name = "Perl",
		lsp = { "perlnavigator" },
		parsers = { "perl" },
		format = { perl = { "perltidy" } },
		lint = { perl = { "perlcritic" } },
		external = { "perl, perltidy, perlcritic" },
	},
	{
		name = "Julia",
		lsp = { "julials" },
		parsers = { "julia" },
		external = { "julia, JuliaFormatter.jl" },
	},
	{
		name = "Elixir",
		lsp = { "elixirls" },
		parsers = { "elixir", "eex", "heex" },
		format = { elixir = { "mix" }, eelixir = { "mix" }, heex = { "mix" } },
		external = { "elixir/erlang" },
	},
	{
		name = "Erlang",
		lsp = { "elp" },
		parsers = { "erlang" },
		format = { erlang = { "erlfmt" } },
		external = { "erlang, erlfmt" },
	},

	-- JVM & .NET
	{
		name = "Java",
		lsp = { "jdtls" },
		parsers = { "java", "javadoc" },
		format = { java = { "google-java-format" } },
		lint = { java = { "checkstyle" } },
		tools = { "google-java-format", "checkstyle" },
		external = { "JDK 21+" },
	},
	{
		name = "PowerShell",
		lsp = { "powershell_es" },
		parsers = { "powershell" },
		external = { "pwsh" },
	},

	-- Functional & academic
	{
		name = "OCaml",
		lsp = { "ocamllsp" },
		parsers = { "ocaml", "ocaml_interface", "ocamllex" },
		format = {
			ocaml = { "ocamlformat" },
			ocamlinterface = { "ocamlformat" },
		},
		external = { "opam/dune (ocamllsp, ocamlformat)" },
	},
	{
		name = "Haskell",
		lsp = { "hls" },
		parsers = { "haskell", "haskell_persistent" },
		format = { haskell = { "fourmolu" } },
		lint = { haskell = { "hlint" } },
		tools = { "hlint" },
		external = { "ghc plus cabal or stack (hls, fourmolu)" },
	},

	-- Data & infrastructure
	{
		name = "SQL",
		lsp = { "sqls" },
		parsers = { "sql" },
		format = { sql = { "sqlfluff" } },
		lint = { sql = { "sqlfluff" } },
		tools = { "sqlfluff" },
	},
	{
		name = "CMake",
		lsp = { "cmake" },
		parsers = { "cmake" },
		format = { cmake = { "cmake_format" } },
		lint = { cmake = { "cmake_lint" } },
		tools = { "cmakelang" },
		external = { "cmake" },
	},
	{
		name = "Docker / Compose",
		lsp = { "dockerls", "docker_compose_language_service" },
		parsers = { "dockerfile" },
		format = { dockerfile = { "dockerfmt" } },
		lint = { dockerfile = { "hadolint" } },
		tools = { "dockerfmt", "hadolint" },
		external = { "docker (optional, for builds)" },
	},
	{
		name = "Make",
		parsers = { "make" },
		lint = { make = { "checkmake" } },
		tools = { "checkmake" },
	},
	{
		name = "Kubernetes / Helm",
		lsp = { "helm_ls", "yamlls" },
		parsers = { "helm", "gotmpl", "yaml" },
		format = { yaml = { "yamlfmt" } },
		lint = { yaml = { "yamllint" } },
		tools = { "yamlfmt", "yamllint" },
		external = { "helm" },
	},

	-- Formats & docs
	{
		name = "JSON / JSONC / JSON5",
		lsp = { "jsonls" },
		parsers = { "json", "json5" },
		format = {
			json = { "prettier" },
			jsonc = { "prettier" },
			json5 = { "prettier" },
		},
		lint = {
			json = { "jsonlint" },
		},
		tools = { "prettier", "jsonlint" },
	},
	{
		name = "YAML",
		lsp = { "yamlls" },
		parsers = { "yaml" },
		format = { yaml = { "yamlfmt" } },
		lint = { yaml = { "yamllint" } },
		tools = { "yamlfmt", "yamllint" },
	},
	{
		name = "TOML",
		lsp = { "taplo" },
		parsers = { "toml" },
		format = { toml = { "taplo" } },
		lint = { toml = { "tombi" } },
		tools = { "tombi" },
	},
	{
		name = "XML / SVG",
		lsp = { "lemminx" },
		parsers = { "xml" },
		format = { xml = { "xmlformatter" } },
		tools = { "xmlformatter" },
	},
	{
		name = "Markdown",
		lsp = { "marksman" },
		parsers = { "markdown", "markdown_inline" },
		format = { markdown = { "prettier" } },
		lint = { markdown = { "markdownlint-cli2" } },
		tools = { "prettier", "markdownlint-cli2", "tectonic" },
	},
	{
		name = "LaTeX",
		lsp = { "texlab" },
		parsers = { "latex" },
		format = { tex = { "latexindent" } },
		tools = { "latexindent" },
		external = { "a TeX distribution" },
	},
	{
		name = "Git commit messages",
		parsers = { "gitcommit" },
		lint = { gitcommit = { "gitlint" } },
		tools = { "gitlint" },
	},
}

local M = {}

local function add_unique(out, seen, value)
	if value and not seen[value] then
		seen[value] = true
		out[#out + 1] = value
	end
end

local function collect(field, include)
	local out, seen = {}, {}
	for _, lang in ipairs(languages) do
		for _, value in ipairs(lang[field] or {}) do
			add_unique(out, seen, value)
		end
		for _, value in ipairs((include and lang[include]) or {}) do
			add_unique(out, seen, value)
		end
	end
	return out
end

local function merge_by_filetype(field)
	local out = {}
	for _, lang in ipairs(languages) do
		for ft, list in pairs(lang[field] or {}) do
			out[ft] = out[ft] or {}
			for _, value in ipairs(list) do
				if not vim.tbl_contains(out[ft], value) then
					out[ft][#out[ft] + 1] = value
				end
			end
		end
	end
	return out
end

function M.parsers()
	return collect("parsers")
end

function M.servers()
	return collect("lsp")
end

function M.install_servers()
	return collect("lsp", "install")
end

function M.mason_tools()
	return collect("tools")
end

function M.formatters_by_ft()
	return merge_by_filetype("format")
end

function M.linters_by_ft()
	return merge_by_filetype("lint")
end

function M.external()
	local out = {}
	for _, lang in ipairs(languages) do
		if lang.external then
			out[#out + 1] = { name = lang.name, tools = lang.external }
		end
	end
	return out
end

M.all = languages

return M
