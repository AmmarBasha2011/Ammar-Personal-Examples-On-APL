# مثال 191135 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter uniq, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191135-words-uniq-sortw-sorted.apl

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
تأكد_يساوي(ف("item kayak dog"), ["dgo", "eimt"], "حالة 2")
تأكد_يساوي(ف("list jumps pencil dog ocean"), ["aceno", "ceilnp", "dgo", "ilst", "jmpsu"], "حالة 3")
تأكد_يساوي(ف("jumps tent rocket quick item tree moon noon"), ["cekort", "cikqu", "eimt", "jmpsu"], "حالة 4")
تأكد_يساوي(ف("the star tree light banana orange noon"), ["aegnor", "arst", "eht", "ghilt"], "حالة 5")
