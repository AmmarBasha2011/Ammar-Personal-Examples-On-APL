# مثال 979887 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter evlen, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979887-words-evlen-stars-sorted.apl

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
تأكد_يساوي(ف("tree"), ["*tree*"], "حالة 2")
تأكد_يساوي(ف("stone orange fox yellow loop"), ["*loop*", "*orange*", "*yellow*"], "حالة 3")
تأكد_يساوي(ف("star item pencil purple the silver fox market"), ["*item*", "*market*", "*pencil*", "*purple*", "*silver*", "*star*"], "حالة 4")
تأكد_يساوي(ف("tent code quick market dog bridge over dog"), ["*bridge*", "*code*", "*market*", "*over*", "*tent*"], "حالة 5")
