# مثال 453636 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter early, map cap, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453636-words-early-cap-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("the item"), ["Item"], "حالة 2")
تأكد_يساوي(ف("tent brown level forest"), ["Brown", "Forest", "Level"], "حالة 3")
تأكد_يساوي(ف("garden bridge jumps fox window yellow brown"), ["Bridge", "Brown", "Fox", "Garden", "Jumps"], "حالة 4")
تأكد_يساوي(ف("light night dog garden planet eye"), ["Dog", "Eye", "Garden", "Light"], "حالة 5")
