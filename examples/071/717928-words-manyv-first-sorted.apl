# مثال 717928 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter manyv, map first, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717928-words-manyv-first-sorted.apl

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
      r.أضف(w[0])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("planet item"), ["i", "p"], "حالة 2")
تأكد_يساوي(ف("cloud river planet eye kayak"), ["c", "e", "k", "p", "r"], "حالة 3")
تأكد_يساوي(ف("winter window brown list lazy night winter summer"), ["s", "w", "w", "w"], "حالة 4")
تأكد_يساوي(ف("star brown banana moon orange brown item"), ["b", "i", "m", "o"], "حالة 5")
