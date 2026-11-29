# مثال 190712 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter early, map first, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190712-words-early-first-desc.apl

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
    لو w[0] < "m":
      r.أضف(w[0])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("dog pencil noon"), ["d"], "حالة 2")
تأكد_يساوي(ف("pencil market eye item rocket market"), ["i", "e"], "حالة 3")
تأكد_يساوي(ف("planet item silver over apple list dog"), ["l", "i", "d", "a"], "حالة 4")
تأكد_يساوي(ف("lazy silver yellow lazy loop jumps level"), ["l", "l", "l", "l", "j"], "حالة 5")
