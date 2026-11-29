# مثال 453738 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق حروف الكلمة مرتبة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter early, map sortw, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453738-words-early-sortw-join.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("night list"), "ilst", "حالة 2")
تأكد_يساوي(ف("level code kayak planet"), "eellv cdeo aakky", "حالة 3")
تأكد_يساوي(ف("over winter brown radar cloud"), "bnorw cdlou", "حالة 4")
تأكد_يساوي(ف("winter quick kayak cloud pencil planet the"), "aakky cdlou", "حالة 5")
