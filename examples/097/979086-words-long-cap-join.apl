# مثال 979086 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق الحرف الأول كبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter long, map cap, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979086-words-long-cap-join.apl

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
    لو طول(w) > 3:
      r.أضف(w[0].علوي() + w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("over silver"), "Over Silver", "حالة 2")
تأكد_يساوي(ف("star lazy night orange level list"), "Star Lazy Night Orange Level List", "حالة 3")
تأكد_يساوي(ف("banana radar loop tent ocean river brown code"), "Banana Radar Loop Tent Ocean River Brown Code", "حالة 4")
تأكد_يساوي(ف("eye purple yellow list apple kayak summer"), "Purple Yellow List Apple Kayak Summer", "حالة 5")
