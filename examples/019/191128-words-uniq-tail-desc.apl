# مثال 191128 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter uniq, map tail, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191128-words-uniq-tail-desc.apl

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
      r.أضف(w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("list rocket market"), ["ocket", "ist", "arket"], "حالة 2")
تأكد_يساوي(ف("summer fox light purple"), ["ox", "ight"], "حالة 3")
تأكد_يساوي(ف("jumps moon the cloud fox"), ["umps", "ox", "loud", "he"], "حالة 4")
تأكد_يساوي(ف("banana loop light kayak tree the silver loop radar"), ["ilver", "ight", "he"], "حالة 5")
