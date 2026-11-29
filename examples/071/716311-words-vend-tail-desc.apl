# مثال 716311 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter vend, map tail, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716311-words-vend-tail-desc.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("the banana tree"), ["ree", "he", "anana"], "حالة 2")
تأكد_يساوي(ف("banana banana quick noon eye light"), ["ye", "anana", "anana"], "حالة 3")
تأكد_يساوي(ف("jumps tree list fox purple"), ["urple", "ree"], "حالة 4")
تأكد_يساوي(ف("lazy data bridge the purple fox fox level"), ["urple", "ridge", "he", "ata"], "حالة 5")
