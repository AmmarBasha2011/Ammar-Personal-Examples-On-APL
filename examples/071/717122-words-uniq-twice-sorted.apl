# مثال 717122 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter uniq, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717122-words-uniq-twice-sorted.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w + w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("summer"), [], "حالة 2")
تأكد_يساوي(ف("silver quick item radar bridge data"), ["bridgebridge", "itemitem", "quickquick", "silversilver"], "حالة 3")
تأكد_يساوي(ف("ocean brown purple window window eye window forest"), ["brownbrown", "forestforest", "oceanocean"], "حالة 4")
تأكد_يساوي(ف("jumps kayak item stone planet window winter"), ["itemitem", "jumpsjumps", "planetplanet", "stonestone", "winterwinter"], "حالة 5")
