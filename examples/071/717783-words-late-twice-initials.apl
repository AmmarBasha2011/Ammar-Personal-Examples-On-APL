# مثال 717783 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق تكرار الكلمة، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter late, map twice, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717783-words-late-twice-initials.apl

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
      r.أضف(w + w)
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("silver list summer"), "ss", "حالة 2")
تأكد_يساوي(ف("planet bridge ocean moon list"), "pom", "حالة 3")
تأكد_يساوي(ف("tree silver noon eye list rocket lazy"), "tsnr", "حالة 4")
تأكد_يساوي(ف("lazy night list silver code over dog moon"), "nsom", "حالة 5")
