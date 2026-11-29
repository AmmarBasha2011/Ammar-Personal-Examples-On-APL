# مثال 979240 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter short, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979240-words-short-rev-desc.apl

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
    لو طول(w) < 5:
      r.أضف(w[::-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("cloud moon"), ["noom"], "حالة 2")
تأكد_يساوي(ف("star purple level level forest level"), ["rats"], "حالة 3")
تأكد_يساوي(ف("item noon river winter ocean"), ["noon", "meti"], "حالة 4")
تأكد_يساوي(ف("night data list light night tent cloud"), ["tsil", "tnet", "atad"], "حالة 5")
