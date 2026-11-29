# مثال 453492 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرف، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter evlen, map first, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453492-words-evlen-first-initials.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w[0])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("noon jumps"), "n", "حالة 2")
تأكد_يساوي(ف("river forest night market quick kayak"), "fm", "حالة 3")
تأكد_يساوي(ف("data code summer pencil star"), "dcsps", "حالة 4")
تأكد_يساوي(ف("lazy yellow stone garden item tent window"), "lygitw", "حالة 5")
