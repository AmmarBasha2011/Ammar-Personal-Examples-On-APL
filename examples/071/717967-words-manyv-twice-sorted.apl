# مثال 717967 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter manyv, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717967-words-manyv-twice-sorted.apl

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
تأكد_يساوي(ف("the lazy tent"), [], "حالة 2")
تأكد_يساوي(ف("orange tent garden radar"), ["gardengarden", "orangeorange", "radarradar"], "حالة 3")
تأكد_يساوي(ف("lazy apple over silver jumps"), ["appleapple", "overover", "silversilver"], "حالة 4")
تأكد_يساوي(ف("noon code rocket river kayak market"), ["codecode", "kayakkayak", "marketmarket", "noonnoon", "riverriver", "rocketrocket"], "حالة 5")
