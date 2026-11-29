# مثال 454340 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map cap, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454340-words-nothe-cap-revorder.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("market silver"), ["Silver", "Market"], "حالة 2")
تأكد_يساوي(ف("over market market banana"), ["Banana", "Market", "Market", "Over"], "حالة 3")
تأكد_يساوي(ف("ocean summer brown yellow data jumps"), ["Jumps", "Data", "Yellow", "Brown", "Summer", "Ocean"], "حالة 4")
تأكد_يساوي(ف("jumps window bridge star tent item over night"), ["Night", "Over", "Item", "Tent", "Star", "Bridge", "Window", "Jumps"], "حالة 5")
