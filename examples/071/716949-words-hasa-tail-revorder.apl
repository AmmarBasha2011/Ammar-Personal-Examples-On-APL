# مثال 716949 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة بدون أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter hasa, map tail, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716949-words-hasa-tail-revorder.apl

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
      r.أضف(w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("brown forest night"), [], "حالة 2")
تأكد_يساوي(ف("list ocean banana radar forest lazy"), ["azy", "adar", "anana", "cean"], "حالة 3")
تأكد_يساوي(ف("brown winter rocket river window purple orange"), ["range"], "حالة 4")
تأكد_يساوي(ف("brown river quick garden kayak river the stone eye"), ["ayak", "arden"], "حالة 5")
