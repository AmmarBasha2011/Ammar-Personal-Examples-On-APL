# مثال 189998 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق أول حرف، ونطلع العدد (نسخة بقيم مختلفة)
# words filter short, map first, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189998-words-short-first-count.apl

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
    لو طول(w) < 5:
      r.أضف(w[0])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("cloud dog jumps"), 1, "حالة 2")
تأكد_يساوي(ف("lazy dog cloud summer noon river"), 3, "حالة 3")
تأكد_يساوي(ف("garden pencil winter loop noon forest silver apple"), 2, "حالة 4")
تأكد_يساوي(ف("list the tent tent river night"), 4, "حالة 5")
