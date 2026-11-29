# مثال 717970 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق تكرار الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter manyv, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717970-words-manyv-twice-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("kayak"), ["kayakkayak"], "حالة 2")
تأكد_يساوي(ف("moon garden lazy noon bridge"), ["bridgebridge", "noonnoon", "gardengarden", "moonmoon"], "حالة 3")
تأكد_يساوي(ف("tent purple noon over jumps quick eye"), ["eyeeye", "quickquick", "overover", "noonnoon", "purplepurple"], "حالة 4")
تأكد_يساوي(ف("loop winter planet level list radar level"), ["levellevel", "radarradar", "levellevel", "planetplanet", "winterwinter", "looploop"], "حالة 5")
