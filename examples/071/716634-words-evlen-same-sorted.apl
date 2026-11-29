# مثال 716634 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter evlen, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716634-words-evlen-same-sorted.apl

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
      r.أضف(w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("yellow stone purple"), ["purple", "yellow"], "حالة 2")
تأكد_يساوي(ف("item rocket moon quick light quick"), ["item", "moon", "rocket"], "حالة 3")
تأكد_يساوي(ف("list banana code moon silver tree star pencil"), ["banana", "code", "list", "moon", "pencil", "silver", "star", "tree"], "حالة 4")
تأكد_يساوي(ف("noon pencil cloud data radar pencil garden radar"), ["data", "garden", "noon", "pencil", "pencil"], "حالة 5")
