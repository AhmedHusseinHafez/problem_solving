void main() {
  final list = LinkedList<int>();

  list.append(10);
  list.append(20);
  list.prepend(5);

  list.printList(); // 5 → 10 → 20

  list.delete(10);

  list.printList(); // 5 → 20
}

class Node<T> {
  Node(this.data);
  T data;
  Node<T>? next;
}

class LinkedList<T> {
  Node<T>? head;

  // Add element at the end
  void append(T data) {
    final newNode = Node<T>(data);

    if (head == null) {
      head = newNode;
      return;
    }

    Node<T>? current = head;
    while (current!.next != null) {
      current = current.next;
    }
    current.next = newNode;
  } // Add element at the beginning

  void prepend(T data) {
    final newNode = Node<T>(data);
    newNode.next = head;
    head = newNode;
  }

  // Delete by value
  void delete(T data) {
    if (head == null) return;

    if (head!.data == data) {
      head = head!.next;
      return;
    }

    Node<T>? current = head;
    while (current!.next != null) {
      if (current.next!.data == data) {
        current.next = current.next!.next;
        return;
      }
      current = current.next;
    }
  }

  // Print all nodes
  void printList() {
    Node<T>? current = head;
    final buffer = [];

    while (current != null) {
      buffer.add(current.data.toString());
      current = current.next;
    }

    print(buffer.join(' → '));
  }
}
