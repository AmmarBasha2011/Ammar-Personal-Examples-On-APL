# مثال 452873 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق الكلمة بدون أول حرف، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter long, map tail, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452873-words-long-tail-distinct.apl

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
    لو طول(w) > 5:
      r.أضف(w[1:])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("market"), 1, "حالة 2")
تأكد_يساوي(ف("banana jumps market tree item tent"), 2, "حالة 3")
تأكد_يساوي(ف("light market data level window over"), 2, "حالة 4")
تأكد_يساوي(ف("light pencil star night ocean rocket moon noon jumps"), 2, "حالة 5")
