# مثال 191512 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191512-words-nothe-stars-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("lazy lazy"), ["*lazy*", "*lazy*"], "حالة 2")
تأكد_يساوي(ف("eye tent winter tree dog level"), ["*dog*", "*eye*", "*level*", "*tent*", "*tree*", "*winter*"], "حالة 3")
تأكد_يساوي(ف("yellow light loop tent jumps"), ["*jumps*", "*light*", "*loop*", "*tent*", "*yellow*"], "حالة 4")
تأكد_يساوي(ف("apple eye noon over bridge summer summer purple tent"), ["*apple*", "*bridge*", "*eye*", "*noon*", "*over*", "*purple*", "*summer*", "*summer*", "*tent*"], "حالة 5")
