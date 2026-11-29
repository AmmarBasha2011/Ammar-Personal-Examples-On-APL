# مثال 453774 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق العكس بحروف كبيرة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter early, map revup, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453774-words-early-revup-first.apl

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
    لو w[0] < "m":
      r.أضف(w[::-1].علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("brown orange lazy"), "NWORB", "حالة 2")
تأكد_يساوي(ف("list apple river fox"), "TSIL", "حالة 3")
تأكد_يساوي(ف("light silver rocket apple dog tent"), "THGIL", "حالة 4")
تأكد_يساوي(ف("over orange garden pencil brown item orange stone quick"), "NEDRAG", "حالة 5")
