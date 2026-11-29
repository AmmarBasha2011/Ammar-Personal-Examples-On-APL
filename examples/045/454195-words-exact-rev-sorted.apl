# مثال 454195 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter exact, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454195-words-exact-rev-sorted.apl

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
    لو طول(w) == 5:
      r.أضف(w[::-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("level rocket purple"), ["level"], "حالة 2")
تأكد_يساوي(ف("night purple cloud pencil bridge light"), ["duolc", "thgil", "thgin"], "حالة 3")
تأكد_يساوي(ف("data yellow window banana banana lazy the garden"), [], "حالة 4")
تأكد_يساوي(ف("river moon brown quick tree radar forest tent ocean"), ["kciuq", "naeco", "nworb", "radar", "revir"], "حالة 5")
