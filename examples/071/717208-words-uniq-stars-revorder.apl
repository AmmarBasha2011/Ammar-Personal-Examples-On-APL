# مثال 717208 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter uniq, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717208-words-uniq-stars-revorder.apl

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
تأكد_يساوي(ف("rocket code ocean"), ["*ocean*", "*code*", "*rocket*"], "حالة 2")
تأكد_يساوي(ف("eye garden tree pencil cloud"), ["*cloud*", "*pencil*", "*garden*"], "حالة 3")
تأكد_يساوي(ف("moon purple banana item forest"), ["*forest*", "*item*"], "حالة 4")
تأكد_يساوي(ف("banana market item fox data level level fox winter"), ["*winter*", "*fox*", "*fox*", "*item*", "*market*"], "حالة 5")
