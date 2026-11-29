# مثال 191487 — جملة: ناخد الكلمات غير the، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191487-words-nothe-revup-revorder.apl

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
تأكد_يساوي(ف("tent kayak river"), ["REVIR", "KAYAK", "TNET"], "حالة 2")
تأكد_يساوي(ف("winter purple kayak data night"), ["THGIN", "ATAD", "KAYAK", "ELPRUP", "RETNIW"], "حالة 3")
تأكد_يساوي(ف("bridge code radar quick apple planet purple"), ["ELPRUP", "TENALP", "ELPPA", "KCIUQ", "RADAR", "EDOC", "EGDIRB"], "حالة 4")
تأكد_يساوي(ف("river purple brown noon yellow cloud"), ["DUOLC", "WOLLEY", "NOON", "NWORB", "ELPRUP", "REVIR"], "حالة 5")
