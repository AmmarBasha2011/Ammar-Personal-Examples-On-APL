# مثال 717443 — جملة: ناخد الكلمات غير the، نطبّق أول حرفين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map two, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717443-words-nothe-two-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("forest apple"), ["ap", "fo"], "حالة 2")
تأكد_يساوي(ف("radar star brown lazy"), ["la", "br", "st", "ra"], "حالة 3")
تأكد_يساوي(ف("summer stone banana winter bridge silver"), ["si", "br", "wi", "ba", "st", "su"], "حالة 4")
تأكد_يساوي(ف("noon yellow star river data item market bridge the"), ["br", "ma", "it", "da", "ri", "st", "ye", "no"], "حالة 5")
