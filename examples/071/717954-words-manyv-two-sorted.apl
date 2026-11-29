# مثال 717954 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق أول حرفين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter manyv, map two, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717954-words-manyv-two-sorted.apl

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
تأكد_يساوي(ف("river"), ["ri"], "حالة 2")
تأكد_يساوي(ف("garden star river level"), ["ga", "le", "ri"], "حالة 3")
تأكد_يساوي(ف("light loop moon code purple lazy night eye"), ["co", "ey", "lo", "mo", "pu"], "حالة 4")
تأكد_يساوي(ف("purple eye code yellow yellow planet list star radar"), ["co", "ey", "pl", "pu", "ra", "ye", "ye"], "حالة 5")
