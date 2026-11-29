# مثال 454954 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter manyv, map sortw, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454954-words-manyv-sortw-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("eye"), ["eey"], "حالة 2")
تأكد_يساوي(ف("code garden pencil dog"), ["ceilnp", "cdeo", "adegnr"], "حالة 3")
تأكد_يساوي(ف("brown dog lazy yellow dog winter orange"), ["ellowy", "einrtw", "aegnor"], "حالة 4")
تأكد_يساوي(ف("cloud over night moon river kayak planet winter night"), ["mnoo", "eorv", "eirrv", "einrtw", "cdlou", "aelnpt", "aakky"], "حالة 5")
