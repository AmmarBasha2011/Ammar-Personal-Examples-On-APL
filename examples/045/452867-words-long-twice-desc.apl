# مثال 452867 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter long, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452867-words-long-twice-desc.apl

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
      r.أضف(w + w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("fox"), [], "حالة 2")
تأكد_يساوي(ف("stone item brown apple over bridge"), ["stonestone", "brownbrown", "bridgebridge", "appleapple"], "حالة 3")
تأكد_يساوي(ف("star eye level tree kayak bridge tree"), ["levellevel", "kayakkayak", "bridgebridge"], "حالة 4")
تأكد_يساوي(ف("yellow orange jumps silver over silver fox"), ["yellowyellow", "silversilver", "silversilver", "orangeorange", "jumpsjumps"], "حالة 5")
