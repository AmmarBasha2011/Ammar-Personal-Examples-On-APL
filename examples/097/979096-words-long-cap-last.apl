# مثال 979096 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق الحرف الأول كبير، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter long, map cap, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979096-words-long-cap-last.apl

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
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple bridge yellow"), "Yellow", "حالة 2")
تأكد_يساوي(ف("over pencil forest pencil rocket"), "Rocket", "حالة 3")
تأكد_يساوي(ف("quick planet the eye kayak river yellow"), "Yellow", "حالة 4")
تأكد_يساوي(ف("tree star night kayak data forest forest radar"), "Forest", "حالة 5")
