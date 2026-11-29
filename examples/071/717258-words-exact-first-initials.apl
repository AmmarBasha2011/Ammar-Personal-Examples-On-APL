# مثال 717258 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق أول حرف، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter exact, map first, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717258-words-exact-first-initials.apl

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
      r.أضف(w[0])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("purple yellow radar"), "", "حالة 2")
تأكد_يساوي(ف("radar planet summer tent"), "t", "حالة 3")
تأكد_يساوي(ف("quick silver tent star jumps dog yellow garden"), "ts", "حالة 4")
تأكد_يساوي(ف("dog moon data list apple kayak brown jumps item"), "mdli", "حالة 5")
