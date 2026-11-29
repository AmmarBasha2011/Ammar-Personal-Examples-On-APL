# مثال 453805 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter early, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453805-words-early-stars-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("jumps item radar"), ["*jumps*", "*item*"], "حالة 2")
تأكد_يساوي(ف("garden pencil quick stone rocket"), ["*garden*"], "حالة 3")
تأكد_يساوي(ف("radar planet cloud code jumps purple"), ["*jumps*", "*code*", "*cloud*"], "حالة 4")
تأكد_يساوي(ف("the loop purple over banana river"), ["*loop*", "*banana*"], "حالة 5")
