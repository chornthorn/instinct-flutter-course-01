class ParentClass {
  void initState() {
    print('ParentClass initState');
  }
}

class SubClass extends ParentClass {
  @override
  void initState() {
    print('SubClass initState');
    super.initState();
  }
}

void main() {
  SubClass subClass = SubClass();
  subClass.initState();
}
