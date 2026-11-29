# مثال 979880 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة كما هي، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter evlen, map same, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979880-words-evlen-same-initials.apl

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
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("cloud moon"), "m", "حالة 2")
تأكد_يساوي(ف("rocket fox market planet"), "rmp", "حالة 3")
تأكد_يساوي(ف("winter pencil banana yellow code"), "wpbyc", "حالة 4")
تأكد_يساوي(ف("pencil tree jumps brown data the the star planet"), "ptdsp", "حالة 5")
