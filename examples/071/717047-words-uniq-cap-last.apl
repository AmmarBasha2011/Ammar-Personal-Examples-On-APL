# مثال 717047 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الحرف الأول كبير، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter uniq, map cap, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717047-words-uniq-cap-last.apl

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
      r.أضف(w[0].علوي() + w[1:])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("forest garden dog"), "Dog", "حالة 2")
تأكد_يساوي(ف("night brown ocean radar yellow night"), "Night", "حالة 3")
تأكد_يساوي(ف("banana code river bridge garden kayak pencil rocket"), "Rocket", "حالة 4")
تأكد_يساوي(ف("list noon yellow item purple summer fox list brown"), "Brown", "حالة 5")
