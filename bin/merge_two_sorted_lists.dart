void main() {
  ListNode list1 = ListNode();
  list1.append(1);
  list1.append(2);
  list1.append(4);
  ListNode list2 = ListNode();
  list2.append(1);
  list2.append(3);
  list2.append(4);
  // list1.printList();
  // list2.printList();
  mergeTwoLists(list1, list2);
}

ListNode? mergeTwoLists(ListNode? list1, ListNode? list2) {
  List<int> list = [];

  while (list1 != null) {
    list.add(list1.val);
    list1 = list1.next;
  }
  while (list2 != null) {
    list.add(list2.val);
    list2 = list2.next;
  }
  list.sort();
  if (list.isEmpty) return null;

  ListNode? newList = ListNode(list[0]);
  ListNode current = newList;
  for (var i = 1; i < list.length; i++) {
    current.next = ListNode(list[i]);
    current = current.next!;
  }

  return newList;
}

class ListNode {
  int val;
  ListNode? next;
  ListNode? head;
  ListNode([this.val = 0, this.next]);

  void append(int data) {
    final newNode = ListNode(data);
    if (head == null) {
      head = newNode;
      return;
    }
    var current = head;
    while (current?.next != null) {
      current = current!.next;
    }
    current?.next = newNode;
  }

  void printList() {
    if (head == null) {
      'list is empty';
      return;
    }
    ListNode? current = head;
    while (current != null) {
      print(current.val);
      current = current.next;
    }
  }
}
