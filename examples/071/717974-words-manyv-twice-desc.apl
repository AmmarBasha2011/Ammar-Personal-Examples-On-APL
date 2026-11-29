# مثال 717974 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter manyv, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717974-words-manyv-twice-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("jumps stone over"), ["stonestone", "overover"], "حالة 2")
تأكد_يساوي(ف("orange data rocket tree window night"), ["windowwindow", "treetree", "rocketrocket", "orangeorange", "datadata"], "حالة 3")
تأكد_يساوي(ف("fox orange purple fox bridge yellow"), ["yellowyellow", "purplepurple", "orangeorange", "bridgebridge"], "حالة 4")
تأكد_يساوي(ف("tree ocean loop jumps star apple bridge fox kayak"), ["treetree", "oceanocean", "looploop", "kayakkayak", "bridgebridge", "appleapple"], "حالة 5")
