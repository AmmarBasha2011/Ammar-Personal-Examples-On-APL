# مثال 454815 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter late, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454815-words-late-stars-revorder.apl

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
تأكد_يساوي(ف("apple level"), [], "حالة 2")
تأكد_يساوي(ف("star silver ocean pencil apple"), ["*pencil*", "*ocean*", "*silver*", "*star*"], "حالة 3")
تأكد_يساوي(ف("apple moon river forest pencil"), ["*pencil*", "*river*", "*moon*"], "حالة 4")
تأكد_يساوي(ف("brown dog tree tree dog kayak ocean level forest"), ["*ocean*", "*tree*", "*tree*"], "حالة 5")
