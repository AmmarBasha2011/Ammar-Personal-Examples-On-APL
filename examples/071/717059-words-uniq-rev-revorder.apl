# مثال 717059 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق عكس الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter uniq, map rev, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717059-words-uniq-rev-revorder.apl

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
      r.أضف(w[::-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("pencil the"), ["eht", "licnep"], "حالة 2")
تأكد_يساوي(ف("market fox bridge brown winter tree"), ["retniw", "nworb", "egdirb", "xof", "tekram"], "حالة 3")
تأكد_يساوي(ف("dog window rocket light purple winter orange"), ["egnaro", "retniw", "thgil", "tekcor", "god"], "حالة 4")
تأكد_يساوي(ف("noon cloud jumps jumps eye forest"), ["tserof", "spmuj", "spmuj", "duolc"], "حالة 5")
