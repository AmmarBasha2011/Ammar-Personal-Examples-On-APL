# مثال 716579 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter evlen, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716579-words-evlen-tail-sorted.apl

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
      r.أضف(w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("yellow lazy"), ["azy", "ellow"], "حالة 2")
تأكد_يساوي(ف("forest yellow level code data the"), ["ata", "ellow", "ode", "orest"], "حالة 3")
تأكد_يساوي(ف("jumps planet yellow tree jumps"), ["ellow", "lanet", "ree"], "حالة 4")
تأكد_يساوي(ف("lazy level fox tree ocean over data"), ["ata", "azy", "ree", "ver"], "حالة 5")
