# مثال 190070 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق الكلمة كما هي، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter short, map same, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190070-words-short-same-last.apl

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
      r.أضف(w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("market light star"), "star", "حالة 2")
تأكد_يساوي(ف("summer lazy tree data eye"), "eye", "حالة 3")
تأكد_يساوي(ف("noon bridge forest tent planet orange night brown"), "brown", "حالة 4")
تأكد_يساوي(ف("cloud light market rocket river the level summer"), "level", "حالة 5")
