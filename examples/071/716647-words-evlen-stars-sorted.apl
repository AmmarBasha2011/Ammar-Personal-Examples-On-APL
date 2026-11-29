# مثال 716647 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter evlen, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716647-words-evlen-stars-sorted.apl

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
    لو طول(w) % 2 == 0:
      r.أضف("*" + w + "*")
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("purple stone fox"), ["*purple*"], "حالة 2")
تأكد_يساوي(ف("jumps planet the purple quick purple"), ["*planet*", "*purple*", "*purple*"], "حالة 3")
تأكد_يساوي(ف("moon code banana orange river over"), ["*banana*", "*code*", "*moon*", "*orange*", "*over*"], "حالة 4")
تأكد_يساوي(ف("noon light silver over river level light"), ["*noon*", "*over*", "*silver*"], "حالة 5")
