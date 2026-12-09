# Mkdocs shared options
type mkdocs-flags-1 = [
    --help(-h)  # Show help and exit
    --verbose(-v)  # Enable verbose output
    --quiet(-q)  # Silence warnings
    --version(-V)  # Show the version and exit
    --force  # Force the push to the repository
    --livereload  # Enable the live reloading in the development server (this is the default)
    --no-livereload  # Disable the live reloading in the development server
    --dirtyreload  # Enable the live reloading in the development server, but only re-build files that have changed
]

# Show help and exit
extern "mkdocs" [
	...mkdocs-flags-1
	--clean(-c)					# Remove old site_dir before building (the default)
	--strict(-s)					# Enable strict mode. This will cause MkDocs to abort the build on any warnings
	--theme(-t)					# The theme to use when building your documentation
	...args
]

# Build the MkDocs documentation
extern "mkdocs build" [
	...mkdocs-flags-1
	--clean(-c)					# Remove old site_dir before building (the default)
	--strict(-s)					# Enable strict mode. This will cause MkDocs to abort the build on any warnings
	--theme(-t)					# The theme to use when building your documentation
	...args
]

# Deploy your documentation to GitHub Pages
extern "mkdocs gh-deploy" [
	...mkdocs-flags-1
	--clean(-c)					# Remove old site_dir before building (the default)
	--strict(-s)					# Enable strict mode. This will cause MkDocs to abort the build on any warnings
	--theme(-t)					# The theme to use when building your documentation
	...args
]

# Run the builtin development server
extern "mkdocs serve" [
	...mkdocs-flags-1
	--clean(-c)					# Remove old site_dir before building (the default)
	--strict(-s)					# Enable strict mode. This will cause MkDocs to abort the build on any warnings
	--theme(-t)					# The theme to use when building your documentation
	...args
]