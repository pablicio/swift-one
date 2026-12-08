#if compiler(>=6.4)
print("compilador 6.4 ou mais novo")
#else
print("compilador anterior")
#endif

#if swift(>=6)
print("modo de linguagem 6")
#else
print("modo de linguagem 5")
#endif
