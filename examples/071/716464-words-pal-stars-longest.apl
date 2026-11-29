# مثال 716464 — جملة: ناخد الكلمات المتماثلة، نطبّق الكلمة بين نجمتين، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter pal, map stars, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716464-words-pal-stars-longest.apl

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
    لو w == w[::-1]:
      r.أضف("*" + w + "*")
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("kayak garden noon"), "*kayak*", "حالة 2")
تأكد_يساوي(ف("quick tree summer data"), "", "حالة 3")
تأكد_يساوي(ف("river radar kayak banana kayak noon window banana"), "*radar*", "حالة 4")
تأكد_يساوي(ف("rocket star the orange stone light cloud rocket"), "", "حالة 5")
