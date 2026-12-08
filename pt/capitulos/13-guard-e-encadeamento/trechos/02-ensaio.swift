func f(_ x: Int?) {
    guard let x else {
        print("faltou")
    }
    print(x)
}
