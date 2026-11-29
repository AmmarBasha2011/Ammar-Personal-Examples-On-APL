# مثال 717379 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter nothe, map cap, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717379-words-nothe-cap-initials.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("rocket"), "R", "حالة 2")
تأكد_يساوي(ف("jumps market pencil moon rocket apple"), "JMPMRA", "حالة 3")
تأكد_يساوي(ف("night the code yellow garden eye"), "NCYGE", "حالة 4")
تأكد_يساوي(ف("summer orange forest summer night noon"), "SOFSNN", "حالة 5")
