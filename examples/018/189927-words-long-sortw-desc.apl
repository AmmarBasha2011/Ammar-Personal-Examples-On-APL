# مثال 189927 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter long, map sortw, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189927-words-long-sortw-desc.apl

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
    لو طول(w) > 4:
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("window quick"), ["dinoww", "cikqu"], "حالة 2")
تأكد_يساوي(ف("market jumps over item"), ["jmpsu", "aekmrt"], "حالة 3")
تأكد_يساوي(ف("brown brown noon brown item star winter"), ["einrtw", "bnorw", "bnorw", "bnorw"], "حالة 4")
تأكد_يساوي(ف("lazy cloud planet bridge over moon level moon"), ["eellv", "cdlou", "bdegir", "aelnpt"], "حالة 5")
