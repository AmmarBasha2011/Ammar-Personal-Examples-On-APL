# مثال 454757 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter late, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454757-words-late-sortw-sorted.apl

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
تأكد_يساوي(ف("bridge banana lazy"), [], "حالة 2")
تأكد_يساوي(ف("tent item winter stone forest"), ["einrtw", "enost", "entt"], "حالة 3")
تأكد_يساوي(ف("data loop cloud summer apple brown night quick"), ["cikqu", "emmrsu", "ghint"], "حالة 4")
تأكد_يساوي(ف("light winter item yellow night bridge item stone"), ["einrtw", "ellowy", "enost", "ghint"], "حالة 5")
