# مثال 191685 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter late, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191685-words-late-rev-sorted.apl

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
      r.أضف(w[::-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("window kayak noon"), ["noon", "wodniw"], "حالة 2")
تأكد_يساوي(ف("loop yellow lazy ocean"), ["naeco", "wolley"], "حالة 3")
تأكد_يساوي(ف("night night ocean quick the tree purple"), ["eert", "eht", "elprup", "kciuq", "naeco", "thgin", "thgin"], "حالة 4")
تأكد_يساوي(ف("level yellow moon quick fox window light pencil"), ["kciuq", "licnep", "noom", "wodniw", "wolley"], "حالة 5")
