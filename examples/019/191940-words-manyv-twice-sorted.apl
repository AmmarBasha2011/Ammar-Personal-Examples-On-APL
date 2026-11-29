# مثال 191940 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter manyv, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191940-words-manyv-twice-sorted.apl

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
تأكد_يساوي(ف("yellow"), ["yellowyellow"], "حالة 2")
تأكد_يساوي(ف("tree window pencil pencil data"), ["datadata", "pencilpencil", "pencilpencil", "treetree", "windowwindow"], "حالة 3")
تأكد_يساوي(ف("purple eye window over radar noon ocean"), ["eyeeye", "noonnoon", "oceanocean", "overover", "purplepurple", "radarradar", "windowwindow"], "حالة 4")
تأكد_يساوي(ف("cloud item garden list lazy ocean tent the noon"), ["cloudcloud", "gardengarden", "itemitem", "noonnoon", "oceanocean"], "حالة 5")
