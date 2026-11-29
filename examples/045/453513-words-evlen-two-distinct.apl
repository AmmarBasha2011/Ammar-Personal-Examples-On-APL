# مثال 453513 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرفين، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter evlen, map two, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453513-words-evlen-two-distinct.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w[:2])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("code pencil jumps"), 2, "حالة 2")
تأكد_يساوي(ف("garden kayak tree brown level light"), 2, "حالة 3")
تأكد_يساوي(ف("river window fox star pencil winter silver"), 4, "حالة 4")
تأكد_يساوي(ف("over star the dog forest level garden forest"), 4, "حالة 5")
