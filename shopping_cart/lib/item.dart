class Item{
  int id;
  String name;

  //Constructor with initializing formal parameter
  Item(this.id, this.name);
  int get itemID => id;
  String get itemName => name;

  @override
  String toString() {
    // TODO: implement toString
    return '$id: $name';
  }

}