# مثال 191419 — جملة: ناخد الكلمات غير the، نطبّق أول حرفين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map two, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191419-words-nothe-two-revorder.apl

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
تأكد_يساوي(ف("the cloud star"), ["st", "cl"], "حالة 2")
تأكد_يساوي(ف("dog cloud data winter planet jumps"), ["ju", "pl", "wi", "da", "cl", "do"], "حالة 3")
تأكد_يساوي(ف("noon item cloud radar eye lazy star purple"), ["pu", "st", "la", "ey", "ra", "cl", "it", "no"], "حالة 4")
تأكد_يساوي(ف("ocean tree rocket ocean code dog"), ["do", "co", "oc", "ro", "tr", "oc"], "حالة 5")
