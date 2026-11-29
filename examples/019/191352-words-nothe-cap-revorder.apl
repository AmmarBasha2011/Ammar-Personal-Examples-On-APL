# مثال 191352 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map cap, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191352-words-nothe-cap-revorder.apl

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
تأكد_يساوي(ف("data noon"), ["Noon", "Data"], "حالة 2")
تأكد_يساوي(ف("kayak planet pencil level light"), ["Light", "Level", "Pencil", "Planet", "Kayak"], "حالة 3")
تأكد_يساوي(ف("orange garden garden ocean window eye"), ["Eye", "Window", "Ocean", "Garden", "Garden", "Orange"], "حالة 4")
تأكد_يساوي(ف("pencil market apple loop over stone planet bridge"), ["Bridge", "Planet", "Stone", "Over", "Loop", "Apple", "Market", "Pencil"], "حالة 5")
