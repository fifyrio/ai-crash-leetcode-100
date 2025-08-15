import Foundation

class Solution {
    func lengthOfLongestSubstring(_ s: String) -> Int {
        var maxLength = 0
        var charDict: [Character: Int] = [:]
        var start = 0
        
        for (index, char) in Array(s).enumerated() {
            if let preIndex = charDict[char], preIndex >= start {
                start = preIndex + 1
            }
            charDict[char] = index
            maxLength = max(maxLength, index - start + 1)
        }
        
        return maxLength
    }
}

class Solution {
    func lengthOfLongestSubstring(_ s: String) -> Int {
        let arr = Array(s)
        var set = Set<Character>()
        var left = 0, ans = 0

        for right in arr.indices {
            // 如果set中包含当前字符，则移除set中的字符，直到set中不包含当前字符， 不能只用'if'只删除一次
            while set.contains(arr[right]) {
                set.remove(arr[left])
                left += 1
            }
            set.insert(arr[right])
            ans = max(ans, right - left + 1)
        }
        return ans
    }
}
