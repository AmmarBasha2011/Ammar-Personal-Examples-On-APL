# مثال 190991 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة كما هي، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter hasa, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190991-words-hasa-same-revorder.apl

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
      r.أضف(w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("yellow cloud lazy"), ["lazy"], "حالة 2")
تأكد_يساوي(ف("jumps banana tree jumps"), ["banana"], "حالة 3")
تأكد_يساوي(ف("planet eye forest quick purple moon forest tree"), ["planet"], "حالة 4")
تأكد_يساوي(ف("brown silver pencil rocket stone pencil star market star"), ["star", "market", "star"], "حالة 5")
