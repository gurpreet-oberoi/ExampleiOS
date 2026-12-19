
import XCTest
@testable import ExampleCICD

final class CalculatorViewModelTests: XCTestCase {

    var viewModel: CalculatorViewModel!

    override func setUp() {
        super.setUp()
        viewModel = CalculatorViewModel()
    }

    override func tearDown() {
        viewModel = nil
        super.tearDown()
    }

    // MARK: - Addition

    func testAdd_PositiveNumbers_ReturnsSum() {
        XCTAssertEqual(viewModel.add(val1: 10, val2: 5), 15)
    }

    func testAdd_NegativeNumbers_ReturnsSum() {
        XCTAssertEqual(viewModel.add(val1: -10, val2: -5), -15)
    }

    func testAdd_Zero_ReturnsSameNumber() {
        XCTAssertEqual(viewModel.add(val1: 10, val2: 0), 10)
    }

    // MARK: - Subtraction

    func testSub_PositiveNumbers_ReturnsDifference() {
        XCTAssertEqual(viewModel.sub(val1: 10, val2: 5), 5)
    }

    func testSub_NegativeResult_ReturnsCorrectDifference() {
        XCTAssertEqual(viewModel.sub(val1: 5, val2: 10), -5)
    }

    func testSub_SameNumbers_ReturnsZero() {
        XCTAssertEqual(viewModel.sub(val1: 10, val2: 10), 0)
    }

    // MARK: - Multiplication

    func testMultiply_PositiveNumbers_ReturnsProduct() {
        XCTAssertEqual(viewModel.multiply(val1: 10, val2: 5), 50)
    }

    func testMultiply_NegativeNumbers_ReturnsPositiveProduct() {
        XCTAssertEqual(viewModel.multiply(val1: -10, val2: -5), 50)
    }

    func testMultiply_ByZero_ReturnsZero() {
        XCTAssertEqual(viewModel.multiply(val1: 10, val2: 0), 0)
    }

    // MARK: - Division

    func testDivide_EvenlyDivisibleNumbers_ReturnsQuotient() {
        XCTAssertEqual(viewModel.divide(val1: 10, val2: 2), 5)
    }

    func testDivide_NegativeNumbers_ReturnsCorrectQuotient() {
        XCTAssertEqual(viewModel.divide(val1: -10, val2: 2), -5)
    }

    func testDivide_IntegerDivision_ReturnsTruncatedResult() {
        XCTAssertEqual(viewModel.divide(val1: 7, val2: 2), 3)
    }
    
    func testSquare_PositiveNumber_ReturnsSquare() {
        XCTAssertEqual(viewModel.square(val: 5), 25)
    }
    
    func testSquare_NegativeNumber_ReturnsSquare() {
        XCTAssertEqual(viewModel.square(val: -4), 16)
    }
}
