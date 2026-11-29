# مثال 452943 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter short, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452943-words-short-rev-desc.apl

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
تأكد_يساوي(ف("silver over fox"), ["xof", "revo"], "حالة 2")
تأكد_يساوي(ف("garden light rocket eye noon"), ["noon", "eye"], "حالة 3")
تأكد_يساوي(ف("tent market light silver yellow star"), ["tnet", "rats"], "حالة 4")
تأكد_يساوي(ف("garden brown purple window window ocean dog orange"), ["god"], "حالة 5")
