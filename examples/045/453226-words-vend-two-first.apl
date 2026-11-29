# مثال 453226 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق أول حرفين، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter vend, map two, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453226-words-vend-two-first.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w[:2])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("lazy ocean rocket"), "", "حالة 2")
تأكد_يساوي(ف("rocket loop summer dog quick radar"), "", "حالة 3")
تأكد_يساوي(ف("yellow noon window eye garden list fox lazy"), "ey", "حالة 4")
تأكد_يساوي(ف("pencil the star purple quick the planet loop eye"), "th", "حالة 5")
