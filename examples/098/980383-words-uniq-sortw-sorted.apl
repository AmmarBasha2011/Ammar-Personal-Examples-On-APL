# مثال 980383 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter uniq, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980383-words-uniq-sortw-sorted.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tree dog ocean"), ["aceno", "dgo"], "حالة 2")
تأكد_يساوي(ف("code night summer light"), ["cdeo", "ghilt", "ghint"], "حالة 3")
تأكد_يساوي(ف("apple light code kayak winter dog jumps light"), ["cdeo", "dgo", "einrtw", "ghilt", "ghilt", "jmpsu"], "حالة 4")
تأكد_يساوي(ف("tent purple item night jumps apple forest radar cloud"), ["cdlou", "eforst", "eimt", "ghint", "jmpsu"], "حالة 5")
