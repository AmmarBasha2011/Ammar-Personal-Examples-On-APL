# مثال 453888 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرفين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter hasa, map two, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453888-words-hasa-two-revorder.apl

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
      r.أضف(w[:2])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("radar apple item"), ["ap", "ra"], "حالة 2")
تأكد_يساوي(ف("rocket garden market quick quick lazy"), ["la", "ma", "ga"], "حالة 3")
تأكد_يساوي(ف("orange cloud pencil orange silver item rocket data"), ["da", "or", "or"], "حالة 4")
تأكد_يساوي(ف("quick moon over rocket river noon fox radar"), ["ra"], "حالة 5")
