# مثال 453909 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter hasa, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453909-words-hasa-tail-sorted.apl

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
    لو "a" في w:
      r.أضف(w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tree yellow"), [], "حالة 2")
تأكد_يساوي(ف("planet data silver window item"), ["ata", "lanet"], "حالة 3")
تأكد_يساوي(ف("banana tent orange window ocean garden night planet"), ["anana", "arden", "cean", "lanet", "range"], "حالة 4")
تأكد_يساوي(ف("market yellow yellow brown code jumps light over"), ["arket"], "حالة 5")
