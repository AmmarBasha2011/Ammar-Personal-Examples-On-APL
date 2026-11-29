# مثال 190380 — جملة: ناخد الكلمات المتماثلة، نطبّق عكس الكلمة، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter pal, map rev, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190380-words-pal-rev-last.apl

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
    لو w == w[::-1]:
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("lazy"), "", "حالة 2")
تأكد_يساوي(ف("stone level list ocean level"), "level", "حالة 3")
تأكد_يساوي(ف("winter loop kayak tree cloud orange lazy"), "kayak", "حالة 4")
تأكد_يساوي(ف("market ocean data list banana market summer brown level"), "level", "حالة 5")
