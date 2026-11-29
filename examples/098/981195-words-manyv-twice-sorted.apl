# مثال 981195 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter manyv, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981195-words-manyv-twice-sorted.apl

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
      r.أضف(w + w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("noon noon"), ["noonnoon", "noonnoon"], "حالة 2")
تأكد_يساوي(ف("yellow night moon star market"), ["marketmarket", "moonmoon", "yellowyellow"], "حالة 3")
تأكد_يساوي(ف("purple list data over item ocean yellow"), ["datadata", "itemitem", "oceanocean", "overover", "purplepurple", "yellowyellow"], "حالة 4")
تأكد_يساوي(ف("garden moon quick purple banana rocket window"), ["bananabanana", "gardengarden", "moonmoon", "purplepurple", "quickquick", "rocketrocket", "windowwindow"], "حالة 5")
