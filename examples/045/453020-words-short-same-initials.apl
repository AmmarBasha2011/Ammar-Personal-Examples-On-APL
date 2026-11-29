# مثال 453020 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق الكلمة كما هي، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter short, map same, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453020-words-short-same-initials.apl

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
    لو طول(w) < 5:
      r.أضف(w)
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("night garden river"), "", "حالة 2")
تأكد_يساوي(ف("forest night tent night"), "t", "حالة 3")
تأكد_يساوي(ف("silver night cloud rocket pencil light radar"), "", "حالة 4")
تأكد_يساوي(ف("orange cloud fox garden noon rocket tree purple radar"), "fnt", "حالة 5")
