//
//  StringExtension.swift
//  String Reverse Extension
//

import Foundation

extension String {
    /// Reverses the string and returns a new reversed string
    func reversed() -> String {
        return String(self.reversed())
    }
    
    /// Reverses the string in place
    mutating func reverse() {
        self = String(self.reversed())
    }
}

// Example usage:
// let originalString = "Hello, World!"
// let reversedString = originalString.reversed()  // Returns "!dlroW ,olleH"
// 
// var mutableString = "Swift"
// mutableString.reverse()  // Changes the string to "tfiwS"