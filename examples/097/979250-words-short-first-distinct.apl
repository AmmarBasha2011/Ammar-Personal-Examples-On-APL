# مثال 979250 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق أول حرف، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter short, map first, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979250-words-short-first-distinct.apl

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
    لو طول(w) < 6:
      r.أضف(w[0])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("the"), 1, "حالة 2")
تأكد_يساوي(ف("forest night star data jumps"), 4, "حالة 3")
تأكد_يساوي(ف("stone garden fox level summer bridge silver summer"), 3, "حالة 4")
تأكد_يساوي(ف("the tent item market lazy kayak garden bridge brown"), 5, "حالة 5")
