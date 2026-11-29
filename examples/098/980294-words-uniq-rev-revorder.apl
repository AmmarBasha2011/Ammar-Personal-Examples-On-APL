# مثال 980294 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق عكس الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter uniq, map rev, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980294-words-uniq-rev-revorder.apl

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
تأكد_يساوي(ف("silver rocket data"), ["tekcor", "revlis"], "حالة 2")
تأكد_يساوي(ف("star dog the noon ocean brown"), ["nworb", "naeco", "eht", "god", "rats"], "حالة 3")
تأكد_يساوي(ف("river item stone river light silver light"), ["thgil", "revlis", "thgil", "enots", "meti"], "حالة 4")
تأكد_يساوي(ف("bridge window pencil forest noon light fox"), ["xof", "thgil", "tserof", "licnep", "egdirb"], "حالة 5")
