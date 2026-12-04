void main () {
  for (var i = 1; i <= 5; i++) {
    print('******');
  }

  for (var i = 1; i <= 5; i++) {
    String bintang = '';
    for (var j = 1; j <= i; j++) {
      print('i ke-$i j ke-$j');
      bintang += '*';
    } 
    print(bintang);
  }
}