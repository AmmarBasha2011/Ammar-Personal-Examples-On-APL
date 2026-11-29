# مثال 717212 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter uniq, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717212-words-uniq-stars-desc.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف("*" + w + "*")
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("moon"), [], "حالة 2")
تأكد_يساوي(ف("silver purple moon tree eye level"), ["*silver*"], "حالة 3")
تأكد_يساوي(ف("river level apple ocean orange the noon"), ["*the*", "*orange*", "*ocean*"], "حالة 4")
تأكد_يساوي(ف("item level market eye eye pencil bridge quick"), ["*quick*", "*pencil*", "*market*", "*item*", "*bridge*"], "حالة 5")
