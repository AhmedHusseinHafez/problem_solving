class ListNode {
  int val;
  ListNode? next;
  ListNode(this.val, [this.next]);
}

bool hasCycle(ListNode? head) {
  if (head == null || head.next == null) return false;

  ListNode? slow = head;
  ListNode? fast = head;

  while (fast != null && fast.next != null) {
    slow = slow!.next; // move 1 step
    fast = fast.next!.next; // move 2 steps
    if (slow == fast) {
      return true; // cycle detected
    }
  }

  return false; // no cycle
}

void main() {
  // Example: create cycle
  var node1 = ListNode(3);
  var node2 = ListNode(2);
  var node3 = ListNode(0);
  var node4 = ListNode(-4);

  node1.next = node2;
  node2.next = node3;
  node3.next = node4;
  node4.next = node2; // create cycle

  print(hasCycle(node1)); // true
}
