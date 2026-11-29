# مثال 716745 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرفين، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter early, map two, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716745-words-early-two-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("orange ocean apple"), "ap", "حالة 2")
تأكد_يساوي(ف("star pencil garden rocket code"), "ga", "حالة 3")
تأكد_يساوي(ف("ocean tent lazy banana level data summer"), "la", "حالة 4")
تأكد_يساوي(ف("quick rocket silver level light window"), "le", "حالة 5")
