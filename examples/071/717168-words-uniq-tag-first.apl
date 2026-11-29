# مثال 717168 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق أول حرف مع الطول، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter uniq, map tag, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717168-words-uniq-tag-first.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[0] + str(طول(w)))
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("forest the"), "f6", "حالة 2")
تأكد_يساوي(ف("purple purple river loop silver river"), "s6", "حالة 3")
تأكد_يساوي(ف("forest purple rocket radar bridge rocket yellow noon"), "f6", "حالة 4")
تأكد_يساوي(ف("data cloud garden dog market pencil tree light cloud"), "c5", "حالة 5")
