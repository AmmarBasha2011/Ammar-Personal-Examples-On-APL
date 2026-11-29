# مثال 454481 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map same, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454481-words-nothe-same-join.apl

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
    لو w != "the":
      r.أضف(w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("yellow"), "yellow", "حالة 2")
تأكد_يساوي(ف("ocean brown summer stone noon"), "ocean brown summer stone noon", "حالة 3")
تأكد_يساوي(ف("over silver radar list data"), "over silver radar list data", "حالة 4")
تأكد_يساوي(ف("rocket lazy silver noon stone item window tent item"), "rocket lazy silver noon stone item window tent item", "حالة 5")
