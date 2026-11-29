# مثال 190640 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter evlen, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190640-words-evlen-stars-revorder.apl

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
    لو طول(w) % 2 == 0:
      r.أضف("*" + w + "*")
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("data quick"), ["*data*"], "حالة 2")
تأكد_يساوي(ف("bridge banana tent silver"), ["*silver*", "*tent*", "*banana*", "*bridge*"], "حالة 3")
تأكد_يساوي(ف("code code ocean silver river banana market"), ["*market*", "*banana*", "*silver*", "*code*", "*code*"], "حالة 4")
تأكد_يساوي(ف("light planet the pencil brown radar over tent"), ["*tent*", "*over*", "*pencil*", "*planet*"], "حالة 5")
