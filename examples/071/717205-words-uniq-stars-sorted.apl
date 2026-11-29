# مثال 717205 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter uniq, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717205-words-uniq-stars-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("eye purple the"), ["*the*"], "حالة 2")
تأكد_يساوي(ف("stone fox eye planet"), ["*fox*", "*planet*", "*stone*"], "حالة 3")
تأكد_يساوي(ف("noon moon window stone summer item"), ["*item*", "*stone*"], "حالة 4")
تأكد_يساوي(ف("item the apple apple apple garden eye"), ["*garden*", "*item*", "*the*"], "حالة 5")
