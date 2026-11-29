# مثال 717079 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق أول حرف، ونطلع العدد (نسخة بقيم مختلفة)
# words filter uniq, map first, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717079-words-uniq-first-count.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[0])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("stone brown"), 2, "حالة 2")
تأكد_يساوي(ف("winter fox orange night bridge"), 5, "حالة 3")
تأكد_يساوي(ف("light tent level apple rocket eye"), 2, "حالة 4")
تأكد_يساوي(ف("star list list night forest eye pencil night pencil"), 8, "حالة 5")
