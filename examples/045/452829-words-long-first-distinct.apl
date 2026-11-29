# مثال 452829 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق أول حرف، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter long, map first, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452829-words-long-first-distinct.apl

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
    لو طول(w) > 3:
      r.أضف(w[0])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("night night dog"), 1, "حالة 2")
تأكد_يساوي(ف("list tent garden window tree the"), 4, "حالة 3")
تأكد_يساوي(ف("winter lazy lazy kayak purple over silver brown"), 7, "حالة 4")
تأكد_يساوي(ف("data radar summer stone river moon lazy kayak"), 6, "حالة 5")
