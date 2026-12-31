Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710012;
	b=SUWb4J8x37R0UO2FE8nXd1Vt/b4E3v83q/HxPg7pSQi4/diPqLdR0HjLjCaiCapNrR4g
	 JY8s62ncqsEsL1eJbVF3STWapH/Jmj35sAPVS2JOJ6Zon4/4/Z1+69gthJ/QSUsPJaIHU
	 l7leZPJYDsbctYOHI7zWJr7913GxzPTJFYMwdiLgfTDxseb0WqqypyENoDB3E+VIGp5Vm
	 Gd+PmCCAMPOyjdBHp0/ueTy6Jr4qbccuvngLebdOqDbgSeiiTKF7rlvQ75OJWOLH0Av60
	 6K+RuBmIk9Zg/GTkQzxE1K4Khz0DMXBQaC2FotnUi3pM/2I0X9I1/4WckHOZC7dm+/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vKl+VD4iMvwunD0dNt6NQ4litz+wk1R4k0pl9FAdR6s=;
	b=g+B/QlzfwighMUChQtO5KU/pY1pJDCP0n/79CwZuoymM9LueyHxasUCstLkZIkN+VJWS
	 VCvG2kInHyUR6ZtKnd3KDsvvlX4cN2Eqe+VGWYxC4ktpULa1VnzcAkNuBOvWHZ0aoTWP3
	 qu+xw2ixJ5IGSZWP6iaay1FAf9mcLa4T8hdk+YNw1Bu2IRWyJyEjRk+eHb8zhHT4R2Zz+
	 ZBr31Vj99NDbvgkR/97KMMphIe7oZhNtz+NE6x4e1Bbr9iK7eyqzu7Y33F7xYsSoUqC7i
	 XYeOudROyr7AERPrPmsHS5B48mE9mJaoC6jmGBdXIleNdBY/KTrTQRBUUgihIHluU2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZyqdO7KQ;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5034A606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 09:40:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5034A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZyqdO7KQ
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f151f8c807so4807958f8f.3
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 01:40:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798710011; x=1799314811; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vKl+VD4iMvwunD0dNt6NQ4litz+wk1R4k0pl9FAdR6s=;
        b=ZyqdO7KQFcHn0xr2i+7VNYFCDkzI0ow64raeza9fwKwz938n0I4wD8ybRp1zkxtqKH
         bpylXUpjzJmYhhorZejA9HAzuLyNY7rJ7L8vSvSvdj5mc4efWkr+CDLujVibS55ic7Bz
         0sMMYSbdnHPeJLc4a+Kjws+8qJR8nWkhvSp+cSsD5H72LDKpG0ai9WBHWkONcCrdHIfP
         mMNxEHglAg37ufiPDCsS368WsY4oM5SyPaMBiICgpI/MO2Xp7ZQo5gMnJXACph1XuJWH
         JdvIsAsGEjEq8zJDOb9mxScz2UAMO6GQswJisieIBzULkZ7Pgfrqap3tCxt7eCIhcL+a
         nSQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710011; x=1799314811;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vKl+VD4iMvwunD0dNt6NQ4litz+wk1R4k0pl9FAdR6s=;
        b=gM62B5EHKhyj6RoiImY5RAzQfhDeERQVovibBW+6OWcseQDsrhhq/WM7CzuKMHNFhC
         M3keowgJ3mWJKJTl/g1HCbnHVD2KHZMWc35LvecQ26LF6WVHpMGe0nPbvuDRsTC3Xlok
         +chBh4kAaLyN/98etwLeMp2NZpOR019mPE+VlwgiOCAdieDdXhjFx1qeuzaelhhDRQav
         4XUBIWgIfm7C0B75G1hPPQNrnXMGJUyuA4SZv8cUxfV4tuCtbpMuTCEbfNdsXMGmtIFw
         yq7KNJ1c4ofyouxVSHYyhqzQ+eA4u9GUwwldwrL5c/KQtZ7DjHB3zwT28ZingSG+4Za8
         Mbdg==
X-Forwarded-Encrypted: i=1; AL+hErELxedCuYKrSInwtCbLlse7tHn8Ba0ps9mWEAm7kXvq4rymUr0/AGViKnMOgYOjDx01G/NdeVg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkood7XLJH6+1Nfgv27uXHDlr0t7L696MIKXoVh8FJyc2TjjdP
	pdMSa9abqHo4m9Huy1QUp+++vbD36tV73zz+JBH3D26o0zIR2KbRiOO+
X-Gm-Gg: AZFdTZdeK5bk1eCvLcBSLdSmjOwoN8FLQFgxQHM8YwMGAfYry+vlgWDDgUaRTzYS5Q4
	9kNYa9OTaMRuQJhrtZXDNNz9hkP4w516aNR7q88niNo4iVyIcXCtasagdDhq1mxED7YWw64q5es
	ps13l7pi76272PvtW5LKTnBxkwqIyV1lSKdO56edCj79F9XZjhY8d8uku++KQNxCCQAm82OwSwG
	Yx7I/UonM8O6FxF/sRk2ZNspX9OuukC6BFkxWyKjhaf/b6mZHV5xIMJA5pTIjRmzjFW+eEUmjvZ
	PE/FagaMWFdSa7EN47kjXN5mXUcDL8jB4sEAtYWrS2wQBHXsO+1acJB613BKLA8OKJrqYhYAgw8
	TYfNdd+AQzL4QPRhSLH9Sl3PWAr3XVyodtDm1BnNmPAnx0ig2Os4P0ymaX/OTekcOhpihso6Mht
	N/vEEDAKpRixuoWFHLABC6XRNSvJmShdoTNyZVP0/t87gpE/AoaMgz/OXpHgJpMkfNjVB07emFb
	pyC3GehrYcMyfmU3x140Mexve8yIQZNTM7kFgBXcENG0knKi09+OTwgOK0YbPfv/eOEec/0cc6H
	+5n1jnAwbPR6e0xkH56zlX8dc7VjRvg1P7ZjznDTZTHSwPzM
X-Received: by 2002:a05:600c:8b41:b0:4bf:379e:e89b with SMTP id 5b1f17b1804b1-4bf379eeb06mr190210915e9.12.1798710010640;
        Thu, 31 Dec 2026 01:40:10 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm925692685e9.5.2026.12.31.01.40.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:40:10 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org
Subject: [PATCH net v2 2/2] net/sched: cls_route: look up fromif filters in the right bucket
Date: Thu, 31 Dec 2026 12:35:07 +0300
Message-ID: <20261231093729.297940-3-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231093729.297940-1-omermetekaya0@gmail.com>
References: <20261231093729.297940-1-omermetekaya0@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from_hash() puts a "fromif" filter into bucket 16 + (ifindex & 0xF), but
route4_hash_iif() searches bucket 16 + ((iif >> 16) & 0xF). A filter can
only name an ifindex up to 0x7FFF, so the lookup always uses bucket 16.
The filter is accepted and dumped, but it never matches unless the ifindex
is a multiple of 16.

Use the same bits for the lookup.

Reported by Sashiko in the review of the previous patch. Reproduced in
QEMU with "route fromif" on a veth with ifindex 5 and 50 forwarded packets:
none matches without this patch, all 50 match with it.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
New in v2.

 net/sched/cls_route.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/sched/cls_route.c b/net/sched/cls_route.c
index 6f8b4a98bb..caa3f459aa 100644
--- a/net/sched/cls_route.c
+++ b/net/sched/cls_route.c
@@ -106,7 +106,7 @@ static inline int route4_hash_from(u32 id)
 
 static inline int route4_hash_iif(int iif)
 {
-	return 16 + ((iif >> 16) & 0xF);
+	return 16 + (iif & 0xF);
 }
 
 static inline int route4_hash_wild(void)
-- 
2.43.0
