# مثال 716654 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter evlen, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716654-words-evlen-stars-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("planet"), ["*planet*"], "حالة 2")
تأكد_يساوي(ف("night market night dog market"), ["*market*", "*market*"], "حالة 3")
تأكد_يساوي(ف("market market moon tree noon over"), ["*tree*", "*over*", "*noon*", "*moon*", "*market*", "*market*"], "حالة 4")
تأكد_يساوي(ف("summer kayak tent ocean item planet"), ["*tent*", "*summer*", "*planet*", "*item*"], "حالة 5")
