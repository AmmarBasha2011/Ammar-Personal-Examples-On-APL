# مثال 191050 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter uniq, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191050-words-uniq-rev-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("silver over"), ["revo", "revlis"], "حالة 2")
تأكد_يساوي(ف("stone banana level data"), ["enots"], "حالة 3")
تأكد_يساوي(ف("yellow planet brown summer fox moon planet"), ["xof", "tenalp", "tenalp", "nworb"], "حالة 4")
تأكد_يساوي(ف("list stone kayak purple code window jumps cloud"), ["tsil", "spmuj", "enots", "edoc", "duolc"], "حالة 5")
