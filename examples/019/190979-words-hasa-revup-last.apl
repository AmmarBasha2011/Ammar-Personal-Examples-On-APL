# مثال 190979 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق العكس بحروف كبيرة، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter hasa, map revup, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190979-words-hasa-revup-last.apl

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
      r.أضف(w[::-1].علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple code"), "ELPPA", "حالة 2")
تأكد_يساوي(ف("apple planet tent code list banana"), "ANANAB", "حالة 3")
تأكد_يساوي(ف("night market fox stone light level tree"), "TEKRAM", "حالة 4")
تأكد_يساوي(ف("eye garden garden list market rocket silver over"), "TEKRAM", "حالة 5")
