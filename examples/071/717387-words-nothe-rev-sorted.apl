# مثال 717387 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717387-words-nothe-rev-sorted.apl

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
تأكد_يساوي(ف("cloud orange"), ["duolc", "egnaro"], "حالة 2")
تأكد_يساوي(ف("apple star item light"), ["elppa", "meti", "rats", "thgil"], "حالة 3")
تأكد_يساوي(ف("window bridge the level pencil eye garden"), ["egdirb", "eye", "level", "licnep", "nedrag", "wodniw"], "حالة 4")
تأكد_يساوي(ف("dog light light yellow star tent dog"), ["god", "god", "rats", "thgil", "thgil", "tnet", "wolley"], "حالة 5")
