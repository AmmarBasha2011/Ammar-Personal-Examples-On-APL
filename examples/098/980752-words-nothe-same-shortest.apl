# مثال 980752 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter nothe, map same, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980752-words-nothe-same-shortest.apl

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
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("planet the radar"), "radar", "حالة 2")
تأكد_يساوي(ف("eye tent river cloud radar"), "eye", "حالة 3")
تأكد_يساوي(ف("lazy pencil forest data cloud loop"), "lazy", "حالة 4")
تأكد_يساوي(ف("star loop dog yellow yellow pencil"), "dog", "حالة 5")
