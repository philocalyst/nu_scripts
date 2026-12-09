# Apt-ftparchive shared options
type apt-ftparchive-flags-1 = [
    --help(-h)  # Display help and exit
    --md5  # Generate MD5 sums
    --db(-d)  # Use a binary db
    --quiet(-q)  # Quiet mode
    --delink  # Perform delinking
    --contents  # Perform contents generation
    --source-override(-s)  # Use source override
    --readonly  # Make caching db readonly
    --version(-v)  # Display version and exit
]

# Display help and exit
extern "apt-ftparchive" [
	...apt-ftparchive-flags-1
	...args
]

# Generate package from source
extern "apt-ftparchive packages" [
	...apt-ftparchive-flags-1
	...args
]

# Generate source index file
extern "apt-ftparchive sources" [
	...apt-ftparchive-flags-1
	...args
]

# Generate contents file
extern "apt-ftparchive contents" [
	...apt-ftparchive-flags-1
	...args
]

# Generate release file
extern "apt-ftparchive release" [
	...apt-ftparchive-flags-1
	...args
]

# Remove records
extern "apt-ftparchive clean" [
	...apt-ftparchive-flags-1
	...args
]