# مثال 980317 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق أول حرف، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter uniq, map first, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980317-words-uniq-first-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("river the"), 1, "حالة 2")
تأكد_يساوي(ف("night orange list moon window"), 3, "حالة 3")
تأكد_يساوي(ف("orange silver banana forest cloud market banana"), 5, "حالة 4")
تأكد_يساوي(ف("quick night brown summer eye planet level"), 4, "حالة 5")
