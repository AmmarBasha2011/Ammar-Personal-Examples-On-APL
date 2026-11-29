# مثال 453709 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرفين، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter early, map two, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453709-words-early-two-initials.apl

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
    لو w[0] < "m":
      r.أضف(w[:2])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("cloud the rocket"), "c", "حالة 2")
تأكد_يساوي(ف("brown the purple orange"), "b", "حالة 3")
تأكد_يساوي(ف("pencil garden window summer rocket orange rocket item"), "gi", "حالة 4")
تأكد_يساوي(ف("summer tent purple purple star river eye planet"), "e", "حالة 5")
