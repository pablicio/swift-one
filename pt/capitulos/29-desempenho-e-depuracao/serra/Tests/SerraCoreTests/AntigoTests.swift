import XCTest
@testable import SerraCore

final class AntigoTests: XCTestCase {
    func testNome() {
        let p = Paciente(nome: "Davi", telefone: nil)
        XCTAssertEqual(p.nome, "Davi")
        XCTAssertNil(p.telefone)
    }
}
