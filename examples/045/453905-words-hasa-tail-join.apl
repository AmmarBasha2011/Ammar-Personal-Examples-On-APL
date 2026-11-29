# مثال 453905 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة بدون أول حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter hasa, map tail, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453905-words-hasa-tail-join.apl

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
      r.أضف(w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("ocean winter"), "cean", "حالة 2")
تأكد_يساوي(ف("forest light forest winter banana orange"), "anana range", "حالة 3")
تأكد_يساوي(ف("stone winter light star summer"), "tar", "حالة 4")
تأكد_يساوي(ف("purple list code tree ocean purple bridge the"), "cean", "حالة 5")
