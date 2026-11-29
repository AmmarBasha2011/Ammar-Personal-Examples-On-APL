# مثال 716900 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرف، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter hasa, map first, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716900-words-hasa-first-chars.apl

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
      r.أضف(w[0])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("eye summer brown"), 0, "حالة 2")
تأكد_يساوي(ف("forest radar banana ocean silver silver"), 3, "حالة 3")
تأكد_يساوي(ف("garden radar orange window apple"), 4, "حالة 4")
تأكد_يساوي(ف("tree level forest code cloud radar tent rocket level"), 1, "حالة 5")
