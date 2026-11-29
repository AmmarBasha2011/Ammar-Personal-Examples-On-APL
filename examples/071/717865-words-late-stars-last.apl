# مثال 717865 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة بين نجمتين، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter late, map stars, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717865-words-late-stars-last.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("radar noon lazy"), "*noon*", "حالة 2")
تأكد_يساوي(ف("tent jumps summer jumps radar garden"), "*radar*", "حالة 3")
تأكد_يساوي(ف("list market purple level tent apple"), "*tent*", "حالة 4")
تأكد_يساوي(ف("market loop list window dog eye level stone"), "*stone*", "حالة 5")
