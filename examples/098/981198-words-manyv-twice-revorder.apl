# مثال 981198 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق تكرار الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter manyv, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981198-words-manyv-twice-revorder.apl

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
تأكد_يساوي(ف("tent data stone"), ["stonestone", "datadata"], "حالة 2")
تأكد_يساوي(ف("purple list star planet rocket apple"), ["appleapple", "rocketrocket", "planetplanet", "purplepurple"], "حالة 3")
تأكد_يساوي(ف("forest tent kayak light level"), ["levellevel", "kayakkayak", "forestforest"], "حالة 4")
تأكد_يساوي(ف("moon dog rocket purple silver orange winter brown"), ["winterwinter", "orangeorange", "silversilver", "purplepurple", "rocketrocket", "moonmoon"], "حالة 5")
