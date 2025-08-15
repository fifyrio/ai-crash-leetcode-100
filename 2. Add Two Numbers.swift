import Foundation

/**
 * Definition for singly-linked list.
 * */
public class ListNode {
    public var val: Int
    public var next: ListNode?
    public init() { self.val = 0; self.next = nil; }
    public init(_ val: Int) { self.val = val; self.next = nil; }
    public init(_ val: Int, _ next: ListNode?) { self.val = val; self.next = next; }
}
 
class Solution {
    func addTwoNumbers(_ l1: ListNode?, _ l2: ListNode?) -> ListNode? {
        var h1 = l1
        var h2 = l2
        var carry: Int = 0
        var dummy = ListNode(0)
        var tail: ListNode? = dummy
        
        while h1 != nil || h2 != nil || carry != 0 {
            let sum = (h1?.val ?? 0) + (h2?.val ?? 0) + carry
            carry = sum / 10
            tail?.next = ListNode(sum % 10)
            
            tail = tail?.next
            h1 = h1?.next
            h2 = h2?.next
        }
        return dummy.next
    }
}

let result = Solution().addTwoNumbers(.init(2, .init(4, .init(3))), .init(5, .init(6, .init(4))))
print("ww: \(result)")

// 联想:
// 这里是遍历一个链表，如何遍历其他的数据结构[数据结构遍历方法总结.md](数据结构遍历方法总结.md)

// 这里相当于是将数组转换成链表，数组转为栈，数组转为优先队列，数组转为二叉搜索树
