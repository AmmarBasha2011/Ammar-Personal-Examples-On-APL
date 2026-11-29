# مثال 454384 — جملة: ناخد الكلمات غير the، نطبّق أول حرف، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter nothe, map first, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454384-words-nothe-first-initials.apl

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
      r.أضف(w[0])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("window tree orange"), "wto", "حالة 2")
تأكد_يساوي(ف("eye quick silver jumps"), "eqsj", "حالة 3")
تأكد_يساوي(ف("lazy moon noon dog the radar"), "lmndr", "حالة 4")
تأكد_يساوي(ف("banana noon rocket orange code star jumps the"), "bnrocsj", "حالة 5")
