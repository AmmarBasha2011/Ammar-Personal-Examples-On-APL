# مثال 454475 — جملة: ناخد الكلمات غير the، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454475-words-nothe-revup-revorder.apl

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
      r.أضف(w[::-1].علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("level brown winter"), ["RETNIW", "NWORB", "LEVEL"], "حالة 2")
تأكد_يساوي(ف("fox silver winter river star forest"), ["TSEROF", "RATS", "REVIR", "RETNIW", "REVLIS", "XOF"], "حالة 3")
تأكد_يساوي(ف("item radar item rocket level fox planet garden"), ["NEDRAG", "TENALP", "XOF", "LEVEL", "TEKCOR", "METI", "RADAR", "METI"], "حالة 4")
تأكد_يساوي(ف("the banana code moon cloud quick"), ["KCIUQ", "DUOLC", "NOOM", "EDOC", "ANANAB"], "حالة 5")
