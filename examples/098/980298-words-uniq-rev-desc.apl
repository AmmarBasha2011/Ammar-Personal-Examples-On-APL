# مثال 980298 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter uniq, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980298-words-uniq-rev-desc.apl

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
تأكد_يساوي(ف("banana"), [], "حالة 2")
تأكد_يساوي(ف("summer jumps cloud stone ocean ocean"), ["spmuj", "naeco", "naeco", "enots", "duolc"], "حالة 3")
تأكد_يساوي(ف("loop eye lazy tent dog list quick tree"), ["yzal", "tsil", "kciuq", "god"], "حالة 4")
تأكد_يساوي(ف("dog river apple apple night winter"), ["thgin", "retniw", "god"], "حالة 5")
