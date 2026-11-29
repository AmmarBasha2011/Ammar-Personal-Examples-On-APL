# مثال 717537 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter nothe, map stars, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717537-words-nothe-stars-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("winter garden"), 2, "حالة 2")
تأكد_يساوي(ف("level noon rocket star jumps"), 5, "حالة 3")
تأكد_يساوي(ف("fox kayak stone tent night fox planet"), 6, "حالة 4")
تأكد_يساوي(ف("jumps pencil brown item eye code"), 6, "حالة 5")
