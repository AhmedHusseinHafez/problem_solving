void main() {
  LinkedList linkedList = LinkedList<int>();
  linkedList.append(1);
  linkedList.append(2);
  linkedList.append(3);
  linkedList.append(4);
  linkedList.append(5);
  reverseList(linkedList.head);
}

class ListNode<T> {
  ListNode(this.data);
  T data;
  ListNode<T>? next;
}

// ListNode? reverseList(ListNode? head) {
//   ListNode? current = head;
//   ListNode? reverseList;
//   while (current != null) {
//     reverseList ??= current;
//     ListNode? newNode = ListNode(current.next);
//     newNode.next = reverseList;

//     current = current.next;
//   }
//   return reverseList;
// }

ListNode<T>? reverseList<T>(ListNode<T>? head) {
  ListNode<T>? prev = null;
  ListNode<T>? current = head;

  while (current != null) {
    final nextNode = current.next; // save next

    current.next = prev; // reverse link
    prev = current; // move prev forward
    current = nextNode; // move current forward
  }

  return prev; // new head
}

class LinkedList<T> {
  ListNode<T>? head;
  void append(T data) {
    final newNode = ListNode<T>(data);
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
    ListNode<T>? current = head;
    while (current != null) {
      print(current.data);
      current = current.next;
    }
  }
}
