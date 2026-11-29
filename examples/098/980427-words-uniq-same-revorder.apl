# مثال 980427 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة كما هي، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter uniq, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980427-words-uniq-same-revorder.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("garden bridge list"), ["list", "bridge", "garden"], "حالة 2")
تأكد_يساوي(ف("over fox quick rocket code orange"), ["orange", "code", "rocket", "quick", "fox", "over"], "حالة 3")
تأكد_يساوي(ف("market garden window market tent river"), ["market", "garden", "market"], "حالة 4")
تأكد_يساوي(ف("star apple cloud data over market kayak forest"), ["forest", "market", "over", "cloud", "star"], "حالة 5")
