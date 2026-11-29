# مثال 454500 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454500-words-nothe-stars-sorted.apl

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
    لو w != "the":
      r.أضف("*" + w + "*")
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("level orange"), ["*level*", "*orange*"], "حالة 2")
تأكد_يساوي(ف("kayak moon winter light summer"), ["*kayak*", "*light*", "*moon*", "*summer*", "*winter*"], "حالة 3")
تأكد_يساوي(ف("stone banana rocket dog orange"), ["*banana*", "*dog*", "*orange*", "*rocket*", "*stone*"], "حالة 4")
تأكد_يساوي(ف("garden eye bridge brown rocket forest kayak list forest"), ["*bridge*", "*brown*", "*eye*", "*forest*", "*forest*", "*garden*", "*kayak*", "*list*", "*rocket*"], "حالة 5")
