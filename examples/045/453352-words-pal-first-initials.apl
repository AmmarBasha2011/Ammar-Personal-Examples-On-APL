# مثال 453352 — جملة: ناخد الكلمات المتماثلة، نطبّق أول حرف، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter pal, map first, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453352-words-pal-first-initials.apl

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
    لو w == w[::-1]:
      r.أضف(w[0])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("moon code data"), "", "حالة 2")
تأكد_يساوي(ف("moon eye night stone night cloud"), "e", "حالة 3")
تأكد_يساوي(ف("item bridge level jumps apple star"), "l", "حالة 4")
تأكد_يساوي(ف("fox window pencil moon banana star light brown winter"), "", "حالة 5")
