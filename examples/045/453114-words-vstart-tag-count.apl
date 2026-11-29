# مثال 453114 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق أول حرف مع الطول، ونطلع العدد (نسخة بقيم مختلفة)
# words filter vstart, map tag, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453114-words-vstart-tag-count.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("night"), 0, "حالة 2")
تأكد_يساوي(ف("list noon planet light summer tent"), 0, "حالة 3")
تأكد_يساوي(ف("silver lazy garden pencil window orange item eye"), 3, "حالة 4")
تأكد_يساوي(ف("night eye level data cloud loop purple orange stone"), 2, "حالة 5")
