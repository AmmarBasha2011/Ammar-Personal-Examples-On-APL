# مثال 191954 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter manyv, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191954-words-manyv-tail-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tent cloud banana"), ["anana", "loud"], "حالة 2")
تأكد_يساوي(ف("brown tree moon item river"), ["iver", "oon", "ree", "tem"], "حالة 3")
تأكد_يساوي(ف("orange window night tent eye"), ["indow", "range", "ye"], "حالة 4")
تأكد_يساوي(ف("lazy the bridge noon tree level yellow star"), ["ellow", "evel", "oon", "ree", "ridge"], "حالة 5")
