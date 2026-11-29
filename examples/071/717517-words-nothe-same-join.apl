# مثال 717517 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map same, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717517-words-nothe-same-join.apl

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
تأكد_يساوي(ف("brown"), "brown", "حالة 2")
تأكد_يساوي(ف("market forest rocket apple apple radar"), "market forest rocket apple apple radar", "حالة 3")
تأكد_يساوي(ف("purple data list market river lazy"), "purple data list market river lazy", "حالة 4")
تأكد_يساوي(ف("lazy forest orange lazy jumps item fox forest"), "lazy forest orange lazy jumps item fox forest", "حالة 5")
