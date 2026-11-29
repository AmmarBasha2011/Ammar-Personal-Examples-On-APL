# مثال 717863 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter late, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717863-words-late-stars-revorder.apl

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
    لو w[0] >= "m":
      r.أضف("*" + w + "*")
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("cloud banana"), [], "حالة 2")
تأكد_يساوي(ف("tree data data ocean window"), ["*window*", "*ocean*", "*tree*"], "حالة 3")
تأكد_يساوي(ف("night banana stone moon summer"), ["*summer*", "*moon*", "*stone*", "*night*"], "حالة 4")
تأكد_يساوي(ف("the tree ocean river winter code moon bridge"), ["*moon*", "*winter*", "*river*", "*ocean*", "*tree*", "*the*"], "حالة 5")
