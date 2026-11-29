# مثال 716961 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق حروف الكلمة مرتبة، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter hasa, map sortw, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716961-words-hasa-sortw-chars.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("light noon list"), 0, "حالة 2")
تأكد_يساوي(ف("radar window brown yellow"), 5, "حالة 3")
تأكد_يساوي(ف("ocean banana loop orange banana stone silver"), 23, "حالة 4")
تأكد_يساوي(ف("level forest orange rocket quick window rocket moon"), 6, "حالة 5")
