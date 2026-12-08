#if DEBUG
print("modo debug")
#else
print("sem DEBUG")
#endif

#if os(Linux)
print("Linux")
#elseif os(Windows)
print("Windows")
#elseif os(macOS)
print("macOS")
#endif

print(#file.hasSuffix("ensaio.swift"), #line)
