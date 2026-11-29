# مثال 191846 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter manyv, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191846-words-manyv-upper-sorted.apl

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
      r.أضف(w.علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("level"), ["LEVEL"], "حالة 2")
تأكد_يساوي(ف("orange apple noon item market"), ["APPLE", "ITEM", "MARKET", "NOON", "ORANGE"], "حالة 3")
تأكد_يساوي(ف("data pencil quick star level quick"), ["DATA", "LEVEL", "PENCIL", "QUICK", "QUICK"], "حالة 4")
تأكد_يساوي(ف("market forest the list apple lazy planet pencil"), ["APPLE", "FOREST", "MARKET", "PENCIL", "PLANET"], "حالة 5")
