# مثال 453954 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق العكس بحروف كبيرة، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter hasa, map revup, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453954-words-hasa-revup-initials.apl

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
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("market purple apple"), "TE", "حالة 2")
تأكد_يساوي(ف("planet the moon market"), "TT", "حالة 3")
تأكد_يساوي(ف("stone winter planet over data lazy light"), "TAY", "حالة 4")
تأكد_يساوي(ف("silver winter summer ocean list tree purple"), "N", "حالة 5")
