# مثال 979740 — جملة: ناخد الكلمات طولها زوجي، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter evlen, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979740-words-evlen-rev-sorted.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w[::-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("rocket tree loop"), ["eert", "pool", "tekcor"], "حالة 2")
تأكد_يساوي(ف("quick yellow rocket code eye"), ["edoc", "tekcor", "wolley"], "حالة 3")
تأكد_يساوي(ف("lazy pencil market jumps bridge purple purple"), ["egdirb", "elprup", "elprup", "licnep", "tekram", "yzal"], "حالة 4")
تأكد_يساوي(ف("stone eye orange stone code light pencil market"), ["edoc", "egnaro", "licnep", "tekram"], "حالة 5")
