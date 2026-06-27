void main(List<String> args) {
  List<String> list = ['a', 'b', 'c'];
  Map<String, int> map = {'a': 1, 'b': 2, 'c': 3};

  printList(list);

  Student<String> s = Student('1');
  print(s.id);
}

T getValue<T>(T value) {
  return value;
}

void printList<T>(List<T> list) {
  for (T item in list) {
    print(item);
  }
}

class Student<T> {
  T id;

  Student(this.id);
}
