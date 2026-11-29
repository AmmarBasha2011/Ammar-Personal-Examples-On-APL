# مثال 454351 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454351-words-nothe-rev-sorted.apl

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
      r.أضف(w[::-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("market"), ["tekram"], "حالة 2")
تأكد_يساوي(ف("star rocket window winter eye tree"), ["eert", "eye", "rats", "retniw", "tekcor", "wodniw"], "حالة 3")
تأكد_يساوي(ف("jumps quick ocean dog orange brown window"), ["egnaro", "god", "kciuq", "naeco", "nworb", "spmuj", "wodniw"], "حالة 4")
تأكد_يساوي(ف("noon over over kayak brown code winter pencil"), ["edoc", "kayak", "licnep", "noon", "nworb", "retniw", "revo", "revo"], "حالة 5")
