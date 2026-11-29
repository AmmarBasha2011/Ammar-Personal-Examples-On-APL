# مثال 717511 — جملة: ناخد الكلمات غير the، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717511-words-nothe-revup-revorder.apl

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
    لو w != "the":
      r.أضف(w[::-1].علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("eye level silver"), ["REVLIS", "LEVEL", "EYE"], "حالة 2")
تأكد_يساوي(ف("fox garden market purple silver code"), ["EDOC", "REVLIS", "ELPRUP", "TEKRAM", "NEDRAG", "XOF"], "حالة 3")
تأكد_يساوي(ف("radar purple yellow radar code planet purple bridge"), ["EGDIRB", "ELPRUP", "TENALP", "EDOC", "RADAR", "WOLLEY", "ELPRUP", "RADAR"], "حالة 4")
تأكد_يساوي(ف("fox market star cloud winter tent code"), ["EDOC", "TNET", "RETNIW", "DUOLC", "RATS", "TEKRAM", "XOF"], "حالة 5")
