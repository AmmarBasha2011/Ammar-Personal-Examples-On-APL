# مثال 453007 — جملة: ناخد الكلمات الكلمات الأقصر من 4 حروف، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter short, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453007-words-short-revup-join.apl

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
    لو طول(w) < 4:
      r.أضف(w[::-1].علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tent market light"), "", "حالة 2")
تأكد_يساوي(ف("rocket silver apple the river level"), "EHT", "حالة 3")
تأكد_يساوي(ف("tree window code river rocket market fox"), "XOF", "حالة 4")
تأكد_يساوي(ف("eye winter the yellow dog apple planet"), "EYE EHT GOD", "حالة 5")
