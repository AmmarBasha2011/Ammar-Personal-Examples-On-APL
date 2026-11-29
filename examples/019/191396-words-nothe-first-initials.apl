# مثال 191396 — جملة: ناخد الكلمات غير the، نطبّق أول حرف، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter nothe, map first, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191396-words-nothe-first-initials.apl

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
تأكد_يساوي(ف("kayak"), "k", "حالة 2")
تأكد_يساوي(ف("eye river moon orange brown over"), "ermobo", "حالة 3")
تأكد_يساوي(ف("tree list cloud item lazy banana"), "tlcilb", "حالة 4")
تأكد_يساوي(ف("level level planet orange star tent planet orange"), "llpostpo", "حالة 5")
