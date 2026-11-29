# مثال 453066 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter vstart, map first, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453066-words-vstart-first-sorted.apl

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
    لو w[0] في "aeiou":
      r.أضف(w[0])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("quick eye cloud"), ["e"], "حالة 2")
تأكد_يساوي(ف("night list data fox"), [], "حالة 3")
تأكد_يساوي(ف("light level apple the the"), ["a"], "حالة 4")
تأكد_يساوي(ف("orange rocket garden summer river data night purple"), ["o"], "حالة 5")
