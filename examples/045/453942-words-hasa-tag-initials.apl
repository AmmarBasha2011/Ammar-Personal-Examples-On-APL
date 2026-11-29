# مثال 453942 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرف مع الطول، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter hasa, map tag, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453942-words-hasa-tag-initials.apl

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
    لو "a" في w:
      r.أضف(w[0] + str(طول(w)))
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("jumps silver"), "", "حالة 2")
تأكد_يساوي(ف("bridge banana brown brown yellow forest"), "b", "حالة 3")
تأكد_يساوي(ف("night data silver winter loop banana summer"), "db", "حالة 4")
تأكد_يساوي(ف("jumps cloud apple winter loop tree"), "a", "حالة 5")
