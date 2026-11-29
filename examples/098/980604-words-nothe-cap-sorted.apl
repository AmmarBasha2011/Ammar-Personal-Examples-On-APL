# مثال 980604 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map cap, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980604-words-nothe-cap-sorted.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("data"), ["Data"], "حالة 2")
تأكد_يساوي(ف("apple winter quick summer ocean silver"), ["Apple", "Ocean", "Quick", "Silver", "Summer", "Winter"], "حالة 3")
تأكد_يساوي(ف("planet fox market list radar"), ["Fox", "List", "Market", "Planet", "Radar"], "حالة 4")
تأكد_يساوي(ف("list cloud list moon banana window"), ["Banana", "Cloud", "List", "List", "Moon", "Window"], "حالة 5")
