# مثال 716742 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرفين، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter early, map two, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716742-words-early-two-distinct.apl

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
      r.أضف(w[:2])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("tree the"), 0, "حالة 2")
تأكد_يساوي(ف("window banana apple tent"), 2, "حالة 3")
تأكد_يساوي(ف("tent pencil market data forest list quick code"), 4, "حالة 4")
تأكد_يساوي(ف("forest dog forest dog level apple fox brown"), 5, "حالة 5")
