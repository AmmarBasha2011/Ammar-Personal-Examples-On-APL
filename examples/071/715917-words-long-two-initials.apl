# مثال 715917 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق أول حرفين، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter long, map two, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715917-words-long-two-initials.apl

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
    لو طول(w) > 4:
      r.أضف(w[:2])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("level star"), "l", "حالة 2")
تأكد_يساوي(ف("over ocean pencil ocean forest item"), "opof", "حالة 3")
تأكد_يساوي(ف("the orange market brown star moon"), "omb", "حالة 4")
تأكد_يساوي(ف("moon rocket pencil lazy brown pencil quick noon river"), "rpbpqr", "حالة 5")
