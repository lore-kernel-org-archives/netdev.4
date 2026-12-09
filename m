Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785629;
	b=vA1k7S2daMASReCmp4ZVyub+S1ZkHrtAy3LZfiZDfDw0IBSR+HvlxG3lCdKEf7vNv7Dx
	 FPFUEO1vbcg0imh/LajNM3JuUlIUDA4Kvy9HhHYUF69EZV10HyW3lBcWvMfue/F0nX5si
	 z+pdxLy62Ll7IYLbud1qG/A9G3wyhUuRng/OoMKb6DRhzS9/nUaEP13xqVrmRn4l0upGs
	 LvI44obtwZRKmOzZo2C4yjyF52bS7+WrHafUXRAiAZYgYEu3A+OE9Bz8U2Ba+CdwJbvK8
	 d0ws8iCWy0b/pucuYU210B3Benr2MllC1sqSqW9d0FYcwiWJIC1DtpTWv+DIPtbPr8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=yV22xU6x6cludrmT5uWx7NY1Cz5sD3UCZJbH/tJ0mnc=;
	b=x+COU8BB/iV060W4us64Q/lN+YKZD1LYght5MUCtNmTAp3v866RdV0dMjRsX1Sch6biN
	 xLWiyDGvsE0frNL8EQJmnF26Y4NXXEmxVzUvu31jqD96yEtTVq4kwDTAZsHLU78hREWDt
	 /0TRaRNqvR/G/z9WySHo30kp+hXU4aJgEFzOs1jrkFX6vOKuyhbRMepPUAIPja56mFoII
	 riaTrb/u5zil5btqHDCU2XBKXCEvdULasM8V2ayKYZGjPbD2VemgYWkcTgUGL6D2b4AzY
	 X4kiYJvuUuLdANsdzihfO29V3wWfLdShd2bRK3MwgO+KZX64xDl6DkaTriUgU9J+npA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EkyTqRDB;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A6B606A338
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:07:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60A6B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EkyTqRDB
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b44bcdb096so400598a91.2
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 19:07:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796785629; x=1797390429; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yV22xU6x6cludrmT5uWx7NY1Cz5sD3UCZJbH/tJ0mnc=;
        b=EkyTqRDBSBwV4jQpPTx9ONyIzKz66HUJBAgWETCXtRoBkJHEtBVmu7YIHyIHvc2anz
         MKcBV7968t04xyyFq/6pRpsSu0jAwVcwmCV8eAx04RhPgyVwA3HcKaJAMMJnR/t3i2Wx
         J7I4NzHYmxXknV8JDZLL/p0LCtKumbUeSK8aTklOveuCzPSloWkPlNLU4PdS+o/LCxEZ
         5PPZL03jDSNReVtWPaANawUFngBsyrUIG1C5sj+c2vKfe3ELsT/Plz/+0Jf2CDxuou2J
         8bHh4uVaulZUvniwK0vHsx2Zv27fJqCrk4bOlSjKIvHrsZARKb2lxFyQqEq6t7hvSiSU
         DdxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785629; x=1797390429;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yV22xU6x6cludrmT5uWx7NY1Cz5sD3UCZJbH/tJ0mnc=;
        b=HyzVN4VRETjlKuYgzciCS2MZ8sEihTkwNElw2mhmua3YshAcaSMoiy+lT0/6HIewAj
         nhn7Nfwnm6k7/Zfsk3UJVuJS4O4497vuLl2Cxh5lJmz95bgjvu4VsMLzEvEq7J8tbrGv
         jrMc5EfvyADkSnaDA/i8Jn3SiU5FYXaeNplBN6XmHsP0Tzo+9tuCxEEAVdOoosC1EqpM
         BusoIjReATlfSPSRuEupnVnMpjoJke16yT9cbjVL5msf+G/RCLgtpkHz4+YzdrHF9ahI
         8EGqgaBrlo1nS9fts14yCI3zH6eYC18tIqakWsQrvkNv6Xbs7aQIXl5ObmQVtYRBJ+qJ
         GN+w==
X-Gm-Message-State: AB4q+uGim/+m3QNcDJtrB+wb1uR9Pswj4uDaVsxK52MN0wctps96+Ljc
	BUmTwBLixFibxf8D1xIds8JxiPyOEbB9H92fEr+LYUGNxNY7mHfsP6F/8X6pLFyDjkNc2jgUfRU
	zXBXk9ex78HTnllSOxiRImGfz7rL2eS04hkZ4bXHjtDDWK+UnlZBXWRU1w0HNGEy0hO8GPIPJi/
	OMwU6G7wjEpO3iban+JTcbZepnkXvn/Cs=
X-Received: from pjbmu1.prod.google.com ([2002:a17:90b:3881:b0:3b3:a2d4:ce8])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:35c9:b0:3b5:728d:2d1b
 with SMTP id 98e67ed59e1d1-3b86f35a6c9mr1777186a91.43.1796785628392; Tue, 08
 Dec 2026 19:07:08 -0800 (PST)
Date: Wed,  9 Dec 2026 03:06:58 +0000
In-Reply-To: <cover.1796769075.git.tavip@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796769075.git.tavip@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <bae034d4eebf2238ad162f11b6a3a2f8afd8618c.1796769075.git.tavip@google.com>
Subject: [PATCH net v3 3/8] net: gro: do not merge skbs with mismatched readability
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

skb_gro_receive() checks p->pp_recycle != skb->pp_recycle before merging
fragments or chaining skbs onto frag_list, but does not check whether
skb_frags_readable(p) matches skb_frags_readable(skb). Likewise,
skb_gro_receive_list() chains incoming skbs onto p's frag_list without
checking readability parity.

If readable and unreadable page_pool-backed segments of the same flow
enter GRO together (for example via gro_cells_receive() or a driver
sharing a NAPI instance across queues), GRO can splice unreadable
net_iov fragments directly into a readable head skb (leaving
p->unreadable clear while p holds net_iov frags) or chain an unreadable
skb onto a readable head's frag_list. Subsequent CPU reads or
linearization of the merged skb then dereference NULL page pointers.

Reject GRO merges in skb_gro_receive() and skb_gro_receive_list() when
skb_frags_readable(p) != skb_frags_readable(skb), matching the existing
pp_recycle mismatch handling so callers flush the held flow in order.

This issue was identified during review of the unreadable net_iov fix
series and verified with the accompanying net_test KUnit tests.

Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
Suggested-by: Mina Almasry <almasrymina@google.com>
Signed-off-by: Octavian Purdila <tavip@google.com>
Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
---
 net/core/gro.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/core/gro.c b/net/core/gro.c
index 9cbd79e99a61e..88e76c2c0d4d2 100644
--- a/net/core/gro.c
+++ b/net/core/gro.c
@@ -109,6 +109,9 @@ int skb_gro_receive(struct sk_buff *p, struct sk_buff *skb)
 	if (p->pp_recycle != skb->pp_recycle)
 		return -ETOOMANYREFS;
 
+	if (skb_frags_readable(p) != skb_frags_readable(skb))
+		return -ETOOMANYREFS;
+
 	if (skb_zcopy(p) || skb_zcopy(skb))
 		return -ETOOMANYREFS;
 
@@ -245,6 +248,9 @@ int skb_gro_receive_list(struct sk_buff *p, struct sk_buff *skb)
 	if (unlikely(skb->remcsum_offload))
 		return -EINVAL;
 
+	if (skb_frags_readable(p) != skb_frags_readable(skb))
+		return -ETOOMANYREFS;
+
 	skb_gro_frag0_invalidate(skb);
 	if (!pskb_may_pull(skb, skb_gro_offset(skb))) {
 		NAPI_GRO_CB(skb)->flush = 1;
-- 
2.56.1.987.g2ec0ab4260-goog

