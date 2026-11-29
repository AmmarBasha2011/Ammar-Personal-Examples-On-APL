# مثال 453231 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق تكرار الكلمة، ونطلع العدد (نسخة بقيم مختلفة)
# words filter vend, map twice, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453231-words-vend-twice-count.apl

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
      r.أضف(w + w)
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("stone radar the"), 2, "حالة 2")
تأكد_يساوي(ف("winter noon ocean loop item stone"), 1, "حالة 3")
تأكد_يساوي(ف("level item star quick garden window orange fox"), 1, "حالة 4")
تأكد_يساوي(ف("pencil eye apple stone night quick tent"), 3, "حالة 5")
