# مثال 716831 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بين نجمتين، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter early, map stars, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716831-words-early-stars-cat.apl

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
    لو w[0] < "m":
      r.أضف("*" + w + "*")
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("eye quick noon"), "*eye*", "حالة 2")
تأكد_يساوي(ف("radar rocket window summer"), "", "حالة 3")
تأكد_يساوي(ف("light apple market dog garden dog ocean"), "*light**apple**dog**garden**dog*", "حالة 4")
تأكد_يساوي(ف("kayak yellow night quick level purple cloud cloud light"), "*kayak**level**cloud**cloud**light*", "حالة 5")
