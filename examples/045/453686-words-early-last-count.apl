# مثال 453686 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق آخر حرف، ونطلع العدد (نسخة بقيم مختلفة)
# words filter early, map last, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453686-words-early-last-count.apl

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
    لو w[0] < "m":
      r.أضف(w[-1])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("forest cloud"), 2, "حالة 2")
تأكد_يساوي(ف("level purple level radar"), 2, "حالة 3")
تأكد_يساوي(ف("planet banana light jumps banana kayak river moon"), 5, "حالة 4")
تأكد_يساوي(ف("star yellow stone planet lazy silver jumps banana night"), 3, "حالة 5")
