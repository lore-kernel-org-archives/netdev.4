Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797042560;
	b=LKcBNYWI9ao15pSQI5XGkTeOPfyx3Gwr7Tm22qdKBknH2x3xZL6wUaRneiojIqjf1HSa
	 q/QnHj2tRKx95AekoAg2awugRbEUuJjN2Kxhl6KqNPHfbWNDrVihEYifXesX0doHz8Lg/
	 5wBd4PC/BiWpmEctGrYJ+ByUNY4GqVpQhlg2TlQ6D1esuIolvS9iA7HM8XO9Z6k4X1Pht
	 eFiHRhg0G0YeFB0IMtEsHt+QlZPKg3lP3jnewYN7y5VMs9gG0kejQpCCmd+NHysKw5p78
	 SrNFX4i6PnJzIGUNMwexJfIhWGfZEpRKpYwi7LsHA9KbeTHExZLXgGQ97JEJo1oMnoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=X5nNIRs0p/xBcKvWYEaplT0nByHhefEbxdmtZYEy17c=;
	b=zBCQhhXpkB0Nqw+UpriBcsc8z02x0xfnJfF5DbuMCY2JY+fj+DA+BUgnAgLtE31FH5Vp
	 n1TclWEXFD/o1QmciDeOR5GFxAS3JZgiDiAvODJ/LhOmogjzd757w0yqGgVOOaKOjxVHY
	 fww8IjDTuQNCEK5gwUt004cWFw6RgY8/qGAOJ7qV2jcXkrg5KliV1vxVh+2tAOTv7yvmZ
	 SAxlWQatwdh1/m2xN0LpUoBFW84qglC5l4O9mFBjkCRG8XVckQUZ6HpeOO0YTP8dtKb8a
	 WQ+ptFW57gEZP9dvgbwtWIQJnk1C7Rm7en1tOkr/fMPzFHCyTFrSEs8R8zNI6zAM5+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DY4R33IX;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D073C606A685
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 02:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D073C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DY4R33IX
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd652c0385bso1184078a12.2
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 18:29:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797042559; x=1797647359; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X5nNIRs0p/xBcKvWYEaplT0nByHhefEbxdmtZYEy17c=;
        b=DY4R33IX0i/JfVsCixgYK4Ucmw7MHStGUIzR7WmCiJi6YPptsJ2Vz5GgMoTg34r++Q
         /V8bB5NhM4zz9uAD1cVarKhrQ2tlsRB0D19K7E4rvBIKv0eFy4h0/0dc2dAVP1YT1KaQ
         TdKR4bCVVikFWr07qGogIUNau7yJDaexie3OISMcP+BM5J8XJoRVXa74PHNJABcoGwOT
         OqJk9WfEIZkEdebeofjkJUvU7vDYpbPSmYilcp/415RCpDf7wOFICSiwMUPwBHXNn7Mc
         4C+tLQJLJc2gcKfOh/v+Yx3t+LnLkXm9LWmSuCafNQB/aXzlBF24Wz5oR0L4MXOUNcDV
         68SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797042559; x=1797647359;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X5nNIRs0p/xBcKvWYEaplT0nByHhefEbxdmtZYEy17c=;
        b=P0zjtVL/C1boxd9n0uJTyHYrdrVsQlc5OGjJwlAfoXYodSddWUigb2pixrFvg4sYE1
         YNl+iwRYf9l0TYYgIbKuER6tLkN1MW5M5EYxabj1o5dBm27IE2HZHjqsXPT/ngo0wYMH
         IxTUWxsHJMaNknRTolFAgNVmtwz4oyNfXpVupbdz3V8W2xIikFuTzf2XvPGgfn8P5RfD
         v9c6WyzYGdBkPk/kmYVnrdl/4IlTHJymEuo7btZWGDBc1nMsVjnUeFmV+IQFu2QHOM6k
         tWSQHhvSbx95qqHKektTmBOeUM60E5cF9HzaCjH9CXGikQF7BvAzf/lT4Ml05G8ue9Mi
         goBg==
X-Gm-Message-State: AB4q+uEDacyWiYAu++b9ULmZoN19TjGvHM2o0nX7Xbp7zPJlOAYR3NUm
	LKT4I2McZjs4Uh6yPXNJZTsjPaTtqacDv8V29luJ3FVAVGhdtx2JqAYfHfclbZhwTbahXTAyrkG
	4RHdqonnJ2i2jmMailegLUes61yb84k0Z8aX5g0fk24H4+8Sr+vBokx/wH2evWSuuQkgFDkppDg
	ACRxdDp2iCh0KXMHR5mL9VrXE5c/jK0us=
X-Received: from pjnz10.prod.google.com ([2002:a17:90a:8b8a:b0:3b8:dd9c:f522])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3804:b0:3ab:36c4:b4ff
 with SMTP id 98e67ed59e1d1-3b8ba831fc2mr4455988a91.24.1797042558741; Fri, 11
 Dec 2026 18:29:18 -0800 (PST)
Date: Sat, 12 Dec 2026 02:29:09 +0000
In-Reply-To: <cover.1797037761.git.tavip@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797037761.git.tavip@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <85ad88a0c9f2e6d81326abe15c749d9153645b9a.1797037761.git.tavip@google.com>
Subject: [PATCH net v4 2/9] net: gro: reset unreadable and pp_recycle in napi_reuse_skb
From: Octavian Purdila <tavip@google.com>
To: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: Mina Almasry <almasrymina@google.com>, Narcisa Vasile <narcisav.kernel@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, John Fastabend <john.fastabend@gmail.com>, 
	Jakub Sitnicki <jakub@cloudflare.com>, Jiayuan Chen <jiayuan.chen@linux.dev>, 
	Sabrina Dubroca <sd@queasysnail.net>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Drivers using napi_get_frags() and napi_gro_frags() cache and reuse the
fragmentless head sk_buff on napi->skb whenever incoming fragments merge
into an existing GRO flow. napi_reuse_skb() resets per-packet metadata
on the cached skb before the next napi_get_frags() call, but does not
clear skb->pp_recycle or skb->unreadable.

Leaving skb->pp_recycle set across reuse leaks stale recycling state
onto subsequent non-page_pool packets, causing skb_gro_receive() to
refuse GRO merges due to mismatched flags or recycling a non-page_pool
skb. In addition, if skb->head is page_pool-backed with skb->head_frag
set (for instance via tun IFF_NAPI_FRAGS with generic XDP
skb_pp_cow_data()), clearing pp_recycle without freeing the skb would
later release the page_pool page through the buddy allocator.

Reset skb->pp_recycle and skb->unreadable in napi_reuse_skb() so stale
per-packet recycling or readability metadata is never carried across
reuse, and free skbs with skb->head_frag set via consume_skb() instead
of caching them on napi->skb: napi_get_frags() always allocates
slab-backed heads (enforced by napi_get_frags_check()), and
skb_free_head() only recycles skb->head into a page_pool when
skb->head_frag is set.

This issue was found by code inspection while developing per-socket
devmem RX and reproduced and verified with the accompanying net_test
KUnit tests.

Fixes: 6a5bcd84e886 ("page_pool: Allow drivers to hint on SKB recycling")
Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
Signed-off-by: Octavian Purdila <tavip@google.com>
Reviewed-by: Mina Almasry <almasrymina@google.com>
Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
---
 net/core/gro.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/core/gro.c b/net/core/gro.c
index fb730017fd3ba..9cbd79e99a61e 100644
--- a/net/core/gro.c
+++ b/net/core/gro.c
@@ -681,7 +681,7 @@ static void napi_reuse_skb(struct napi_struct *napi, struct sk_buff *skb)
 {
 	struct skb_shared_info *shinfo;
 
-	if (unlikely(skb->pfmemalloc)) {
+	if (unlikely(skb->pfmemalloc || skb->head_frag)) {
 		consume_skb(skb);
 		return;
 	}
@@ -697,6 +697,8 @@ static void napi_reuse_skb(struct napi_struct *napi, struct sk_buff *skb)
 
 	skb->encapsulation = 0;
 	skb->ip_summed = CHECKSUM_NONE;
+	skb->unreadable = 0;
+	skb->pp_recycle = 0;
 
 	shinfo = skb_shinfo(skb);
 	shinfo->gso_type = 0;
-- 
2.56.1.987.g2ec0ab4260-goog

