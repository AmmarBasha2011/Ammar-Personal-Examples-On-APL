# مثال 191961 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter manyv, map tail, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191961-words-manyv-tail-desc.apl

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
تأكد_يساوي(ف("market level"), ["evel", "arket"], "حالة 2")
تأكد_يساوي(ف("fox river cloud kayak"), ["loud", "iver", "ayak"], "حالة 3")
تأكد_يساوي(ف("kayak tree level cloud orange planet tent lazy"), ["ree", "range", "loud", "lanet", "evel", "ayak"], "حالة 4")
تأكد_يساوي(ف("code tent tree dog data stone winter kayak"), ["tone", "ree", "ode", "inter", "ayak", "ata"], "حالة 5")
