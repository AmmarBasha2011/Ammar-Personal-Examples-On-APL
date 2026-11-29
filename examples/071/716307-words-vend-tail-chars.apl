# مثال 716307 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter vend, map tail, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716307-words-vend-tail-chars.apl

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
      r.أضف(w[1:])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("forest"), 0, "حالة 2")
تأكد_يساوي(ف("rocket market list code star bridge"), 8, "حالة 3")
تأكد_يساوي(ف("moon cloud rocket bridge tent forest cloud"), 5, "حالة 4")
تأكد_يساوي(ف("level planet tent planet the rocket summer cloud"), 2, "حالة 5")
