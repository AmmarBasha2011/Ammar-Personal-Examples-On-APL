# مثال 980607 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map cap, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980607-words-nothe-cap-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("garden river"), ["River", "Garden"], "حالة 2")
تأكد_يساوي(ف("brown forest the lazy market summer"), ["Summer", "Market", "Lazy", "Forest", "Brown"], "حالة 3")
تأكد_يساوي(ف("brown banana planet silver star stone"), ["Stone", "Star", "Silver", "Planet", "Banana", "Brown"], "حالة 4")
تأكد_يساوي(ف("dog noon data data cloud market"), ["Market", "Cloud", "Data", "Data", "Noon", "Dog"], "حالة 5")
