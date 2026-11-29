# مثال 717846 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter late, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717846-words-late-same-sorted.apl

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
      r.أضف(w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("purple river"), ["purple", "river"], "حالة 2")
تأكد_يساوي(ف("window code fox ocean tent tent"), ["ocean", "tent", "tent", "window"], "حالة 3")
تأكد_يساوي(ف("over stone summer noon night tent night level"), ["night", "night", "noon", "over", "stone", "summer", "tent"], "حالة 4")
تأكد_يساوي(ف("tent loop eye over jumps item market yellow"), ["market", "over", "tent", "yellow"], "حالة 5")
