void main() {
  Future future = Future(() {
    return 42;
  });

  future
      .then((value) {
        print("then1----$value");
        return "hello";
      })
      .then((value) {
        // throw Exception("Error");
        print("then2----$value");
      });

  future.catchError((error) {
    print("error-------$error");
  });

  test();
}

void test() async {
  try {
    await Future(() {
      return 42;
    });

    await Future.delayed(Duration(seconds: 3));

    print('await等待完成');
  } catch (e) {
    print('catch捕获异常----$e');
  }
}
