# مثال 717373 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map cap, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717373-words-nothe-cap-sorted.apl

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
تأكد_يساوي(ف("moon"), ["Moon"], "حالة 2")
تأكد_يساوي(ف("yellow winter summer night garden"), ["Garden", "Night", "Summer", "Winter", "Yellow"], "حالة 3")
تأكد_يساوي(ف("cloud brown winter jumps the lazy loop"), ["Brown", "Cloud", "Jumps", "Lazy", "Loop", "Winter"], "حالة 4")
تأكد_يساوي(ف("night ocean item orange window stone loop"), ["Item", "Loop", "Night", "Ocean", "Orange", "Stone", "Window"], "حالة 5")
