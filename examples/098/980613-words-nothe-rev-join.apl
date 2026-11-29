# مثال 980613 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map rev, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980613-words-nothe-rev-join.apl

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
تأكد_يساوي(ف("river quick"), "revir kciuq", "حالة 2")
تأكد_يساوي(ف("stone tree item lazy code banana"), "enots eert meti yzal edoc ananab", "حالة 3")
تأكد_يساوي(ف("kayak apple forest data apple"), "kayak elppa tserof atad elppa", "حالة 4")
تأكد_يساوي(ف("yellow quick window data light quick market code"), "wolley kciuq wodniw atad thgil kciuq tekram edoc", "حالة 5")
