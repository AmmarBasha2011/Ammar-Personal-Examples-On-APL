# مثال 189853 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter long, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189853-words-long-rev-sorted.apl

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
    لو طول(w) > 3:
      r.أضف(w[::-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("ocean level item"), ["level", "meti", "naeco"], "حالة 2")
تأكد_يساوي(ف("over forest fox banana"), ["ananab", "revo", "tserof"], "حالة 3")
تأكد_يساوي(ف("tree item banana jumps code planet loop planet"), ["ananab", "edoc", "eert", "meti", "pool", "spmuj", "tenalp", "tenalp"], "حالة 4")
تأكد_يساوي(ف("yellow window over tent silver light list summer eye"), ["remmus", "revlis", "revo", "thgil", "tnet", "tsil", "wodniw", "wolley"], "حالة 5")
