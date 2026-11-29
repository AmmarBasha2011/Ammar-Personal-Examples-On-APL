# مثال 980595 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter nothe, map upper, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980595-words-nothe-upper-last.apl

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
    لو w != "the":
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("rocket forest"), "FOREST", "حالة 2")
تأكد_يساوي(ف("forest light dog cloud garden dog"), "DOG", "حالة 3")
تأكد_يساوي(ف("moon night purple noon yellow the tree"), "TREE", "حالة 4")
تأكد_يساوي(ف("cloud cloud purple tent apple cloud"), "CLOUD", "حالة 5")
