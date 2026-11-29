# مثال 452921 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق التحويل لكبير، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter short, map upper, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452921-words-short-upper-cat.apl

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
      r.أضف(w.علوي())
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("ocean radar"), "OCEANRADAR", "حالة 2")
تأكد_يساوي(ف("orange yellow item brown"), "ITEMBROWN", "حالة 3")
تأكد_يساوي(ف("eye planet noon market ocean item"), "EYENOONOCEANITEM", "حالة 4")
تأكد_يساوي(ف("forest fox dog dog quick quick level tent eye"), "FOXDOGDOGQUICKQUICKLEVELTENTEYE", "حالة 5")
