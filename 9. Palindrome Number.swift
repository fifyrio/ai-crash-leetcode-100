import Foundation

class Solution {
    func isPalindrome(_ x: Int) -> Bool {
        guard x > 0 else {
            return false
        }
        let s = String(x)
        return String(s.reversed()) == s
    }
}
