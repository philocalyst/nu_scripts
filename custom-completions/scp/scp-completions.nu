# Completions for OpenSSH's `scp` and `sftp`, written in the completion language.
#
# An operand is a local path or `[user@]host:path`: before the colon users and hosts complete from
# the ssh configuration, `known_hosts` and `/etc/hosts` (see `../ssh/ssh-hosts.nu`), after it the
# path is listed on that host over ssh (never prompting, with the line's `-P`, `-i` and `-F`).
# `-J` takes a list of `[user@]host[:port]` targets and `-o` the typed `Keyword=value` options of ssh.
# Load with `use scp-completions.nu *`.

use ../ssh/ssh-hosts.nu *

# A file to copy: a local path, or `[user@]host:path` on a remote host.
type scp-operand = ssh-remote-path | path

# Where sftp connects: `[user@]host[:path]`.
type sftp-destination = ssh-remote-path | ssh-target

# Scp shared options
type scp-flags-1 = [
    (
        -4  # Use IPv4 addresses only
        | -6  # Use IPv6 addresses only
    )?
    -A  # Forward the authentication agent
    -C  # Compress the data
    -c: list<string@ssh-ciphers>  # Ciphers to encrypt the transfer with
    -F: path  # ssh configuration file to use
    -i: string@ssh-identities.file  # Identity file to authenticate with
    -J: list<ssh-target>  # Jump hosts to connect through: [user@]host[:port],…
    -l: int  # Bandwidth limit in Kbit/s
    -o*: ssh-option  # ssh option, as Keyword=value
    -P: int  # Port to connect to
    -p  # Preserve modification times, access times and modes
    -r  # Copy directories recursively
    -S: path  # Program to use for the connection
    -X: string@[nrequests= buffer=]  # SFTP protocol option: nrequests=N or buffer=N
]

# Copy files between hosts over ssh.
export extern scp [
    (
        -3                           # Copy between two remote hosts through this machine
        | -R                         # Copy between two remote hosts directly
    )?
    ...scp-flags-1
    -B                               # Batch mode: never ask for a password or passphrase
    -D: path                         # Path of the sftp server to run (sftp mode)
    (
        -O                           # Use the legacy SCP protocol
        | -s                         # Use the SFTP protocol (the default)
    )?
    (
        -q                           # Quiet mode: no progress meter
        | -v*                        # Verbose mode, repeat for more
    )?
    -T                               # Do not check the file names the server sends
    ...paths: [scp-operand]          # Sources, then the target: a path, or [user@]host:path
]

# Transfer files over an ssh connection, interactively.
export extern sftp [
    ...scp-flags-1
    -a                               # Continue interrupted transfers
    -B: int                          # Size of the buffer for transfers, in bytes
    -b: path                         # File of commands to run, or - for stdin
    -D: string                       # Server command to run directly
    -f                               # Flush files to disk after transfer
    -N                               # Show the progress meter and warnings
    (
        -q                           # Quiet mode
        | -v*                        # Verbose mode, repeat for more
    )?
    -R: int                          # Requests allowed in flight
    -s: string                       # Subsystem, or sftp server program
    destination: sftp-destination    # [user@]host[:path]
]
