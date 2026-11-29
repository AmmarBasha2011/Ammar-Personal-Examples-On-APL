# مثال 716939 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter hasa, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716939-words-hasa-twice-desc.apl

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
    لو "a" في w:
      r.أضف(w + w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("forest night"), [], "حالة 2")
تأكد_يساوي(ف("river cloud fox silver quick window"), [], "حالة 3")
تأكد_يساوي(ف("purple apple pencil kayak radar data brown jumps"), ["radarradar", "kayakkayak", "datadata", "appleapple"], "حالة 4")
تأكد_يساوي(ف("forest tree level window the noon radar river fox"), ["radarradar"], "حالة 5")
