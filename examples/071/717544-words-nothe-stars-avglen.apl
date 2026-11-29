# مثال 717544 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع متوسط الطول (قسمة صحيحة) (نسخة بقيم مختلفة)
# words filter nothe, map stars, reduce avglen
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717544-words-nothe-stars-avglen.apl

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
  لو طول(r) == 0:
    ارجع 0
  ارجع sum([طول(y) لكل y في r]) // طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("cloud stone purple"), 7, "حالة 2")
تأكد_يساوي(ف("fox cloud river loop fox"), 6, "حالة 3")
تأكد_يساوي(ف("purple bridge banana market moon jumps"), 7, "حالة 4")
تأكد_يساوي(ف("bridge night radar market orange loop planet planet garden"), 7, "حالة 5")
