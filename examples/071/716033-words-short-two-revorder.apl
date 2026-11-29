# مثال 716033 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق أول حرفين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter short, map two, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716033-words-short-two-revorder.apl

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
    لو طول(w) < 6:
      r.أضف(w[:2])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("code brown"), ["br", "co"], "حالة 2")
تأكد_يساوي(ف("dog summer summer list"), ["li", "do"], "حالة 3")
تأكد_يساوي(ف("data the planet orange winter brown pencil"), ["br", "th", "da"], "حالة 4")
تأكد_يساوي(ف("bridge jumps tent kayak forest silver river night item"), ["it", "ni", "ri", "ka", "te", "ju"], "حالة 5")
