# مثال 980506 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق آخر حرف، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter exact, map last, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980506-words-exact-last-initials.apl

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
    لو طول(w) == 5:
      r.أضف(w[-1])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("yellow code"), "", "حالة 2")
تأكد_يساوي(ف("brown list level brown"), "nln", "حالة 3")
تأكد_يساوي(ف("noon planet ocean night purple purple river forest"), "ntr", "حالة 4")
تأكد_يساوي(ف("over pencil silver purple radar ocean"), "rn", "حالة 5")
