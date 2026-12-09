# GNU Compiler Collection C/C++ compiler
extern "gcc" [
    --help                          # Print help
    --target-help                   # Print a description of target specific options for each tool
    --version                       # Display the version number and copyrights
    --coverage                      # Compile and link code instrumented for coverage analysis
    --param: string                 # Set internal GCC optimization parameter (name=value)
    -x: string@[c c-header cpp-output c++ c++-header assembler none] # Specify the source language
    ...args: path
]
