# مثال 453856 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرف، ونطلع العدد (نسخة بقيم مختلفة)
# words filter hasa, map first, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453856-words-hasa-first-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("planet"), 1, "حالة 2")
تأكد_يساوي(ف("noon light star stone pencil"), 1, "حالة 3")
تأكد_يساوي(ف("apple light market fox kayak level item loop"), 3, "حالة 4")
تأكد_يساوي(ف("window code market moon radar level banana star"), 4, "حالة 5")
