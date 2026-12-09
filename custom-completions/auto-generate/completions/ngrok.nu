# Ngrok shared options
type ngrok-flags-1 = [
    --help
    --inspect  # enable/disable http introspection
    --all  # start all tunnels in the configuration file
    --none  # start running no tunnels
]

# Save authtoken to configuration file
extern "ngrok authtoken" [
	...ngrok-flags-1
	...args
]

# Prints author and licensing information
extern "ngrok credits" [
	...ngrok-flags-1
	...args
]

# Start an HTTP tunnel
extern "ngrok http" [
	...ngrok-flags-1
	...args
]

# Start tunnels by name from the configuration file
extern "ngrok start" [
	...ngrok-flags-1
	...args
]

# Start a TCP tunnel
extern "ngrok tcp" [
	...ngrok-flags-1
	...args
]

# Start a TLS tunnel
extern "ngrok tls" [
	...ngrok-flags-1
	...args
]

# Update ngrok to the latest version
extern "ngrok update" [
	...ngrok-flags-1
	...args
]

# Print the version string
extern "ngrok version" [
	...ngrok-flags-1
	...args
]

# Shows a list of commands or help for one command
extern "ngrok help" [
	...ngrok-flags-1
	...args
]

# 
extern "ngrok" [
	...ngrok-flags-1
	...args
]