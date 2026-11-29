# مثال 980190 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة بدون أول حرف، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter hasa, map tail, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980190-words-hasa-tail-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("quick over river"), "", "حالة 2")
تأكد_يساوي(ف("purple code summer list silver"), "", "حالة 3")
تأكد_يساوي(ف("orange brown cloud data banana market planet summer"), "range", "حالة 4")
تأكد_يساوي(ف("stone tree brown summer ocean list"), "cean", "حالة 5")
