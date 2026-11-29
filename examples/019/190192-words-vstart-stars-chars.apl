# مثال 190192 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter vstart, map stars, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190192-words-vstart-stars-chars.apl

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
    لو w[0] في "aeiou":
      r.أضف("*" + w + "*")
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("planet"), 0, "حالة 2")
تأكد_يساوي(ف("window winter silver forest apple brown"), 7, "حالة 3")
تأكد_يساوي(ف("over radar level noon dog level banana"), 6, "حالة 4")
تأكد_يساوي(ف("night bridge the planet winter item list silver cloud"), 6, "حالة 5")
