# مثال 452809 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق عكس الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter long, map rev, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452809-words-long-rev-join.apl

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
    لو طول(w) > 4:
      r.أضف(w[::-1])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("winter tree"), "retniw", "حالة 2")
تأكد_يساوي(ف("market stone yellow the"), "tekram enots wolley", "حالة 3")
تأكد_يساوي(ف("eye orange rocket pencil stone"), "egnaro tekcor licnep enots", "حالة 4")
تأكد_يساوي(ف("bridge silver quick dog loop rocket"), "egdirb revlis kciuq tekcor", "حالة 5")
