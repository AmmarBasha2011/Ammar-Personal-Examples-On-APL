# مثال 191927 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق أول حرفين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter manyv, map two, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191927-words-manyv-two-sorted.apl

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
      r.أضف(w[:2])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("yellow"), ["ye"], "حالة 2")
تأكد_يساوي(ف("loop data fox list apple light"), ["ap", "da", "lo"], "حالة 3")
تأكد_يساوي(ف("market cloud forest the purple jumps"), ["cl", "fo", "ma", "pu"], "حالة 4")
تأكد_يساوي(ف("bridge banana silver yellow eye dog jumps light level"), ["ba", "br", "ey", "le", "si", "ye"], "حالة 5")
