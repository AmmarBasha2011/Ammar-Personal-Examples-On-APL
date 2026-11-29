# مثال 454947 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter manyv, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454947-words-manyv-sortw-sorted.apl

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
تأكد_يساوي(ف("purple cloud"), ["cdlou", "elppru"], "حالة 2")
تأكد_يساوي(ف("apple tree orange lazy pencil purple"), ["aegnor", "aelpp", "ceilnp", "eert", "elppru"], "حالة 3")
تأكد_يساوي(ف("apple silver market summer banana ocean"), ["aaabnn", "aceno", "aekmrt", "aelpp", "eilrsv", "emmrsu"], "حالة 4")
تأكد_يساوي(ف("quick cloud quick pencil level moon moon lazy jumps"), ["cdlou", "ceilnp", "cikqu", "cikqu", "eellv", "mnoo", "mnoo"], "حالة 5")
