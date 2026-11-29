# مثال 717849 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة كما هي، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter late, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717849-words-late-same-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("pencil"), ["pencil"], "حالة 2")
تأكد_يساوي(ف("over star quick tree planet"), ["planet", "tree", "quick", "star", "over"], "حالة 3")
تأكد_يساوي(ف("orange the stone window silver cloud loop eye"), ["silver", "window", "stone", "the", "orange"], "حالة 4")
تأكد_يساوي(ف("the loop summer radar quick jumps"), ["quick", "radar", "summer", "the"], "حالة 5")
