# مثال 190942 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة بدون أول حرف، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter hasa, map tail, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190942-words-hasa-tail-first.apl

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
تأكد_يساوي(ف("stone pencil"), "", "حالة 2")
تأكد_يساوي(ف("light eye over star window the"), "tar", "حالة 3")
تأكد_يساوي(ف("tent tent rocket light orange rocket summer"), "range", "حالة 4")
تأكد_يساوي(ف("yellow brown jumps night lazy quick apple over tree"), "azy", "حالة 5")
