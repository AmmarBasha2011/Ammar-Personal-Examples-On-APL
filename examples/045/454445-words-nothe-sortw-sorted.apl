# مثال 454445 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454445-words-nothe-sortw-sorted.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("silver ocean pencil"), ["aceno", "ceilnp", "eilrsv"], "حالة 2")
تأكد_يساوي(ف("tent planet winter level pencil"), ["aelnpt", "ceilnp", "eellv", "einrtw", "entt"], "حالة 3")
تأكد_يساوي(ف("river winter silver garden list summer tent forest"), ["adegnr", "eforst", "eilrsv", "einrtw", "eirrv", "emmrsu", "entt", "ilst"], "حالة 4")
تأكد_يساوي(ف("fox window purple kayak eye market fox loop tent"), ["aakky", "aekmrt", "dinoww", "eey", "elppru", "entt", "fox", "fox", "loop"], "حالة 5")
