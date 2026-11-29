# مثال 717994 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter manyv, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717994-words-manyv-sortw-sorted.apl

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
    لو طول([c لكل c في w لو c في "aeiou"]) > 1:
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("silver apple jumps"), ["aelpp", "eilrsv"], "حالة 2")
تأكد_يساوي(ف("list level planet data fox"), ["aadt", "aelnpt", "eellv"], "حالة 3")
تأكد_يساوي(ف("star eye list over over apple pencil radar"), ["aadrr", "aelpp", "ceilnp", "eey", "eorv", "eorv"], "حالة 4")
تأكد_يساوي(ف("planet winter market rocket window data item purple"), ["aadt", "aekmrt", "aelnpt", "cekort", "dinoww", "eimt", "einrtw", "elppru"], "حالة 5")
