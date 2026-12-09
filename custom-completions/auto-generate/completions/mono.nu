# Mono ECMA-CLI runtime and JIT engine
extern "mono" [
    --help(-h)                      # Show help
    --version(-V)                   # Show version
    --aot-path: path                # Additional directories to search for AOT images
    --attach: string@[disable]      # Disable the attach functionality
    --config: path                  # Read configuration from file instead of using default one
    --gc: string@[boehm sgen]       # Use the Garbage Collector engine
    --gc-debug: string              # Specify MONO_GC_DEBUG environment variable value
    --gc-params: string             # Specify MONO_GC_PARAMS environment variable value
    --interpreter                   # Use Mono interpreter to execute a given assembly
    --hybrid-aot                    # Run assemblies that have been stripped of IL
    --llvm                          # Use the LLVM optimization and code generation engine
    --ffast-math                    # Use Mono and LLVM aggressive floating point optimizations
    --response: path                # Use a response file
    --server                        # Optimize the virtual machine for server operations
    --use-map-jit                   # Generate code using MAP_JIT on macOS
    --profile: string               # Use a profiler module with the given arguments
    --trace: string                 # Show method names as they are invoked
    --no-x86-stack-align            # Do not align stack frames on the x86 architecture
    --jitmap                        # Generate a JIT method map in /tmp/perf-PID.map
    --bisect: string                # Automatic optimization bug bisector specification
    --break: string                 # Insert breakpoint at method
    --breakonex                     # Use a breakpoint on exceptions
    --compile-all                   # Compile all the methods in an assembly
    --verbose(-v)                   # Show more messages
    ...args: path
]