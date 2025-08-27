import UIKit

// Define errors for out of bounds and no root
enum SquareRootError: Error {
    case outOfBounds
    case noRoot
}

func integerSquareRoot(of number: Int) throws -> Int {
    // Check bounds
    guard number >= 1 && number <= 10_000 else {
        throw SquareRootError.outOfBounds
    }

    // Brute-force from 1 through 100 (because 100^2 = 10,000)
    for i in 1...100 {
        if i * i == number {
            return i
        }
    }

    // If no match is found
    throw SquareRootError.noRoot
}
