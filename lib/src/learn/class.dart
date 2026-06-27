void main(List<String> args) {
  Person p = new Person('张三', 18);
  p.printInfo();

  Person p2 = new Person.init('张三');
  p2.printInfo();

  Child c = new Child('张三Child', 21);
  c.printInfo();
  c.sing(c.name);
}

class Person {
  // 都改成_name、_age改成私有属性，外部不能直接修改，只能通过类提供的对应的get、set方法进行获取、修改 [lombok @Data]
  String name;
  int age;

  Person(this.name, this.age);

  Person.init(this.name, [this.age = 18]);

  void printInfo() {
    print('Name: $name, Age: $age');
  }

  // 私有方法
  void _printInfo() {
    print('Name: $name, Age: $age');
  }
}

// 混入
mixin Song {
  void sing(String name) {
    print('$name 在唱歌');
  }
}

// 继承 构造+super
class Child extends Person with Song {
  Child(String name, int age) : super(name, age);

  // 重写
  @override
  void printInfo() {
    print('Child - Name: $name, Age: $age');
  }
}

// 抽象类，通过implements继承并且实现内部所有方法
abstract class Pay {
  void pay();
}

class WxPay implements Pay {
  @override
  void pay() {
    print('微信支付');
  }
}
