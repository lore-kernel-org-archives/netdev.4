Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797042560;
	b=fDYU0cEeTJgy7fYf3KaRMCiSM/Dq/EdpvwkNKM1TESzdNie4zY/Jbkls3vdiLIMAgzRY
	 MjdhDnmmF7myo/4UuV0k/0h+iQZgen88GaaCtATOaAAQHusFUxOr50My9X/yzQYhZtB/s
	 IHjPawq0yaXdIgJGX49aFBXOalpgbbDwgxthm5ucJsfMo9OFqFQpeJSHf94B9eJmpGYN5
	 trVGocYuNAQdYeTzg7M/v7xzOXFKj3QEgcd32pep7yQke+cIIg/GBO5uVLZopj2kFBqr3
	 2fEGSShD078N2nrLaQnC5BctSXKbRmGK3tB39gdgbLusr6r/dkcRqgXfb8/ytzhrggg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=tXKLTPBJeqjdg4q918X1t71EIIEwF5pqD0eC91VqR9M=;
	b=ExijjasO0NRfs5CbR1ugQpNfH3BpCzk7UAtNyY5OoE54Y3HMYLsgEu4MyVE01PMfutrB
	 5UmghSLpRFBMmMvbDj7TrZN5PyhxVJE13GvTP0f+GA4iV/GVnoup9qKf+KTjQnDR5E3VK
	 jwctzoZ6tK2Bj6Bu6UxVYeopg8ioaPMCOjrhVX5IUejZC8FM7APpzwss2sU/ftrB26izo
	 oxzYkVnEHLeEhWlmYlnEMCuLqqWe4KDI5c/34VHVTX+0xiMLZvO7Mv21z9PXXQLU9Q762
	 mevlh0EHAxFFyS5RPTpECdDc9dLaWbd+eQVFHwltReYKvJHz6CFXwTtjDDbt27oL//g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HKsh6bJL;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE7A606A31D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 02:29:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BE7A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HKsh6bJL
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f08491d837so9585955ad.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 18:29:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797042560; x=1797647360; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tXKLTPBJeqjdg4q918X1t71EIIEwF5pqD0eC91VqR9M=;
        b=HKsh6bJL9YiNWOir0exsJm5EJ8Qd8fkT0iKLUBlmiGYCKSkydnR8qfi+SCqWLxXGg1
         lQCfkYvEXP1sRWiK69dSJ68eOhgzk7j5jgBfkAwIpp0yS3rAuTe2sRTh0YJpp1CbQIUv
         bDK9lKK4aDN2NxgclVwmZ6W2cuflyd9SbbGFEBGzRdZwoKRirDtJpaHV0nUaxWXj9m46
         ayQdzcVnexn/OfjjkeClChFf4xCb1CZw3oMmrptoJCLo2LQhfQZXWlchqLgAdLoNvfSY
         or1TuBv4ZMZsIqA62mgsxeFd1WykOYkv7wq6D7ZPcw7+8rq0u0kMhzIASD6HNCMjLSnD
         qTmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797042560; x=1797647360;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tXKLTPBJeqjdg4q918X1t71EIIEwF5pqD0eC91VqR9M=;
        b=vO8o54YAiGHtO/ApU+Gblh1YeOMEhxLfFF9YVwgFrnwBo73zHBT86atOZCUYS8qYDN
         6Cx+F6G8QN3PDjYogsl1vbJKxqlZsNfT2wS9Cgjf4LDKqmeFQPuoOat6nYOMEXD8FiKn
         3g+nyxJ5rgSDUUN68u+gcnn+M7Ai2nBlTbKl8XAAFN9p5Jh/qmCLWFz0Tjn3b5uj7qXm
         JYZ1GYZ2sp9Hz/VHRH/9vmfySK/3uJLrgqUFUwu2a/ehA8p1eMnyE0WRXY4u+CMLBiXR
         pQLqQHm4t8kQNwy1paM+CVwWmKPD7WLQN80TBgm9Ge61VOVA60rzRrVLmR0zbY7Qjms0
         QefQ==
X-Gm-Message-State: AB4q+uFLMJzIIw7/sKAWCgEVnyZiIU7OdIpFthQAg/w6TLkXZxcEWBsW
	v1qnl2a0nt+FxFBfYsLiH8tktBLlthaFMtw1vOTiu6bBEHSTMx3BMQ8/yOcYduru9t4owg5bhbq
	uhk1nEw4fw6jZa9tXzIA3CBUkzw50tfR0DrewVAx6tKDGY6/vqa6oT22GLJYb62iG3YdlixoB91
	TV3yofpUZgfnZWqiDZz1xYuhmJcWxlz/M=
X-Received: from plww10.prod.google.com ([2002:a17:902:d10a:b0:2f0:3123:899f])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:ac6:b0:2e2:e0f8:e57c
 with SMTP id d9443c01a7336-2f49f579d7bmr3882155ad.70.1797042559447; Fri, 11
 Dec 2026 18:29:19 -0800 (PST)
Date: Sat, 12 Dec 2026 02:29:10 +0000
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
Message-ID: <de3cfc3074f0434367dca7614fe549e7486d297a.1797037761.git.tavip@google.com>
Subject: [PATCH net v4 3/9] net: gro: prevent mixing readable and unreadable frags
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

In addition, when both p and skb are unreadable and skb carries linear
payload in a page-backed head (headlen > offset && skb->head_frag), the
head_frag branch in skb_gro_receive() converts skb->head into a readable
struct page frag inside pinfo->frags[] alongside net_iov frags,
violating the invariant that shinfo->frags[] does not mix struct page
and net_iov fragments (which causes tcp_recvmsg_dmabuf() to abort with
-ENODEV).

Reject GRO merges in skb_gro_receive() and skb_gro_receive_list() when
skb_frags_readable(p) != skb_frags_readable(skb), matching the existing
pp_recycle mismatch handling so callers flush the held flow in order,
and gate the head_frag page-splice branch on skb_frags_readable(skb) so
unreadable head_frag skbs with linear payload fall through to frag_list
chaining instead of splicing a struct page into pinfo->frags[].

This issue was identified during review of the unreadable net_iov fix
series and verified with the accompanying net_test KUnit tests.

Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
Suggested-by: Mina Almasry <almasrymina@google.com>
Signed-off-by: Octavian Purdila <tavip@google.com>
Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
---
 net/core/gro.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/net/core/gro.c b/net/core/gro.c
index 9cbd79e99a61e..bd64510469974 100644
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
 
@@ -158,7 +161,7 @@ int skb_gro_receive(struct sk_buff *p, struct sk_buff *skb)
 
 		NAPI_GRO_CB(skb)->free = NAPI_GRO_FREE;
 		goto done;
-	} else if (skb->head_frag) {
+	} else if (skb->head_frag && skb_frags_readable(skb)) {
 		int nr_frags = pinfo->nr_frags;
 		skb_frag_t *frag = pinfo->frags + nr_frags;
 		struct page *page = virt_to_head_page(skb->head);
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

