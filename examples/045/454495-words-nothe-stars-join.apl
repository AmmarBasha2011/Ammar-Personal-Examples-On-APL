# مثال 454495 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454495-words-nothe-stars-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("window"), "*window*", "حالة 2")
تأكد_يساوي(ف("kayak level code garden"), "*kayak* *level* *code* *garden*", "حالة 3")
تأكد_يساوي(ف("rocket kayak planet purple kayak night planet"), "*rocket* *kayak* *planet* *purple* *kayak* *night* *planet*", "حالة 4")
تأكد_يساوي(ف("dog jumps level planet over code star data"), "*dog* *jumps* *level* *planet* *over* *code* *star* *data*", "حالة 5")
