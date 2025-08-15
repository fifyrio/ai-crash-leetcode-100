import Foundation

class Solution {
    func twoSum(_ nums: [Int], _ target: Int) -> [Int] {
        var mapper: [Int: Int] = [:]
        var result = [Int]()
        for (index, item) in nums.enumerated() {
            if let selected = mapper[target - item] {
                return [selected, index]
            } else {
                mapper[item] = index
            }
        }
        return []
    }
}

print(Solution().twoSum([2,7,11,15], 9))
print(Solution().twoSum([3,2,4], 6))
print(Solution().twoSum([3,3], 6))