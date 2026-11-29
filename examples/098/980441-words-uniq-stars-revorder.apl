# مثال 980441 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter uniq, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980441-words-uniq-stars-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("cloud dog"), ["*dog*", "*cloud*"], "حالة 2")
تأكد_يساوي(ف("river planet window kayak stone orange"), ["*orange*", "*stone*", "*planet*"], "حالة 3")
تأكد_يساوي(ف("planet orange loop brown light"), ["*light*", "*brown*", "*orange*", "*planet*"], "حالة 4")
تأكد_يساوي(ف("tent list jumps kayak eye list level light purple"), ["*light*", "*list*", "*jumps*", "*list*"], "حالة 5")
