# مثال 980445 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter uniq, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980445-words-uniq-stars-desc.apl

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
تأكد_يساوي(ف("lazy"), ["*lazy*"], "حالة 2")
تأكد_يساوي(ف("rocket code tree yellow"), ["*rocket*", "*code*"], "حالة 3")
تأكد_يساوي(ف("noon stone quick code fox yellow moon river"), ["*stone*", "*quick*", "*fox*", "*code*"], "حالة 4")
تأكد_يساوي(ف("tree loop quick loop the ocean data light"), ["*the*", "*quick*", "*ocean*", "*light*"], "حالة 5")
