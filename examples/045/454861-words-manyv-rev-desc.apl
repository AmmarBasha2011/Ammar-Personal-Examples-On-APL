# مثال 454861 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter manyv, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454861-words-manyv-rev-desc.apl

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
تأكد_يساوي(ف("banana loop"), ["pool", "ananab"], "حالة 2")
تأكد_يساوي(ف("purple winter river lazy brown"), ["revir", "retniw", "elprup"], "حالة 3")
تأكد_يساوي(ف("lazy planet garden over level purple data apple"), ["tenalp", "revo", "nedrag", "level", "elprup", "elppa", "atad"], "حالة 4")
تأكد_يساوي(ف("noon planet eye brown lazy tent apple the"), ["tenalp", "noon", "eye", "elppa"], "حالة 5")
