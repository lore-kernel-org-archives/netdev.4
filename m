Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797984830;
	b=b4HYgNYRRFjl5+XpBnReO8r40FCDIPMkExc/3y2Kbne8V9irASdVOPW7HxcSbslyd3a0
	 poNB8jL5tuMPvqUuXdB8bfOSXLJqNUTlkXAuLMZpAixKuj+22sx+8Yx7WI159C84I4o9/
	 WOmk6cyd787GP+Ef67siVbBLYF5PngEzgQN2Guong1PdP6/8zx7EOmLVIKdUkswhUZvt3
	 +d67EFGxVcvaUQei9fZ1PhHLHj4rQdPt2PxGxGFED/iZqaUvNPl2v286bs8xG6HTdoO/B
	 psQcvUQyFkO5lirvxs/FBZhwU2n/562rp8imDUZJhQ6Q6AoG8Jaltz7n1UUZqtzcMRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797984830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=3Rt5NrVgYjjD/1+fQc5U1oBhxHJ5k1tGKe1TSpfx6yU=;
	b=GlRVSAbZsVre7dH7PGsa9sqmxqzJ1myQza5/a/XABJfIzyKa2BnHSpMtgoxhBRyeClow
	 1y8HsBCIuennN1s/JhwPVMIznUZA/NchtcYZFyodI8l9YrjC/WWKf8gwPBHbbQx+QJ+kH
	 nxOoyhFOwyfQKCogiki0200bTZTRcJOW+dchxCTKJTkZolPG9UiTB3oeSYskf69VFfefT
	 KTUf9aItffnfdzTVbGAfmKIQ+9NWaktl3E3Ga0weykxpNXhNqs6mZ7ue8jAzM0zvO39DL
	 W0dxPxQiqIN9jxb7fUVqBz/hAlaoOmAdTONLRQQVrFvQf04sLUh4ZoH4+tZUic/wNpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="VJtkrD/z";
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7042606A333
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 00:13:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7042606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VJtkrD/z
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso1899548eec.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 16:13:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797984829; x=1798589629; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3Rt5NrVgYjjD/1+fQc5U1oBhxHJ5k1tGKe1TSpfx6yU=;
        b=VJtkrD/zZWHME+vgCD/eQYZsOuhJHgowpi7rBIWM/AyKo1ilLnbFVLoKxjmqfK7Mdi
         7EhcJHOtJmGAjkSDEa9vD0HWwCMfieST+i2bWYIL3Is6gGQI4IZzdlqxAH0icEWznfqI
         FJTtdrWIVO/YZSoeWEj3V9WOlfcdSWeWqGpX0AkO35nca7R32O7sy92O+qxyPxu88s0R
         Su2bBEW/tqsSfZ+UJ5iNisRReWPT5IAG/LiaB+V1nZ31tYMJfHZBqPNKIPG+ypM6Owzl
         J/bumcDSeyA9E2tlXSVF3tmCMDmdwP3czmNqD/he0lj9NyfVrrJyO6zOa24gO4kP/LYn
         5mvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797984829; x=1798589629;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Rt5NrVgYjjD/1+fQc5U1oBhxHJ5k1tGKe1TSpfx6yU=;
        b=DCvR/AXK0LOXBduJWO5mUcs4rSFS7HghOsldbf1iZsnYMw1efEJnHqzkXnLgS42XzS
         haa7vQe9DF/NR5uNuGXLhGpFSB6PXs0l0qHIcILUBxc43dg2Eg1ekJYlZVyOM3Cf/QMF
         Ot/XKwv5ANBA9TDpUoVExPZ4Y63Q0gHOhpMacMmS1tP6HaQEx+KBwjxbm9dg+uIUWiiS
         eFoQv21NolBa5Y/KoF54qx2I2GW99UJKJ2W+WXeAPDMMHT25UngixqpyjMu8H+xW4yUy
         WF6GELVVlUSgKVy5nEM4CbHIhNE8dB37+uTEZGylpYi+A7SZQh3s9A1MC+wFnsRZxgHE
         38oA==
X-Gm-Message-State: AB4q+uH8rhm+CBzHI2mRhVXzw1c8/n2VyrgRXy8mRHt13ANDVjvZYOXR
	Nnwuh9xEBT4Nhyit3QDOvJmTsNJLvX83IFdQx3FEacWXhmaHUbA8ilbDxCuGTl6qUl2Owgqg1g4
	4hziI0YxG4hctrbbcRdcZ5uptynChcApryxk3jzGZ7C6MN91Y22924sc0AKCrRuX3G9vmNIgYvO
	ARmBHZkSaN980rMJMI2fYQSgNhPu5ZS8zCyvoyOHuImvah+M5t3CNSL5IGoI2QWq4=
X-Received: from dybpi9.prod.google.com ([2002:a05:7301:4209:b0:387:c8d:1ab6])
 (user=almasrymina job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:3210:b0:386:1e2e:ce0a with SMTP id 5a478bee46e88-38b2787ba02mr5379084eec.27.1797984828459;
 Tue, 22 Dec 2026 16:13:48 -0800 (PST)
Date: Wed, 23 Dec 2026 00:13:47 +0000
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261223001347.691421-1-almasrymina@google.com>
Subject: [PATCH net v2] net: fix skb->unreadable propagation in skb_split()
 and skb_shift()
From: Mina Almasry <almasrymina@google.com>
To: netdev@vger.kernel.org
Cc: Mina Almasry <almasrymina@google.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Josef Bacik <josef@toxicpanda.com>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Stanislav Fomichev <sdf@fomichev.me>
Content-Type: text/plain; charset="UTF-8"

skb_split() and skb_shift() do not accurately maintain skb->unreadable
when moving fragments between skbs:

- skb_split_inside_header() moves all fragments out of skb into skb1
  (leaving skb with nr_frags == 0 and only host-readable linear memory),
  but leaves skb->unreadable set on skb.
- skb_split_no_header() unconditionally copies skb->unreadable to skb1
  even if 0 fragments were moved to skb1 (k == 0), and leaves
  skb->unreadable set on skb when splitting at skb_headlen(skb) moves
  all fragments into skb1 (!skb_shinfo(skb)->nr_frags).
- skb_shift() neither guards against mixing readable and unreadable
  fragments nor propagates skb->unreadable to a fragmentless tgt, and
  does not clear skb->unreadable after all fragments are shifted out
  of skb.

Leaving skb->unreadable set on a fragmentless skb causes readable linear
skbs to be erroneously rejected or dropped by paths checking
skb_frags_readable() (such as validate_xmit_unreadable_skb(), skb_copy(),
or coalescing), while leaving tgt->unreadable clear or mixing readable
and unreadable fragments in tgt causes CPU accesses to unreadable
net_iov fragments or violates the single-source netmem invariant.

Fix all three paths so skb->unreadable accurately tracks whether each
skb holds unreadable fragments and skb_shift() refuses shifting across
mismatched readability when tgt is already unreadable or holds existing
fragments.

This issue is theoretical and was found by manual code inspection and
LLM review; it was not triggered in production. Compile-tested and
boot-tested with the net_core KUnit test suite; not tested on real
hardware.

Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
Cc: Stanislav Fomichev <sdf@fomichev.me>
Signed-off-by: Mina Almasry <almasrymina@google.com>
---
v1 -> v2:
- Propagate skb->unreadable to tgt in skb_shift() when shifting into a
  fragmentless tgt, and refuse shifting across mismatched readability
  when tgt is already unreadable or has existing fragments/frag_list
  (per Sashiko and Paolo Abeni).
- Drop Stanislav's Acked-by due to the skb_shift() change (keep on Cc).
- Rebase onto latest net/main.
- Link to v1: https://lore.kernel.org/netdev/20261211202342.2015074-1-almasrymina@google.com/

---
 net/core/skbuff.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 5562950060c80..5fccbf071dcc1 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -4543,6 +4543,7 @@ static inline void skb_split_inside_header(struct sk_buff *skb,
 
 	skb_shinfo(skb1)->nr_frags = skb_shinfo(skb)->nr_frags;
 	skb1->unreadable	   = skb->unreadable;
+	skb->unreadable		   = 0;
 	skb_shinfo(skb)->nr_frags  = 0;
 	skb1->data_len		   = skb->data_len;
 	skb1->len		   += skb1->data_len;
@@ -4591,7 +4592,10 @@ static inline void skb_split_no_header(struct sk_buff *skb,
 	}
 	skb_shinfo(skb1)->nr_frags = k;
 
-	skb1->unreadable = skb->unreadable;
+	if (k)
+		skb1->unreadable = skb->unreadable;
+	if (!skb_shinfo(skb)->nr_frags)
+		skb->unreadable = 0;
 }
 
 /**
@@ -4666,6 +4670,9 @@ int skb_shift(struct sk_buff *tgt, struct sk_buff *skb, int shiftlen)
 	todo = shiftlen;
 	from = 0;
 	to = skb_shinfo(tgt)->nr_frags;
+	if (unlikely(tgt->unreadable != skb->unreadable) &&
+	    (tgt->unreadable || to || skb_has_frag_list(tgt)))
+		return 0;
 	fragfrom = &skb_shinfo(skb)->frags[from];
 
 	/* Actual merge is delayed until the point when we know we can
@@ -4745,6 +4752,8 @@ int skb_shift(struct sk_buff *tgt, struct sk_buff *skb, int shiftlen)
 
 	/* Ready to "commit" this state change to tgt */
 	skb_shinfo(tgt)->nr_frags = to;
+	if (to && skb->unreadable)
+		tgt->unreadable = 1;
 
 	if (merge >= 0) {
 		fragfrom = &skb_shinfo(skb)->frags[0];
@@ -4759,6 +4768,8 @@ int skb_shift(struct sk_buff *tgt, struct sk_buff *skb, int shiftlen)
 	while (from < skb_shinfo(skb)->nr_frags)
 		skb_shinfo(skb)->frags[to++] = skb_shinfo(skb)->frags[from++];
 	skb_shinfo(skb)->nr_frags = to;
+	if (!to && !skb_has_frag_list(skb))
+		skb->unreadable = 0;
 
 onlymerged:
 	/* Most likely the tgt won't ever need its checksum anymore, skb on

base-commit: 5a448d46a7ccedc553b3fc549eca75f12437d0a7
-- 
2.98.0.rc2.307.g244b56dba8-goog

