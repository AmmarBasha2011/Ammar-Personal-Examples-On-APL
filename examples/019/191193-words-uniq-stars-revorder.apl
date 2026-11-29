# مثال 191193 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter uniq, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191193-words-uniq-stars-revorder.apl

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
تأكد_يساوي(ف("garden over garden"), ["*garden*", "*over*", "*garden*"], "حالة 2")
تأكد_يساوي(ف("lazy data ocean dog forest river"), ["*forest*", "*dog*", "*ocean*", "*lazy*"], "حالة 3")
تأكد_يساوي(ف("ocean the jumps cloud garden winter winter jumps"), ["*jumps*", "*winter*", "*winter*", "*garden*", "*cloud*", "*jumps*", "*the*", "*ocean*"], "حالة 4")
تأكد_يساوي(ف("market light tree dog the forest list kayak"), ["*list*", "*forest*", "*the*", "*dog*", "*light*", "*market*"], "حالة 5")
