# مثال 190644 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter evlen, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190644-words-evlen-stars-desc.apl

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
تأكد_يساوي(ف("window dog light"), ["*window*"], "حالة 2")
تأكد_يساوي(ف("fox code night forest"), ["*forest*", "*code*"], "حالة 3")
تأكد_يساوي(ف("noon cloud tree apple noon planet"), ["*tree*", "*planet*", "*noon*", "*noon*"], "حالة 4")
تأكد_يساوي(ف("loop winter orange cloud level yellow light planet bridge"), ["*yellow*", "*winter*", "*planet*", "*orange*", "*loop*", "*bridge*"], "حالة 5")
