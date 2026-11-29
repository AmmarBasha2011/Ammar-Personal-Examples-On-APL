# مثال 716682 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter early, map cap, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716682-words-early-cap-desc.apl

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
    لو w[0] < "m":
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("light ocean pencil"), ["Light"], "حالة 2")
تأكد_يساوي(ف("rocket winter forest kayak"), ["Kayak", "Forest"], "حالة 3")
تأكد_يساوي(ف("window data tree silver level data eye"), ["Level", "Eye", "Data", "Data"], "حالة 4")
تأكد_يساوي(ف("night eye lazy lazy river radar forest"), ["Lazy", "Lazy", "Forest", "Eye"], "حالة 5")
