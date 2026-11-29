# مثال 717540 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter nothe, map stars, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717540-words-nothe-stars-first.apl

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
      r.أضف("*" + w + "*")
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("rocket"), "*rocket*", "حالة 2")
تأكد_يساوي(ف("planet winter window over star"), "*planet*", "حالة 3")
تأكد_يساوي(ف("night the cloud code planet silver"), "*night*", "حالة 4")
تأكد_يساوي(ف("ocean kayak stone forest garden banana"), "*ocean*", "حالة 5")
