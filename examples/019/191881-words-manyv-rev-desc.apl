# مثال 191881 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter manyv, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191881-words-manyv-rev-desc.apl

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
      r.أضف(w[::-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tree tent moon"), ["noom", "eert"], "حالة 2")
تأكد_يساوي(ف("star tent ocean data"), ["naeco", "atad"], "حالة 3")
تأكد_يساوي(ف("quick yellow planet light cloud apple light"), ["wolley", "tenalp", "kciuq", "elppa", "duolc"], "حالة 4")
تأكد_يساوي(ف("planet tent forest noon rocket list the eye eye"), ["tserof", "tenalp", "tekcor", "noon", "eye", "eye"], "حالة 5")
