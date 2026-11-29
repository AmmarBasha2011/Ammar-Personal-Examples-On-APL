# مثال 453927 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق حروف الكلمة مرتبة، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter hasa, map sortw, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453927-words-hasa-sortw-last.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("pencil silver"), "", "حالة 2")
تأكد_يساوي(ف("stone pencil jumps market stone list"), "aekmrt", "حالة 3")
تأكد_يساوي(ف("jumps silver pencil list eye light light fox"), "", "حالة 4")
تأكد_يساوي(ف("eye noon dog silver winter star quick code forest"), "arst", "حالة 5")
