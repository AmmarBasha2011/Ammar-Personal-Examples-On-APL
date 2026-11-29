# مثال 981263 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter manyv, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981263-words-manyv-same-sorted.apl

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
      r.أضف(w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tent market"), ["market"], "حالة 2")
تأكد_يساوي(ف("cloud the quick window"), ["cloud", "quick", "window"], "حالة 3")
تأكد_يساوي(ف("winter window garden tree list night apple"), ["apple", "garden", "tree", "window", "winter"], "حالة 4")
تأكد_يساوي(ف("window tent radar rocket loop ocean banana"), ["banana", "loop", "ocean", "radar", "rocket", "window"], "حالة 5")
