# مثال 190952 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter hasa, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190952-words-hasa-sortw-revorder.apl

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
تأكد_يساوي(ف("moon pencil ocean"), ["aceno"], "حالة 2")
تأكد_يساوي(ف("loop loop market code ocean garden"), ["adegnr", "aceno", "aekmrt"], "حالة 3")
تأكد_يساوي(ف("winter bridge pencil rocket brown bridge over"), [], "حالة 4")
تأكد_يساوي(ف("stone window night star lazy code loop item"), ["alyz", "arst"], "حالة 5")
