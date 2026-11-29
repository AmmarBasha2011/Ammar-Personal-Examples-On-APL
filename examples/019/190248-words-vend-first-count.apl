# مثال 190248 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق أول حرف، ونطلع العدد (نسخة بقيم مختلفة)
# words filter vend, map first, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190248-words-vend-first-count.apl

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
      r.أضف(w[0])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("orange banana"), 2, "حالة 2")
تأكد_يساوي(ف("light tree data item fox market"), 2, "حالة 3")
تأكد_يساوي(ف("orange yellow radar river the yellow stone banana"), 4, "حالة 4")
تأكد_يساوي(ف("stone river eye tree code the fox forest"), 5, "حالة 5")
