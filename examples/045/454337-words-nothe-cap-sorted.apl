# مثال 454337 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map cap, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454337-words-nothe-cap-sorted.apl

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
تأكد_يساوي(ف("bridge brown"), ["Bridge", "Brown"], "حالة 2")
تأكد_يساوي(ف("garden item night noon"), ["Garden", "Item", "Night", "Noon"], "حالة 3")
تأكد_يساوي(ف("stone market cloud kayak bridge radar"), ["Bridge", "Cloud", "Kayak", "Market", "Radar", "Stone"], "حالة 4")
تأكد_يساوي(ف("window ocean code over light loop"), ["Code", "Light", "Loop", "Ocean", "Over", "Window"], "حالة 5")
