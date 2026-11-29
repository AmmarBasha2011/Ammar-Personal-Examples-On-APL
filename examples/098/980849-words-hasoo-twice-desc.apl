# مثال 980849 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter hasoo, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980849-words-hasoo-twice-desc.apl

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
      r.أضف(w + w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("banana tree rocket"), ["treetree"], "حالة 2")
تأكد_يساوي(ف("brown orange tree window loop"), ["treetree", "looploop"], "حالة 3")
تأكد_يساوي(ف("tent light light eye quick"), [], "حالة 4")
تأكد_يساوي(ف("star pencil fox tent tent yellow river"), ["yellowyellow"], "حالة 5")
