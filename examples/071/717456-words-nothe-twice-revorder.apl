# مثال 717456 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717456-words-nothe-twice-revorder.apl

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
    لو w != "the":
      r.أضف(w + w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("forest"), ["forestforest"], "حالة 2")
تأكد_يساوي(ف("stone apple winter star light tree"), ["treetree", "lightlight", "starstar", "winterwinter", "appleapple", "stonestone"], "حالة 3")
تأكد_يساوي(ف("orange eye moon forest yellow"), ["yellowyellow", "forestforest", "moonmoon", "eyeeye", "orangeorange"], "حالة 4")
تأكد_يساوي(ف("over bridge tent over jumps orange silver ocean night"), ["nightnight", "oceanocean", "silversilver", "orangeorange", "jumpsjumps", "overover", "tenttent", "bridgebridge", "overover"], "حالة 5")
