# مثال 454698 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق أول حرف، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter late, map first, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454698-words-late-first-initials.apl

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
      r.أضف(w[0])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("star garden data"), "s", "حالة 2")
تأكد_يساوي(ف("purple kayak apple winter item market"), "pwm", "حالة 3")
تأكد_يساوي(ف("noon dog item jumps stone rocket"), "nsr", "حالة 4")
تأكد_يساوي(ف("loop moon orange yellow eye garden"), "moy", "حالة 5")
