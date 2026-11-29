# مثال 980671 — جملة: ناخد الكلمات غير the، نطبّق أول حرفين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map two, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980671-words-nothe-two-sorted.apl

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
      r.أضف(w[:2])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("rocket winter orange"), ["or", "ro", "wi"], "حالة 2")
تأكد_يساوي(ف("yellow the over item"), ["it", "ov", "ye"], "حالة 3")
تأكد_يساوي(ف("purple rocket radar star night over silver garden"), ["ga", "ni", "ov", "pu", "ra", "ro", "si", "st"], "حالة 4")
تأكد_يساوي(ف("list rocket item night forest cloud"), ["cl", "fo", "it", "li", "ni", "ro"], "حالة 5")
