# Quilt shared options
type quilt-flags-1 = [
    --version  # Show version
    --quiltrc  # Give the config file to use
    --trace  # Runs the command in bash trace mode (-x). For internal debugging
]

# Show help
extern "quilt" [
	...quilt-flags-1
	...args
]

# Fork the topmost patch
extern "quilt fork" [
	...quilt-flags-1
	...args
]

# Generates a dot directed graph of patch dependencies
extern "quilt graph" [
	...quilt-flags-1
	...args
]

# Grep through source files recursively
extern "quilt grep" [
	...quilt-flags-1
	...args
]

# Print/change the header of the topmost/given patch
extern "quilt header" [
	...quilt-flags-1
	...args
]

# Print the names of all patches in the series file
extern "quilt series" [
	...quilt-flags-1
	...args
]

# Take a snapshot of the current working state
extern "quilt snapshot" [
	...quilt-flags-1
	...args
]

# Prints name of the topmost patch in the current stack of applied patches
extern "quilt top" [
	...quilt-flags-1
	...args
]

# Upgrade meta-data in a working tree to the current version of quilt
extern "quilt upgrade" [
	...quilt-flags-1
	...args
]