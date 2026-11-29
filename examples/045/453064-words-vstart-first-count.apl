# مثال 453064 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق أول حرف، ونطلع العدد (نسخة بقيم مختلفة)
# words filter vstart, map first, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453064-words-vstart-first-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("code ocean"), 1, "حالة 2")
تأكد_يساوي(ف("light night fox orange moon planet"), 1, "حالة 3")
تأكد_يساوي(ف("pencil orange noon item river"), 2, "حالة 4")
تأكد_يساوي(ف("star market noon orange pencil purple banana"), 1, "حالة 5")
