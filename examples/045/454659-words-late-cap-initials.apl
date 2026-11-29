# مثال 454659 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الحرف الأول كبير، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter late, map cap, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454659-words-late-cap-initials.apl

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
    لو w[0] >= "m":
      r.أضف(w[0].علوي() + w[1:])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("yellow dog ocean"), "YO", "حالة 2")
تأكد_يساوي(ف("lazy over kayak cloud lazy"), "O", "حالة 3")
تأكد_يساوي(ف("noon noon dog planet window list light brown"), "NNPW", "حالة 4")
تأكد_يساوي(ف("item cloud winter ocean river data pencil garden"), "WORP", "حالة 5")
