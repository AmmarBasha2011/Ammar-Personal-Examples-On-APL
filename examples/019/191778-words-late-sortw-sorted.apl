# مثال 191778 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter late, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191778-words-late-sortw-sorted.apl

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
    لو w[0] >= "m":
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("winter"), ["einrtw"], "حالة 2")
تأكد_يساوي(ف("quick river fox banana bridge"), ["cikqu", "eirrv"], "حالة 3")
تأكد_يساوي(ف("orange orange winter tree light silver"), ["aegnor", "aegnor", "eert", "eilrsv", "einrtw"], "حالة 4")
تأكد_يساوي(ف("jumps tree cloud window moon apple planet jumps"), ["aelnpt", "dinoww", "eert", "mnoo"], "حالة 5")
