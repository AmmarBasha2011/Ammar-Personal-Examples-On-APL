# مثال 980148 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق آخر حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter hasa, map last, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980148-words-hasa-last-sorted.apl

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
      r.أضف(w[-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("market planet"), ["t", "t"], "حالة 2")
تأكد_يساوي(ف("brown radar pencil moon star"), ["r", "r"], "حالة 3")
تأكد_يساوي(ف("item eye kayak window river forest market"), ["k", "t"], "حالة 4")
تأكد_يساوي(ف("winter item star kayak radar yellow"), ["k", "r", "r"], "حالة 5")
