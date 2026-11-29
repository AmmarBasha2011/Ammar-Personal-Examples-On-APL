# مثال 716962 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter hasa, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716962-words-hasa-sortw-revorder.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("level"), [], "حالة 2")
تأكد_يساوي(ف("market bridge list bridge window item"), ["aekmrt"], "حالة 3")
تأكد_يساوي(ف("level item banana yellow noon"), ["aaabnn"], "حالة 4")
تأكد_يساوي(ف("apple loop brown stone radar yellow the"), ["aadrr", "aelpp"], "حالة 5")
