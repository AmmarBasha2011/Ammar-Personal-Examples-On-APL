# مثال 453600 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة كما هي، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter evlen, map same, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453600-words-evlen-same-initials.apl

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
تأكد_يساوي(ف("garden"), "g", "حالة 2")
تأكد_يساوي(ف("window brown apple loop quick"), "wl", "حالة 3")
تأكد_يساوي(ف("list noon list night moon banana star data"), "lnlmbsd", "حالة 4")
تأكد_يساوي(ف("orange summer planet winter tent river pencil over dog"), "ospwtpo", "حالة 5")
