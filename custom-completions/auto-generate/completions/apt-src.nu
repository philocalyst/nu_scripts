# Apt-src shared options
type apt-src-flags-1 = [
    --help(-h)  # Display help and exit
    --build(-b)  # Build source packages
    --installdebs(-i)  # Install after build
    --patch(-p)  # Patch local changes
    --here(-c)  # Run on current dir
    --upstream-version  # Omit debian version
    --keep-built(-k)  # Do not del built files
    --no-delete-source(-n)  # Do not del source files
    --version  # Source tree version
    --quiet(-q)  # Output to /dev/null
    --trace(-t)  # Output trace
]

# Display help and exit
extern "apt-src" [
	...apt-src-flags-1
	...args
]

# Update list of source packages
extern "apt-src update" [
	...apt-src-flags-1
	...args
]

# Install source packages
extern "apt-src install" [
	...apt-src-flags-1
	...args
]

# Upgrade source packages
extern "apt-src upgrade" [
	...apt-src-flags-1
	...args
]

# Remove source packages
extern "apt-src remove" [
	...apt-src-flags-1
	...args
]

# Build source packages
extern "apt-src build" [
	...apt-src-flags-1
	...args
]

# Clean source packages
extern "apt-src clean" [
	...apt-src-flags-1
	...args
]

# Detect known source tree
extern "apt-src import" [
	...apt-src-flags-1
	...args
]

# List installed source package\(s\)
extern "apt-src list" [
	...apt-src-flags-1
	...args
]

# Root source tree
extern "apt-src location" [
	...apt-src-flags-1
	...args
]

# Version of source package
extern "apt-src version" [
	...apt-src-flags-1
	...args
]

# Name of the source package
extern "apt-src name" [
	...apt-src-flags-1
	...args
]