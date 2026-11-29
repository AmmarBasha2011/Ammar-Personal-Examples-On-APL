# مثال 454407 — جملة: ناخد الكلمات غير the، نطبّق أول حرفين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map two, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454407-words-nothe-two-revorder.apl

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
تأكد_يساوي(ف("fox code ocean"), ["oc", "co", "fo"], "حالة 2")
تأكد_يساوي(ف("tree noon window data over"), ["ov", "da", "wi", "no", "tr"], "حالة 3")
تأكد_يساوي(ف("moon cloud tree quick orange"), ["or", "qu", "tr", "cl", "mo"], "حالة 4")
تأكد_يساوي(ف("garden river silver brown river market data"), ["da", "ma", "ri", "br", "si", "ri", "ga"], "حالة 5")
