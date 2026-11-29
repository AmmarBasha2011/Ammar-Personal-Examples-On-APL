# مثال 980610 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter nothe, map cap, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980610-words-nothe-cap-initials.apl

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
تأكد_يساوي(ف("river"), "R", "حالة 2")
تأكد_يساوي(ف("garden forest orange river over tent"), "GFOROT", "حالة 3")
تأكد_يساوي(ف("lazy lazy garden eye planet window"), "LLGEPW", "حالة 4")
تأكد_يساوي(ف("the bridge code garden lazy garden fox tent"), "BCGLGFT", "حالة 5")
