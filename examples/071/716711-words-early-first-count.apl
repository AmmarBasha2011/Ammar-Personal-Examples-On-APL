# مثال 716711 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرف، ونطلع العدد (نسخة بقيم مختلفة)
# words filter early, map first, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716711-words-early-first-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("loop"), 1, "حالة 2")
تأكد_يساوي(ف("over lazy level apple forest dog"), 5, "حالة 3")
تأكد_يساوي(ف("level market bridge garden dog night eye orange"), 5, "حالة 4")
تأكد_يساوي(ف("night summer summer light cloud ocean"), 2, "حالة 5")
