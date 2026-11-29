# مثال 979232 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق الحرف الأول كبير، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter short, map cap, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979232-words-short-cap-first.apl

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
      r.أضف(w[0].علوي() + w[1:])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("level silver"), "", "حالة 2")
تأكد_يساوي(ف("brown cloud tree brown item rocket"), "Tree", "حالة 3")
تأكد_يساوي(ف("summer market planet tent garden light cloud quick"), "Tent", "حالة 4")
تأكد_يساوي(ف("yellow noon yellow loop light rocket quick"), "Noon", "حالة 5")
