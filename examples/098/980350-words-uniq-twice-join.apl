# مثال 980350 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter uniq, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980350-words-uniq-twice-join.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w + w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("bridge loop market"), "bridgebridge marketmarket", "حالة 2")
تأكد_يساوي(ف("noon radar moon planet banana"), "planetplanet", "حالة 3")
تأكد_يساوي(ف("forest stone pencil summer list"), "forestforest stonestone pencilpencil listlist", "حالة 4")
تأكد_يساوي(ف("moon rocket radar night tree orange banana star"), "rocketrocket nightnight orangeorange starstar", "حالة 5")
