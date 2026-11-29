# مثال 716509 — جملة: ناخد الكلمات طولها زوجي، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter evlen, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716509-words-evlen-rev-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("river jumps"), [], "حالة 2")
تأكد_يساوي(ف("planet rocket list night item"), ["tsil", "tenalp", "tekcor", "meti"], "حالة 3")
تأكد_يساوي(ف("forest dog cloud over rocket list loop winter"), ["tsil", "tserof", "tekcor", "revo", "retniw", "pool"], "حالة 4")
تأكد_يساوي(ف("noon star level jumps rocket over orange lazy"), ["yzal", "tekcor", "revo", "rats", "noon", "egnaro"], "حالة 5")
