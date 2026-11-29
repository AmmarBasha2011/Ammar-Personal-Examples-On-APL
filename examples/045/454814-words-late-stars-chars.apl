# مثال 454814 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة بين نجمتين، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter late, map stars, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454814-words-late-stars-chars.apl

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
      r.أضف("*" + w + "*")
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("garden lazy light"), 0, "حالة 2")
تأكد_يساوي(ف("planet rocket night garden window night"), 38, "حالة 3")
تأكد_يساوي(ف("fox list rocket moon garden dog item"), 14, "حالة 4")
تأكد_يساوي(ف("brown quick winter lazy moon brown garden star"), 27, "حالة 5")
