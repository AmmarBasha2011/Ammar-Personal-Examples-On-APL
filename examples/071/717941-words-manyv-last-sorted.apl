# مثال 717941 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق آخر حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter manyv, map last, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717941-words-manyv-last-sorted.apl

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
    لو طول([c لكل c في w لو c في "aeiou"]) > 1:
      r.أضف(w[-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("banana"), ["a"], "حالة 2")
تأكد_يساوي(ف("star forest silver light"), ["r", "t"], "حالة 3")
تأكد_يساوي(ف("over winter jumps data code garden planet"), ["a", "e", "n", "r", "r", "t"], "حالة 4")
تأكد_يساوي(ف("planet garden apple cloud stone code kayak tree level"), ["d", "e", "e", "e", "e", "k", "l", "n", "t"], "حالة 5")
