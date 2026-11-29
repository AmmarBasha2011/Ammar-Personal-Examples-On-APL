# مثال 717518 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع العدد (نسخة بقيم مختلفة)
# words filter nothe, map same, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717518-words-nothe-same-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("brown lazy"), 2, "حالة 2")
تأكد_يساوي(ف("river orange rocket apple data window"), 6, "حالة 3")
تأكد_يساوي(ف("eye cloud stone dog purple pencil rocket"), 7, "حالة 4")
تأكد_يساوي(ف("tent eye jumps moon planet fox data"), 7, "حالة 5")
