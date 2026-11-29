# مثال 979953 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرف، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter early, map first, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979953-words-early-first-cat.apl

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
      r.أضف(w[0])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("loop ocean item"), "li", "حالة 2")
تأكد_يساوي(ف("fox kayak level orange orange stone"), "fkl", "حالة 3")
تأكد_يساوي(ف("code brown loop rocket eye stone"), "cble", "حالة 4")
تأكد_يساوي(ف("eye river data fox forest code cloud winter"), "edffcc", "حالة 5")
