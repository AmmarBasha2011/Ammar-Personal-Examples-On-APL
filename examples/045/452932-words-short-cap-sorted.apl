# مثال 452932 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter short, map cap, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452932-words-short-cap-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("cloud"), [], "حالة 2")
تأكد_يساوي(ف("apple the data ocean code"), ["Code", "Data", "The"], "حالة 3")
تأكد_يساوي(ف("item river brown data brown star"), ["Data", "Item", "Star"], "حالة 4")
تأكد_يساوي(ف("noon tent noon winter quick moon planet summer brown"), ["Moon", "Noon", "Noon", "Tent"], "حالة 5")
