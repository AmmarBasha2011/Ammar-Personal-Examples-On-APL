# مثال 980935 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق عكس الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter late, map rev, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980935-words-late-rev-join.apl

# نقسم الجملة لكلمات
# نفلتر ونحوّل ونجمع

دالة تأكد_يساوي(فعلي, متوقع, اسم):
  لو فعلي != متوقع:
    اطبع "فشل:", اسم
    اطبع "  متوقع:", متوقع
    اطبع "  فعلي:", فعلي
    قياسي_نظام_اخرج(1)
  اطبع "ناجح:", اسم

دالة ف(s):
  r = []
  لكل w في s.تقسيم():
    لو w[0] >= "m":
      r.أضف(w[::-1])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("noon orange noon"), "noon egnaro noon", "حالة 2")
تأكد_يساوي(ف("market window list cloud silver window"), "tekram wodniw revlis wodniw", "حالة 3")
تأكد_يساوي(ف("ocean night orange planet noon stone"), "naeco thgin egnaro tenalp noon enots", "حالة 4")
تأكد_يساوي(ف("apple moon cloud the forest dog planet"), "noom eht tenalp", "حالة 5")
