# مثال 191835 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter late, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191835-words-late-stars-revorder.apl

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
تأكد_يساوي(ف("fox tent item"), ["*tent*"], "حالة 2")
تأكد_يساوي(ف("silver forest level data summer"), ["*summer*", "*silver*"], "حالة 3")
تأكد_يساوي(ف("stone apple fox river level"), ["*river*", "*stone*"], "حالة 4")
تأكد_يساوي(ف("market yellow data fox jumps river"), ["*river*", "*yellow*", "*market*"], "حالة 5")
