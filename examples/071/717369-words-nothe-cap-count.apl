# مثال 717369 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع العدد (نسخة بقيم مختلفة)
# words filter nothe, map cap, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717369-words-nothe-cap-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("summer pencil purple"), 3, "حالة 2")
تأكد_يساوي(ف("window apple apple data tent"), 5, "حالة 3")
تأكد_يساوي(ف("fox apple tent apple garden data dog"), 7, "حالة 4")
تأكد_يساوي(ف("river stone winter stone river the tree brown summer"), 8, "حالة 5")
