class ProductRequset {
  String? title;

  ProductRequset({required this.title});

   Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['title'] = title;
    return data;
  }
}