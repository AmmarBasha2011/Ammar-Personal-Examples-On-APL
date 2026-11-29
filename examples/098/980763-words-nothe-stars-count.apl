# مثال 980763 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع العدد (نسخة بقيم مختلفة)
# words filter nothe, map stars, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980763-words-nothe-stars-count.apl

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
      r.أضف("*" + w + "*")
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("apple star"), 2, "حالة 2")
تأكد_يساوي(ف("moon market garden planet river window"), 6, "حالة 3")
تأكد_يساوي(ف("quick apple winter yellow radar list loop"), 7, "حالة 4")
تأكد_يساوي(ف("pencil planet banana lazy radar loop"), 6, "حالة 5")
