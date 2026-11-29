# مثال 716901 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter hasa, map first, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716901-words-hasa-first-revorder.apl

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
      r.أضف(w[0])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("list tent"), [], "حالة 2")
تأكد_يساوي(ف("pencil light market moon winter"), ["m"], "حالة 3")
تأكد_يساوي(ف("eye code ocean cloud quick kayak orange lazy"), ["l", "o", "k", "o"], "حالة 4")
تأكد_يساوي(ف("quick forest planet lazy cloud the planet"), ["p", "l", "p"], "حالة 5")
