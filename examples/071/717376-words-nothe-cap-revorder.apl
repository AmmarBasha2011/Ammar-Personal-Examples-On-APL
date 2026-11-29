# مثال 717376 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map cap, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717376-words-nothe-cap-revorder.apl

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
تأكد_يساوي(ف("cloud rocket bridge"), ["Bridge", "Rocket", "Cloud"], "حالة 2")
تأكد_يساوي(ف("eye loop fox pencil"), ["Pencil", "Fox", "Loop", "Eye"], "حالة 3")
تأكد_يساوي(ف("banana silver purple orange brown apple the"), ["Apple", "Brown", "Orange", "Purple", "Silver", "Banana"], "حالة 4")
تأكد_يساوي(ف("orange forest night yellow radar fox"), ["Fox", "Radar", "Yellow", "Night", "Forest", "Orange"], "حالة 5")
