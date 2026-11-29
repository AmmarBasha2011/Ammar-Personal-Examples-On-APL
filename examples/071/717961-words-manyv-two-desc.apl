# مثال 717961 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق أول حرفين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter manyv, map two, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717961-words-manyv-two-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("level cloud banana"), ["le", "cl", "ba"], "حالة 2")
تأكد_يساوي(ف("brown forest eye winter"), ["wi", "fo", "ey"], "حالة 3")
تأكد_يساوي(ف("data loop winter fox list the pencil fox"), ["wi", "pe", "lo", "da"], "حالة 4")
تأكد_يساوي(ف("over moon tree code orange lazy lazy night"), ["tr", "ov", "or", "mo", "co"], "حالة 5")
