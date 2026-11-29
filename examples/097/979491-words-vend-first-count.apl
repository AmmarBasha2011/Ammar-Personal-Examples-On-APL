# مثال 979491 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق أول حرف، ونطلع العدد (نسخة بقيم مختلفة)
# words filter vend, map first, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979491-words-vend-first-count.apl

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
تأكد_يساوي(ف("level yellow"), 0, "حالة 2")
تأكد_يساوي(ف("banana rocket silver dog tree"), 2, "حالة 3")
تأكد_يساوي(ف("tent garden tree summer eye window kayak kayak"), 2, "حالة 4")
تأكد_يساوي(ف("data radar noon winter window kayak lazy tent light"), 1, "حالة 5")
