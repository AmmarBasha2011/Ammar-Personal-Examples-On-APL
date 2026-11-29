# مثال 454467 — جملة: ناخد الكلمات غير the، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454467-words-nothe-revup-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("winter night"), "RETNIW THGIN", "حالة 2")
تأكد_يساوي(ف("eye brown silver item eye kayak"), "EYE NWORB REVLIS METI EYE KAYAK", "حالة 3")
تأكد_يساوي(ف("data banana garden silver the cloud cloud"), "ATAD ANANAB NEDRAG REVLIS DUOLC DUOLC", "حالة 4")
تأكد_يساوي(ف("silver tent pencil noon the brown light"), "REVLIS TNET LICNEP NOON NWORB THGIL", "حالة 5")
