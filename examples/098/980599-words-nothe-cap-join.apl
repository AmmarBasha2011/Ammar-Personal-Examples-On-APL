# مثال 980599 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map cap, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980599-words-nothe-cap-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("lazy"), "Lazy", "حالة 2")
تأكد_يساوي(ف("winter loop quick forest planet star"), "Winter Loop Quick Forest Planet Star", "حالة 3")
تأكد_يساوي(ف("dog summer orange data noon planet quick"), "Dog Summer Orange Data Noon Planet Quick", "حالة 4")
تأكد_يساوي(ف("cloud loop lazy purple silver planet loop"), "Cloud Loop Lazy Purple Silver Planet Loop", "حالة 5")
