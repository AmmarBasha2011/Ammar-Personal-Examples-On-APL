# مثال 717519 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter nothe, map same, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717519-words-nothe-same-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("planet stone moon"), "planetstonemoon", "حالة 2")
تأكد_يساوي(ف("banana dog silver item kayak"), "bananadogsilveritemkayak", "حالة 3")
تأكد_يساوي(ف("eye banana winter ocean night apple brown loop"), "eyebananawinteroceannightapplebrownloop", "حالة 4")
تأكد_يساوي(ف("silver eye winter ocean tent night brown loop"), "silvereyewinteroceantentnightbrownloop", "حالة 5")
