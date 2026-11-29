# مثال 191069 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق أول حرف، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter uniq, map first, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191069-words-uniq-first-distinct.apl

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
تأكد_يساوي(ف("data forest market"), 2, "حالة 2")
تأكد_يساوي(ف("loop pencil silver item orange winter"), 5, "حالة 3")
تأكد_يساوي(ف("kayak cloud summer moon winter window window"), 2, "حالة 4")
تأكد_يساوي(ف("forest light night eye yellow yellow silver garden banana"), 5, "حالة 5")
