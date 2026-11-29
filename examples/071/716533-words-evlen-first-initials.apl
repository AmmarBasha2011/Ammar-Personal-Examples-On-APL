# مثال 716533 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرف، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter evlen, map first, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716533-words-evlen-first-initials.apl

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
تأكد_يساوي(ف("yellow lazy"), "yl", "حالة 2")
تأكد_يساوي(ف("radar light fox code over"), "co", "حالة 3")
تأكد_يساوي(ف("level bridge bridge star light item apple"), "bbsi", "حالة 4")
تأكد_يساوي(ف("loop yellow apple bridge fox eye jumps apple noon"), "lybn", "حالة 5")
