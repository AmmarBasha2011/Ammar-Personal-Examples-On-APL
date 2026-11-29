# مثال 454138 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter uniq, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454138-words-uniq-revup-revorder.apl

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
تأكد_يساوي(ف("level lazy moon"), ["YZAL"], "حالة 2")
تأكد_يساوي(ف("forest forest radar orange winter"), ["RETNIW", "EGNARO", "TSEROF", "TSEROF"], "حالة 3")
تأكد_يساوي(ف("orange winter tent silver item"), ["METI", "REVLIS", "RETNIW", "EGNARO"], "حالة 4")
تأكد_يساوي(ف("river summer purple kayak lazy tree garden"), ["NEDRAG", "YZAL"], "حالة 5")
