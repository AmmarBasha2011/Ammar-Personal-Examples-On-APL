# مثال 191162 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter uniq, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191162-words-uniq-revup-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tree"), [], "حالة 2")
تأكد_يساوي(ف("jumps fox river item moon"), ["METI", "SPMUJ", "XOF"], "حالة 3")
تأكد_يساوي(ف("orange bridge planet apple kayak summer night the"), ["EGDIRB", "EGNARO", "EHT", "TENALP", "THGIN"], "حالة 4")
تأكد_يساوي(ف("banana kayak code code winter dog purple"), ["EDOC", "EDOC", "GOD", "RETNIW"], "حالة 5")
