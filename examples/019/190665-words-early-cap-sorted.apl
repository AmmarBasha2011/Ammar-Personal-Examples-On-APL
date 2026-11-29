# مثال 190665 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter early, map cap, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190665-words-early-cap-sorted.apl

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
تأكد_يساوي(ف("window"), [], "حالة 2")
تأكد_يساوي(ف("moon noon banana apple planet"), ["Apple", "Banana"], "حالة 3")
تأكد_يساوي(ف("code brown data over window market tree night"), ["Brown", "Code", "Data"], "حالة 4")
تأكد_يساوي(ف("winter bridge banana yellow list the data bridge summer"), ["Banana", "Bridge", "Bridge", "Data", "List"], "حالة 5")
