# مثال 453615 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter evlen, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453615-words-evlen-stars-desc.apl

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
تأكد_يساوي(ف("noon data quick"), ["*noon*", "*data*"], "حالة 2")
تأكد_يساوي(ف("tent jumps night list tent"), ["*tent*", "*tent*", "*list*"], "حالة 3")
تأكد_يساوي(ف("stone night purple item noon"), ["*purple*", "*noon*", "*item*"], "حالة 4")
تأكد_يساوي(ف("moon banana tree brown code ocean stone cloud"), ["*tree*", "*moon*", "*code*", "*banana*"], "حالة 5")
