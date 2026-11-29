# مثال 191515 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191515-words-nothe-stars-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item banana"), ["*banana*", "*item*"], "حالة 2")
تأكد_يساوي(ف("pencil item window eye"), ["*eye*", "*window*", "*item*", "*pencil*"], "حالة 3")
تأكد_يساوي(ف("market forest silver tent apple tent banana"), ["*banana*", "*tent*", "*apple*", "*tent*", "*silver*", "*forest*", "*market*"], "حالة 4")
تأكد_يساوي(ف("noon the noon jumps garden over over the tent"), ["*tent*", "*over*", "*over*", "*garden*", "*jumps*", "*noon*", "*noon*"], "حالة 5")
