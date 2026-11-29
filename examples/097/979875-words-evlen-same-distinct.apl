# مثال 979875 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة كما هي، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter evlen, map same, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979875-words-evlen-same-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("code list"), 2, "حالة 2")
تأكد_يساوي(ف("pencil brown noon bridge lazy kayak"), 4, "حالة 3")
تأكد_يساوي(ف("brown quick star cloud jumps the quick list"), 2, "حالة 4")
تأكد_يساوي(ف("star moon winter star loop apple"), 4, "حالة 5")
