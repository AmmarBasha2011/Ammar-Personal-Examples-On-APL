# مثال 190618 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة كما هي، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter evlen, map same, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190618-words-evlen-same-join.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("level"), "", "حالة 2")
تأكد_يساوي(ف("window stone river winter summer level"), "window winter summer", "حالة 3")
تأكد_يساوي(ف("code purple noon cloud dog brown eye summer"), "code purple noon summer", "حالة 4")
تأكد_يساوي(ف("summer market loop summer banana window loop radar summer"), "summer market loop summer banana window loop summer", "حالة 5")
