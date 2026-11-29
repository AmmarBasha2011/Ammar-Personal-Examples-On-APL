# مثال 191974 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter manyv, map sortw, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191974-words-manyv-sortw-desc.apl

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
تأكد_يساوي(ف("fox banana star"), ["aaabnn"], "حالة 2")
تأكد_يساوي(ف("tent orange light kayak"), ["aegnor", "aakky"], "حالة 3")
تأكد_يساوي(ف("tent window light market pencil radar quick dog"), ["dinoww", "cikqu", "ceilnp", "aekmrt", "aadrr"], "حالة 4")
تأكد_يساوي(ف("star lazy pencil quick radar item"), ["eimt", "cikqu", "ceilnp", "aadrr"], "حالة 5")
