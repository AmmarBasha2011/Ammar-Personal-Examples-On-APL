# مثال 717808 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter late, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717808-words-late-sortw-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item tree"), ["eert"], "حالة 2")
تأكد_يساوي(ف("banana list light loop data yellow"), ["ellowy"], "حالة 3")
تأكد_يساوي(ف("tree code item item star window"), ["dinoww", "arst", "eert"], "حالة 4")
تأكد_يساوي(ف("tent planet rocket light bridge cloud silver apple"), ["eilrsv", "cekort", "aelnpt", "entt"], "حالة 5")
