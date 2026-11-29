# مثال 454417 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454417-words-nothe-twice-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("purple level"), ["levellevel", "purplepurple"], "حالة 2")
تأكد_يساوي(ف("bridge dog purple loop fox"), ["bridgebridge", "dogdog", "foxfox", "looploop", "purplepurple"], "حالة 3")
تأكد_يساوي(ف("jumps quick window light tent silver winter bridge"), ["bridgebridge", "jumpsjumps", "lightlight", "quickquick", "silversilver", "tenttent", "windowwindow", "winterwinter"], "حالة 4")
تأكد_يساوي(ف("over ocean brown summer brown tent market"), ["brownbrown", "brownbrown", "marketmarket", "oceanocean", "overover", "summersummer", "tenttent"], "حالة 5")
