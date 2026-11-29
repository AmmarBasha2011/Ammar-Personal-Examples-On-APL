# مثال 454329 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter nothe, map upper, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454329-words-nothe-upper-initials.apl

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
      r.أضف(w.علوي())
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("brown cloud"), "BC", "حالة 2")
تأكد_يساوي(ف("banana stone code apple tent summer"), "BSCATS", "حالة 3")
تأكد_يساوي(ف("moon loop cloud window apple banana noon loop"), "MLCWABNL", "حالة 4")
تأكد_يساوي(ف("item noon over orange pencil cloud"), "INOOPC", "حالة 5")
