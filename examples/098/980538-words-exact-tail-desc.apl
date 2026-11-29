# مثال 980538 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter exact, map tail, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980538-words-exact-tail-desc.apl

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
    لو طول(w) == 5:
      r.أضف(w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("quick"), ["uick"], "حالة 2")
تأكد_يساوي(ف("radar night fox quick river night"), ["uick", "iver", "ight", "ight", "adar"], "حالة 3")
تأكد_يساوي(ف("winter kayak over eye dog light cloud"), ["loud", "ight", "ayak"], "حالة 4")
تأكد_يساوي(ف("silver bridge ocean star jumps lazy pencil light silver"), ["umps", "ight", "cean"], "حالة 5")
