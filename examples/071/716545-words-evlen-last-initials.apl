# مثال 716545 — جملة: ناخد الكلمات طولها زوجي، نطبّق آخر حرف، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter evlen, map last, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716545-words-evlen-last-initials.apl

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
      r.أضف(w[-1])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("the summer"), "r", "حالة 2")
تأكد_يساوي(ف("night ocean pencil garden planet"), "lnt", "حالة 3")
تأكد_يساوي(ف("ocean radar lazy river window silver tree"), "ywre", "حالة 4")
تأكد_يساوي(ف("rocket moon tree over moon ocean the night list"), "tnernt", "حالة 5")
