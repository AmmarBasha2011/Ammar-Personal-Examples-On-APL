# مثال 453460 — جملة: ناخد الكلمات طولها زوجي، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter evlen, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453460-words-evlen-rev-sorted.apl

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
تأكد_يساوي(ف("silver"), ["revlis"], "حالة 2")
تأكد_يساوي(ف("code jumps river river the garden"), ["edoc", "nedrag"], "حالة 3")
تأكد_يساوي(ف("silver garden window kayak silver night"), ["nedrag", "revlis", "revlis", "wodniw"], "حالة 4")
تأكد_يساوي(ف("river tent noon list light list market the"), ["noon", "tekram", "tnet", "tsil", "tsil"], "حالة 5")
