Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797175421;
	b=Da0oreKx7jABcf1gpQJk5r5Lt/Lakj9/mqcFPfXmp7oVF0s6GanrkRpm/TpqqTmu9/fy
	 dqjPdy2+EW8W3k381ThMlBnfsmjc7BVEYHVz6l6P1PpG8vg1RA+al2af1JzSJGFa3jwId
	 ju4Twrg4OswOkZyQfclifknw9NEYzyPJZH6Y9p2nBqnJDK8pm3S3X6hxOhC4gvfRViTbF
	 /vs+MTaCAol/jnukjIxf+Cg5f16IgVlPvzIniZHKpIEPO01LLLMSepjVxKZFkmXL4EkDw
	 jOoRgfoYCInGO7d7lYejChp1h3hm3v5hWH4z48ur9K3C64uKiapkb5hGyyCipwGuuiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=fJ4dB/vH9gBka+dcnGONgLqnGk1oYJ3JFL/G2PtmYCc=;
	b=z6B/qO6jDIjKrE73iDjLX72L7LctIkebosUrWjtUxLQ6fWffcLpOlWdIJ8ldsbuvhF8n
	 ulxBCTosda10ec8HD5P2f2yz/FuORcGI96J8CPInz9gc2EaVW/+smphiyhHhqtTDqH/0H
	 OvQmo3K1JBqq7VYFT5nQ0MJSlpeWSkfsQRMtqpb8rJgIE389mM2eaZRh0BDWE1LvjU8II
	 wtsZvDhJa7LOH63dVMUhJAUD4avMACt3xNLQSPWpxKkY0+NdXnxvxWxqzr4wFEYT+JvAB
	 +qc/bhGIYBeAriYErBuFWi/5qsS1kDE79TlRC6WzVM3Ee3Ju6DNoWYq9kZDORYV6Y/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bdXVOrFj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50ECA606A327
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 15:23:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50ECA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bdXVOrFj
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so19365315e9.0
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 07:23:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797175420; cv=none;
        d=google.com; s=arc-20260327;
        b=oUafP4YNeXVBd35DCOEjhkWBVSb+oLJ7tdCF6VPecuxX78wxHZZFC2nYTCQ2/nuTU0
         N09oJVaFMZi5XFfzXOd1NqY6PQ0fUTJ5cmT7GsTDFsmKRvgV8jsZOPIH3w6izMGJ39cY
         AYuo18M11qmFHS390ntL5H+OtW3W9nMA6P9Nz6/RXBJ61RAfjpTUriYhNhSn4losaimM
         9c20yugfh47Fry9dyuetIRnlDBAeUFhJUVjotyqeWNeGINi0P8b6jr/xCt1ck6oEv/XF
         IJ+A51BmCeI7WVtVkoKh3am/zX4Y+dXtw/6bcRAx1Wn0mhHSHVycte5tjfnA8e58Fb4S
         tLUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=fJ4dB/vH9gBka+dcnGONgLqnGk1oYJ3JFL/G2PtmYCc=;
        fh=+1Z/WNYv6ZTeFN0WQdylppopLCD/DPFzOUoH8vyFKC8=;
        b=UHbjqqp/54z8GJ3ocMoobeDh42oxSFEERXZPF8OLeSf8j0J0UqmugY9cTnLj8djCde
         qn0P9/NGaBNC2EqpgaeakLB9Dfiz6l6fBIRHtTWm4PioNKxp2Tok+Q1Zzh1inN5pTOiv
         bHEVRgUe7JUk2XGmeJEJdq/6ONPrgoD8t2ZioPD9YfJSalSUmwxfJ+RS5sKwozazUKMB
         JgwI1lVKqDlbA8M7d2fYl0tLqI4WkLMzE+B7dTRz0WEfqIwTSBZXr0lEUvL33Q9+VbBY
         qrv0j5g9Q0rC2oD8bNfnHxW/dvY26di8Zv9tpVqBzHYb5RpNRQhvtsCI0SsTs5G0dMsT
         jWCw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797175420; x=1797780220; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fJ4dB/vH9gBka+dcnGONgLqnGk1oYJ3JFL/G2PtmYCc=;
        b=bdXVOrFjyVYn+qJ0SWS15DgJGr3W+ZKGKVFFY+XwhiwdX85wbuGOSSAQ0DYIhH6ILg
         fh5Beq4cazMbn56eMdBFTNYryueR5bM9GSJyWwMaC0oKvpApbxa+C1xsCM6cBh32G3vZ
         7ZRrpAqSZ7e3H5IoN3YPYcFLOowyKz17GcPW6Keg06OZVTLPH+vX0/afpImGAKTb6ORQ
         9vaLnVFilaNa/4ygfJkInizi8BJs4m+Ged53bcCGj02YtGT3/b0K1AseqYYwiPxYvrsP
         puuxe1lQVWuELFbe4CgaQoug6OtkxrYsBMTT3/f25z3oRyIv6LjnX3Tdm1GeXcXQvx7y
         pyoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797175420; x=1797780220;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fJ4dB/vH9gBka+dcnGONgLqnGk1oYJ3JFL/G2PtmYCc=;
        b=A7dwimhUYNNwZrfRgo9k4zydqEK5NMeSAhRIDUp/oD135Gtnyzzq+wXjYtsYnFuSVk
         rmKRJ7ID2uWBzYBc2GFyJRQyMzwTWS8wvgSPYKc9T98/WdywneHsoaJ+2o1XSaGYwf6V
         0h2YYEWwTVovid6PfD+ZCSLoYb+aE+cjVurxdmtkiXlF+lRzElGMRI3lxAdh8nmVZrOv
         ooE2QOTHBYRzpYbceRdH7bq99bbTvu21L+AMUb/mR0opr1KC13+hPyH3xmR3zxDrb1MX
         nFDjR4pFidVZtW1Fx+MN8ip1TP5n5EoKdd0ty4nc3DLyScqR4Y82i6vORcF+p+ic2vkd
         Y+pw==
X-Gm-Message-State: APuU4Z8SAnWbVkMgkbM/UZb4jtSXqEMSaocpCeRvvhKCa3kX/NRPPde0
	qvGPwOj4ArYHmUJFVdTFckxYSYXLOT4YJGjTxNWhaQNK8649Xyyoeox02D4+siwq8eXoWmAzQBN
	Gn3DDv4CgoIhZwP56+U9mEGr1oWtL/rQ=
X-Gm-Gg: AZFdTZcIYkCjIVgQku6rsGCO1/Egk7tV3ZgqurPlDHArcUvat/EE57iy0ANuOgt62cs
	Jl4GU9VuN3jd1bJwn1V4hwyHMvns/0VqNBQwydi1gaSSTRpX/m5dCffhY1+CqJB67WxZJEK4hIc
	hCIjxcBuPD2TsOndzF59JYpnKSxjEPTUS7HsyDAZhXEjKFk+qOMukmuvb5ck/fu8tzw2DB1u11E
	IbvALr39LxHV+DZNqPodwXLCcXm7A2ctV/SvIfuqO9M9rSBWWsvshdg7xlOrXDSY7zWU8Pz3r0h
	gnjqyb507OcxzOz2ORxCuYGUY/YOOwWpkt9zKQeDmn/RlAJYmIOcnia5Cic1y/55qSm073wPI4w
	+u8WrsR8ggzaJS5pFqeHK0WwHdxILnGSB8CfSBb30fEuKttL9UJ+W3BKP9/kuK7Y9msZciiC6pS
	3yjMkNJLwF/IIquseUPFX6rLxBLnk4tr6QpxavX5gVJSZQhT5GgzhPAZWfdJYeQNlCxThlvmmjJ
	bw0yLeADoV5g/tbtgAKL9QeaS7GVfrJEhYuvFVtabB44OIh+8Fr
X-Received: by 2002:a05:600c:474a:b0:4bc:309e:7353 with SMTP id
 5b1f17b1804b1-4bc368754camr78259955e9.8.1797175419532; Sun, 13 Dec 2026
 07:23:39 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 09:23:38 -0600
From: azaalijani06@gmail.com
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 09:23:38 -0600
X-Gm-Features: Aa3M54roKg1xcqwjG0rB2h7eBnEbyS0wDaq9EetSppOZ0BZFFaWwaU3mu6zT1OY
Message-ID: <CAMr8NgqzxwjCOwhphuW9D=4mn38oeYB6jmdLL-x=DaVuseuvCQ@mail.gmail.com>
Subject: [PATCH net v2] net/sched: em_meta: reject out-of-range INT shift values
To: jhs@mojatatu.com, jiri@resnulli.us
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	stable@vger.kernel.org, syzbot+7721fa414292e0f5af61@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

The meta ematch stores the shift values from the userspace-supplied
header without any validation. When a packet is classified,
meta_int_apply_extras() shifts an unsigned long by that value, so a
shift of 64 or more is undefined behaviour and triggers a UBSAN
shift-out-of-bounds splat.

Reject such configurations in em_meta_change(): if either value is
of INT type and its shift is >= BITS_PER_LONG, fail with -EINVAL so
the invalid filter is never created. Reproduced with the syzbot C
reproducer: UBSAN splat before this change, clean run after.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Reported-by: syzbot+7721fa414292e0f5af61@syzkaller.appspotmail.com
Cc: stable@vger.kernel.org
Signed-off-by: yealux <azaalijani06@gmail.com>
---
v2:
- Resend with [PATCH net v2] tag so CI runs. No code change.

 net/sched/em_meta.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/sched/em_meta.c b/net/sched/em_meta.c
index 48bdd77df..608b78c9a 100644
--- a/net/sched/em_meta.c
+++ b/net/sched/em_meta.c
@@ -936,6 +936,11 @@ static int em_meta_change(struct net *net, void
*data, int len,
 	memcpy(&meta->lvalue.hdr, &hdr->left, sizeof(hdr->left));
 	memcpy(&meta->rvalue.hdr, &hdr->right, sizeof(hdr->right));

+	if (meta_type(&meta->lvalue) == TCF_META_TYPE_INT &&
+	    (meta->lvalue.hdr.shift >= BITS_PER_LONG ||
+	     meta->rvalue.hdr.shift >= BITS_PER_LONG))
+		goto errout;
+
 	if (!meta_is_supported(&meta->lvalue) ||
 	    !meta_is_supported(&meta->rvalue)) {
 		err = -EOPNOTSUPP;
-- 
2.56.0
