# مثال 191303 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق أول حرف مع الطول، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter exact, map tag, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191303-words-exact-tag-initials.apl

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
    لو طول(w) == 4:
      r.أضف(w[0] + str(طول(w)))
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("purple silver pencil"), "", "حالة 2")
تأكد_يساوي(ف("cloud item brown pencil light list"), "il", "حالة 3")
تأكد_يساوي(ف("jumps planet forest cloud jumps code night"), "c", "حالة 4")
تأكد_يساوي(ف("code quick jumps ocean tree planet"), "ct", "حالة 5")
