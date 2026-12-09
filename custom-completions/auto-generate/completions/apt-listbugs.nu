# Apt-listbugs shared options
type apt-listbugs-flags-1 = [
    --help(-h)  # Display help and exit
    --severity(-s)  # Set severity
    --tag(-T)  # Tags you want to see
    --stats(-S)  # Bug-status you want to see
    --showless(-l)  # Ignore bugs in your system
    --showgreater(-g)  # Ignore newer bugs than upgrade packages
    --show-downgrade(-D)  # Bugs for downgrade packages
    --hostname(-H)  # Bug Tracking system
    --port(-p)  # Specify port for web interface
    --release-critical(-R)  # Use daily bug report
    --index(-I)  # Use the raw index.db
    --indexdir(-X)  # Specify index dir
    --pin-priority(-P)  # Specify Pin-Priority value
    --title  # Specify the title of rss
    --force-download(-f)  # Retrieve fresh bugs
    --quiet(-q)  # Do not display progress bar
    --cache-dir(-c)  # Specify local cache dir
    --timer(-t)  # Specify the expire cache timer
    --aptconf(-C)  # Specify apt config file
    --force-yes(-y)  # Assume yes to all questions
    --force-no(-n)  # Assume no to all questions
]

# Display help and exit
extern "apt-listbugs" [
	...apt-listbugs-flags-1
	...args
]

# Set severity
extern "apt-listbugs critical grave" [
	...apt-listbugs-flags-1
	...args
]

# Bug-status you want to see
extern "apt-listbugs outstanding 'pending upload' resolved done open" [
	...apt-listbugs-flags-1
	...args
]

# Bug Tracking system
extern "apt-listbugs osdn.debian.or.jp" [
	...apt-listbugs-flags-1
	...args
]

# List bugs from packages
extern "apt-listbugs list" [
	...apt-listbugs-flags-1
	...args
]

# List bugs in rss format
extern "apt-listbugs rss" [
	...apt-listbugs-flags-1
	...args
]
