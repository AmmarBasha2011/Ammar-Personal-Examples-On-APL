# مثال 190381 — جملة: ناخد الكلمات المتماثلة، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter pal, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190381-words-pal-rev-desc.apl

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
    لو w == w[::-1]:
      r.أضف(w[::-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("market"), [], "حالة 2")
تأكد_يساوي(ف("bridge winter fox dog"), [], "حالة 3")
تأكد_يساوي(ف("kayak night rocket pencil noon pencil stone"), ["noon", "kayak"], "حالة 4")
تأكد_يساوي(ف("jumps rocket dog stone banana rocket night noon window"), ["noon"], "حالة 5")
