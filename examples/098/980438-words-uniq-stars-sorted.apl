# مثال 980438 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter uniq, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980438-words-uniq-stars-sorted.apl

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
تأكد_يساوي(ف("apple"), [], "حالة 2")
تأكد_يساوي(ف("list bridge brown dog cloud summer"), ["*bridge*", "*brown*", "*cloud*", "*dog*", "*list*"], "حالة 3")
تأكد_يساوي(ف("winter market winter night stone"), ["*market*", "*night*", "*stone*", "*winter*", "*winter*"], "حالة 4")
تأكد_يساوي(ف("orange eye jumps light forest quick"), ["*forest*", "*jumps*", "*light*", "*orange*", "*quick*"], "حالة 5")
