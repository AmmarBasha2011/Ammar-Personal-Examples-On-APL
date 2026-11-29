# مثال 717010 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة بين نجمتين، ونطلع العدد (نسخة بقيم مختلفة)
# words filter hasa, map stars, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717010-words-hasa-stars-count.apl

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
    لو "a" في w:
      r.أضف("*" + w + "*")
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("garden bridge the"), 1, "حالة 2")
تأكد_يساوي(ف("summer yellow star winter"), 1, "حالة 3")
تأكد_يساوي(ف("orange list star quick stone jumps code river"), 2, "حالة 4")
تأكد_يساوي(ف("tree yellow radar stone rocket purple garden"), 2, "حالة 5")
