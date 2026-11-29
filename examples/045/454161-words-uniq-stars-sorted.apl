# مثال 454161 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter uniq, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454161-words-uniq-stars-sorted.apl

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
تأكد_يساوي(ف("summer dog radar"), ["*dog*"], "حالة 2")
تأكد_يساوي(ف("window jumps forest banana list summer"), ["*forest*", "*jumps*", "*list*"], "حالة 3")
تأكد_يساوي(ف("cloud noon river orange moon list"), ["*cloud*", "*list*", "*orange*"], "حالة 4")
تأكد_يساوي(ف("pencil cloud orange yellow tree ocean"), ["*cloud*", "*ocean*", "*orange*", "*pencil*"], "حالة 5")
