# مثال 716913 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق آخر حرف، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter hasa, map last, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716913-words-hasa-last-first.apl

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
      r.أضف(w[-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("cloud apple garden"), "e", "حالة 2")
تأكد_يساوي(ف("code purple the silver river radar"), "r", "حالة 3")
تأكد_يساوي(ف("yellow dog brown item tree loop lazy brown"), "y", "حالة 4")
تأكد_يساوي(ف("orange code yellow cloud moon level garden over rocket"), "e", "حالة 5")
