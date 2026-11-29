# مثال 453944 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter hasa, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453944-words-hasa-revup-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("night fox tent"), "", "حالة 2")
تأكد_يساوي(ف("cloud winter fox over radar"), "RADAR", "حالة 3")
تأكد_يساوي(ف("jumps noon over forest moon banana fox"), "ANANAB", "حالة 4")
تأكد_يساوي(ف("tent market purple garden orange bridge garden stone list"), "TEKRAM NEDRAG EGNARO NEDRAG", "حالة 5")
