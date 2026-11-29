# مثال 717637 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter hasoo, map sortw, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717637-words-hasoo-sortw-desc.apl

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
    لو any([w[i] == w[i + 1] لكل i في range(طول(w) - 1)]):
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item"), [], "حالة 2")
تأكد_يساوي(ف("star night banana pencil yellow"), ["ellowy"], "حالة 3")
تأكد_يساوي(ف("cloud code eye market dog planet"), [], "حالة 4")
تأكد_يساوي(ف("orange stone ocean dog pencil tent tent apple data"), ["aelpp"], "حالة 5")
