# مثال 453887 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرفين، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter hasa, map two, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453887-words-hasa-two-chars.apl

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
    لو "a" في w:
      r.أضف(w[:2])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("purple cloud winter"), 0, "حالة 2")
تأكد_يساوي(ف("fox over pencil loop"), 0, "حالة 3")
تأكد_يساوي(ف("forest dog eye silver kayak list fox"), 2, "حالة 4")
تأكد_يساوي(ف("forest orange summer kayak purple loop planet river"), 6, "حالة 5")
