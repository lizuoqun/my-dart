void main(List<String> args) {
  test();
  onTest(test);
}

/**========================================匿名函数==============================================*/
Function test = () {
  print("匿名函数");
};

void onTest(Function callback) {
  callback();
}

/**========================================箭头函数==============================================*/
int add(int a, int b) => a + b;
