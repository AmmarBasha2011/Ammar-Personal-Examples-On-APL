# مثال 717988 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter manyv, map tail, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717988-words-manyv-tail-desc.apl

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
      r.أضف(w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("orange brown"), ["range"], "حالة 2")
تأكد_يساوي(ف("over market jumps apple noon"), ["ver", "pple", "oon", "arket"], "حالة 3")
تأكد_يساوي(ف("purple fox banana summer radar summer radar market"), ["urple", "ummer", "ummer", "arket", "anana", "adar", "adar"], "حالة 4")
تأكد_يساوي(ف("window moon fox rocket cloud purple the"), ["urple", "oon", "ocket", "loud", "indow"], "حالة 5")
