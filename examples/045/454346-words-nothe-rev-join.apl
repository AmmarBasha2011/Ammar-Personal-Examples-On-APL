# مثال 454346 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map rev, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454346-words-nothe-rev-join.apl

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
      r.أضف(w[::-1])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tent"), "tnet", "حالة 2")
تأكد_يساوي(ف("quick over purple market forest"), "kciuq revo elprup tekram tserof", "حالة 3")
تأكد_يساوي(ف("stone item summer eye over star"), "enots meti remmus eye revo rats", "حالة 4")
تأكد_يساوي(ف("orange yellow yellow ocean star light orange"), "egnaro wolley wolley naeco rats thgil egnaro", "حالة 5")
