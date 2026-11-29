# مثال 454311 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter exact, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454311-words-exact-stars-join.apl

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
    لو طول(w) == 6:
      r.أضف("*" + w + "*")
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("market"), "*market*", "حالة 2")
تأكد_يساوي(ف("lazy silver forest jumps cloud forest"), "*silver* *forest* *forest*", "حالة 3")
تأكد_يساوي(ف("window jumps bridge jumps river ocean brown the"), "*window* *bridge*", "حالة 4")
تأكد_يساوي(ف("stone stone yellow rocket stone code silver rocket"), "*yellow* *rocket* *silver* *rocket*", "حالة 5")
