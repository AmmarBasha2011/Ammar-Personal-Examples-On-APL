# مثال 980748 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map same, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980748-words-nothe-same-join.apl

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
تأكد_يساوي(ف("orange"), "orange", "حالة 2")
تأكد_يساوي(ف("lazy purple tree tent banana fox"), "lazy purple tree tent banana fox", "حالة 3")
تأكد_يساوي(ف("moon the river planet river over jumps river"), "moon river planet river over jumps river", "حالة 4")
تأكد_يساوي(ف("noon river light data apple ocean apple market radar"), "noon river light data apple ocean apple market radar", "حالة 5")
