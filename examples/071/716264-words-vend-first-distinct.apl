# مثال 716264 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق أول حرف، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter vend, map first, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716264-words-vend-first-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("ocean forest tent"), 0, "حالة 2")
تأكد_يساوي(ف("code lazy lazy level night"), 1, "حالة 3")
تأكد_يساوي(ف("purple list window ocean yellow banana"), 2, "حالة 4")
تأكد_يساوي(ف("jumps fox star eye dog list night"), 1, "حالة 5")
