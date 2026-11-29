# مثال 191360 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter nothe, map rev, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191360-words-nothe-rev-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("market star orange"), "tekramratsegnaro", "حالة 2")
تأكد_يساوي(ف("star eye tent list yellow"), "ratseyetnettsilwolley", "حالة 3")
تأكد_يساوي(ف("rocket over code loop planet code orange the"), "tekcorrevoedocpooltenalpedocegnaro", "حالة 4")
تأكد_يساوي(ف("river window apple eye night tree tent data"), "revirwodniwelppaeyethgineerttnetatad", "حالة 5")
