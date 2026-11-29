# مثال 454919 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter manyv, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454919-words-manyv-twice-sorted.apl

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
    لو طول([c لكل c في w لو c في "aeiou"]) > 1:
      r.أضف(w + w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item"), ["itemitem"], "حالة 2")
تأكد_يساوي(ف("list over code cloud level"), ["cloudcloud", "codecode", "levellevel", "overover"], "حالة 3")
تأكد_يساوي(ف("item loop quick loop night"), ["itemitem", "looploop", "looploop", "quickquick"], "حالة 4")
تأكد_يساوي(ف("banana star light kayak window apple"), ["appleapple", "bananabanana", "kayakkayak", "windowwindow"], "حالة 5")
