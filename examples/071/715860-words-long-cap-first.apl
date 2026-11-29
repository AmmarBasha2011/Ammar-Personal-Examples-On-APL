# مثال 715860 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق الحرف الأول كبير، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter long, map cap, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715860-words-long-cap-first.apl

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
      r.أضف(w[0].علوي() + w[1:])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("purple tree the"), "Purple", "حالة 2")
تأكد_يساوي(ف("yellow level garden silver market"), "Yellow", "حالة 3")
تأكد_يساوي(ف("ocean ocean silver item list moon silver"), "Silver", "حالة 4")
تأكد_يساوي(ف("tent kayak lazy planet loop radar market quick"), "Planet", "حالة 5")
