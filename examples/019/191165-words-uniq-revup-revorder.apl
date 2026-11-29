# مثال 191165 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter uniq, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191165-words-uniq-revup-revorder.apl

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
      r.أضف(w[::-1].علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("light silver planet"), ["TENALP", "REVLIS", "THGIL"], "حالة 2")
تأكد_يساوي(ف("ocean ocean quick tent planet"), ["TENALP", "KCIUQ", "NAECO", "NAECO"], "حالة 3")
تأكد_يساوي(ف("forest list tree river banana"), ["TSIL", "TSEROF"], "حالة 4")
تأكد_يساوي(ف("radar quick summer summer summer quick"), ["KCIUQ", "KCIUQ"], "حالة 5")
