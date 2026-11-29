# مثال 716502 — جملة: ناخد الكلمات طولها زوجي، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter evlen, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716502-words-evlen-rev-sorted.apl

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
تأكد_يساوي(ف("the"), [], "حالة 2")
تأكد_يساوي(ف("ocean garden star summer light"), ["nedrag", "rats", "remmus"], "حالة 3")
تأكد_يساوي(ف("banana winter yellow window rocket lazy tent quick"), ["ananab", "retniw", "tekcor", "tnet", "wodniw", "wolley", "yzal"], "حالة 4")
تأكد_يساوي(ف("window rocket quick code list banana river ocean rocket"), ["ananab", "edoc", "tekcor", "tekcor", "tsil", "wodniw"], "حالة 5")
