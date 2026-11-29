# مثال 453202 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق أول حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter vend, map first, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453202-words-vend-first-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("winter market"), "", "حالة 2")
تأكد_يساوي(ف("pencil silver quick light apple"), "a", "حالة 3")
تأكد_يساوي(ف("noon dog loop rocket kayak market kayak night"), "", "حالة 4")
تأكد_يساوي(ف("pencil bridge river garden radar eye lazy yellow"), "b e", "حالة 5")
