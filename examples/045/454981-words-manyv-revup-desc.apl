# مثال 454981 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter manyv, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454981-words-manyv-revup-desc.apl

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
      r.أضف(w[::-1].علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("stone"), ["ENOTS"], "حالة 2")
تأكد_يساوي(ف("level rocket loop brown silver purple"), ["TEKCOR", "REVLIS", "POOL", "LEVEL", "ELPRUP"], "حالة 3")
تأكد_يساوي(ف("silver item rocket tent river"), ["TEKCOR", "REVLIS", "REVIR", "METI"], "حالة 4")
تأكد_يساوي(ف("kayak over summer window rocket light eye brown"), ["WODNIW", "TEKCOR", "REVO", "REMMUS", "KAYAK", "EYE"], "حالة 5")
