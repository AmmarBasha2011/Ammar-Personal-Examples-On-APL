# مثال 717532 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع العدد (نسخة بقيم مختلفة)
# words filter nothe, map stars, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717532-words-nothe-stars-count.apl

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
تأكد_يساوي(ف("light tree radar"), 3, "حالة 2")
تأكد_يساوي(ف("noon level list data quick list"), 6, "حالة 3")
تأكد_يساوي(ف("jumps dog yellow planet apple data eye"), 7, "حالة 4")
تأكد_يساوي(ف("level summer tree code noon forest quick"), 7, "حالة 5")
