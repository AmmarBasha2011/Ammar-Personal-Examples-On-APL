# مثال 453312 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter vend, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453312-words-vend-stars-sorted.apl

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
    لو w[-1] في "aeiou":
      r.أضف("*" + w + "*")
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("loop the"), ["*the*"], "حالة 2")
تأكد_يساوي(ف("window moon apple pencil"), ["*apple*"], "حالة 3")
تأكد_يساوي(ف("cloud pencil level noon bridge"), ["*bridge*"], "حالة 4")
تأكد_يساوي(ف("planet winter banana loop banana kayak jumps"), ["*banana*", "*banana*"], "حالة 5")
