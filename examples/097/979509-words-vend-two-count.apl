# مثال 979509 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق أول حرفين، ونطلع العدد (نسخة بقيم مختلفة)
# words filter vend, map two, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979509-words-vend-two-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("yellow dog"), 0, "حالة 2")
تأكد_يساوي(ف("data cloud banana silver cloud lazy"), 2, "حالة 3")
تأكد_يساوي(ف("night loop tree bridge winter quick summer winter"), 2, "حالة 4")
تأكد_يساوي(ف("purple market silver tent banana tree yellow"), 3, "حالة 5")
