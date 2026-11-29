# مثال 717255 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق أول حرف، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter exact, map first, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717255-words-exact-first-distinct.apl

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
    لو طول(w) == 5:
      r.أضف(w[0])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("lazy"), 0, "حالة 2")
تأكد_يساوي(ف("brown bridge star eye eye pencil"), 1, "حالة 3")
تأكد_يساوي(ف("jumps quick apple light quick tent forest silver"), 4, "حالة 4")
تأكد_يساوي(ف("list lazy night the market jumps tent river"), 3, "حالة 5")
