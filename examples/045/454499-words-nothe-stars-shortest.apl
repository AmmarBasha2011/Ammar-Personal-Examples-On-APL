# مثال 454499 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter nothe, map stars, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454499-words-nothe-stars-shortest.apl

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
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("banana"), "*banana*", "حالة 2")
تأكد_يساوي(ف("the jumps radar quick code"), "*code*", "حالة 3")
تأكد_يساوي(ف("window over moon radar silver list river"), "*over*", "حالة 4")
تأكد_يساوي(ف("eye planet tree tree quick rocket the cloud banana"), "*eye*", "حالة 5")
