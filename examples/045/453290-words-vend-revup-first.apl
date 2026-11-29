# مثال 453290 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter vend, map revup, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453290-words-vend-revup-first.apl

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
      r.أضف(w[::-1].علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("stone quick star"), "ENOTS", "حالة 2")
تأكد_يساوي(ف("star market river tent"), "", "حالة 3")
تأكد_يساوي(ف("river lazy jumps code yellow planet yellow quick"), "EDOC", "حالة 4")
تأكد_يساوي(ف("fox stone fox moon rocket brown lazy moon"), "ENOTS", "حالة 5")
