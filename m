Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785630;
	b=w424OtIFL+pMWfFOAjjONe7Z5oyQlptt9v5AFPe6NwWRH3nOX/r1HceLMmjTF1dB6DED
	 JqBHvbwbgEAyyUSjaTjpsMzr9yWJtwEp/+76Nsd65mIHzn61mBRIKzaTCUxDiqyRV72Za
	 Qbm21F8SbFJMcG5VNtVbN06ThS4li1NeIZ3TupanE0L4CiyqJQlRh55Fog8k8M33Nsc3W
	 owzupIe6AnEtg2dIklJ1RLy1ck9JgHdeSrtweQrrpivNHn/Dz4uAJE19yY9hy+PCiceSx
	 P5nszrTrkbzoEcaYOZfwLv6mZKUtlUAD4MQvPv+KpO1PrDGCTxVIh6hZ07YgmadwCZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=mhQq8sroYwUk/YCmuUfR9x1pd1iGWuikBu9//E0/J+I=;
	b=0laia1VVhIbEHE9w/M61/02gRSFBaNTc+9lLcqmhZjG5r8sPIwiKgDU8xTO65Q0Qc4KH
	 +jU1AlrhaXEPTOaI1JfSiETq6UAS/jv+JMFKjqiiZWgC+9q+vpH8+AL4Z1IkJxF78xnzT
	 8nB1tIkmfXCQw32ew5Y/nF8Oj7AWRELKrx03qP9jfQOojzyIw4Pk2FEAdeNbQG0p2a7cY
	 wMMuEsk9ug7gTtXixDP/xSap5LiYAMEUzRgEv7vkQlnfqtqdt09PmbWrz6/jI1WPIo0XA
	 UzpNqVrLh8AVYPcchRl9RAzh4R1zkTWllSrinhyvCAXNLbVAa4IsHyhhq0VeH6FUn1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=A1BV08hy;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79919606A689
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:07:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79919606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=A1BV08hy
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso433172a91.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 19:07:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796785630; x=1797390430; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mhQq8sroYwUk/YCmuUfR9x1pd1iGWuikBu9//E0/J+I=;
        b=A1BV08hy1fck42CRTGt+O01R8vDTNzCzcXeGuvXXesBalkLGaALG3xTNau1MMAO6g7
         pbQoqrYSnmrNHCXK1GH4OYW/fZiGIjYhTM7mGzA96KhLmER0ng9gT/nBTYpuH1l77ITK
         CuGIxDaXi298OW/eXT8p9gSIyuQWHTlDTmzlFSl6ifGJhMDGm/OIcKCEZgvvTVkifZkB
         TpfMOmEevnl80wiAKu9GSNEnoUhknsTO1yE0v0gz28TvJiHvN18vxUUfJGnHnp1N9hds
         wvWbeH62aU3vOtc5JlTYHSrUyq8EbZ/jCqNeID1xGe62J2CyIles7wny0E1cyUPgACbn
         PT5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785630; x=1797390430;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mhQq8sroYwUk/YCmuUfR9x1pd1iGWuikBu9//E0/J+I=;
        b=XJfFXgG+Alnm4I+09ftEsvxe2LZTF/OjodUFL4P50So6WCwnyy3XyNbO4fqBIemDhv
         GftxRBmcNpN5c134S5/wVEzOabOOQWeqhhMLEB35nOmibew+HZk4Vq89chFHZqU8xBwV
         Zg8xomueqoYpc6GVjEBgp32kaRZLx0cE0/HrSYwp6UOdL17cFW2jvDWKdFRaYegmyl58
         K5XwfaediQFzWCa0STObSwwPgiZF6pWZK7PTR3Spex8y+FQt5DdGySAldg7hSioxB9uq
         rOnVQs8+smxTSBoprk1ZBXcidsDeeXaV01mecw/Z9b/UwgBkj2petEig/JiwGf1aWo4i
         yFJA==
X-Gm-Message-State: AB4q+uE5yHsG5OZu0Hr2kn2ZEa4ndZM95F90y1I/eby49JDAq62Ocxc5
	VETG8qd2HYBdE49xuD1tcU13DZwwBIIXwh8C03yel/8kUOUJWTeAQVBKSY0C4caE7VaZQGCCPWq
	fOkLVa2io3+PB2BXOPeCkeb07EZTw9OGpBScxhX8yoAL2oW0nJ2HFwLlhzKyMQa9Kwd1V4TJbpd
	scGdAxoMs2RcQgfUZpjBW5D73MrD+Z94k=
X-Received: from plqw20.prod.google.com ([2002:a17:902:a714:b0:2f0:3f10:25fd])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:1f8b:b0:3ae:a531:4e73
 with SMTP id 98e67ed59e1d1-3b86f0efc93mr1835407a91.7.1796785629533; Tue, 08
 Dec 2026 19:07:09 -0800 (PST)
Date: Wed,  9 Dec 2026 03:06:59 +0000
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
Message-ID: <ee3dde496ad3c06ff12c36d822a7f04dc3ee4c71.1796769075.git.tavip@google.com>
Subject: [PATCH net v3 4/8] inet: frag: propagate unreadable flag during
 fragment reassembly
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

When IP fragment reassembly combines fragments that land on different RX
queues (for example a readable first fragment followed by an unreadable
net_iov fragment from a devmem or io_uring zcrx queue), the reassembled
head skb keeps head->unreadable clear while chaining the unreadable
fragment onto head->frag_list. Subsequent callers that check
skb_frags_readable(head) before pulling or copying data -- notably
__pskb_pull_tail() -- then hit BUG_ON(skb_copy_bits()) when reaching the
unreadable frag_list member.

Similarly, when inet_frag_reasm_prepare() wraps a first fragment that
already carries an unreadable frag_list into a freshly allocated clone
skb, clone->unreadable was left clear.

Propagate fp->unreadable onto head->unreadable in
inet_frag_reasm_finish() when chaining fp onto head->frag_list (after
skb_try_coalesce() declines mismatched readability), and compute
clone->unreadable from clone's frag_list in inet_frag_reasm_prepare().
Unlike rejecting mixed-readability fragments outright, this preserves
fragmented datagrams for consumers such as io_uring zcrx that handle
readable and unreadable fragments individually.

Because head->unreadable can now be set solely due to an unreadable
frag_list member while head's own frags[] hold readable pages (or vice
versa):

- Recompute skb->unreadable via skb_recompute_unreadable() when
  frag_list is detached in ip_fraglist_init() and ip6_fraglist_init(),
  after trimming in ___pskb_trim(), and after carving in
  pskb_carve_inside_nonlinear(). Otherwise a stale skb->unreadable bit
  remains on a readable skb, causing spurious -EFAULT on trimmed or
  extracted datagrams or allowing skb_try_coalesce() to mix readable
  and unreadable frags.
- Update validate_xmit_unreadable_skb() to validate all shinfo->frags[]
  via skb_frag_net_iov() instead of unconditionally dereferencing
  frags[0], and walk unreadable frag_list members as well.

This issue was found by code inspection while developing per-socket
devmem RX and reproduced and verified with the accompanying net_test
KUnit tests.

Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
Signed-off-by: Octavian Purdila <tavip@google.com>
---
 include/linux/skbuff.h   | 21 +++++++++++++++++++++
 net/core/dev.c           | 40 +++++++++++++++++++++++++++++-----------
 net/core/skbuff.c        |  4 ++--
 net/ipv4/inet_fragment.c |  7 +++++++
 net/ipv4/ip_output.c     |  1 +
 net/ipv6/ip6_output.c    |  1 +
 6 files changed, 61 insertions(+), 13 deletions(-)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index cf6a8e64b4031..b7e0307a42c82 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -4241,6 +4241,27 @@ static inline void skb_frag_list_init(struct sk_buff *skb)
 #define skb_walk_frags(skb, iter)	\
 	for (iter = skb_shinfo(skb)->frag_list; iter; iter = iter->next)
 
+static inline void skb_recompute_unreadable(struct sk_buff *skb)
+{
+	const struct skb_shared_info *shinfo;
+	const struct sk_buff *iter;
+	int i;
+
+	if (likely(skb_frags_readable(skb)))
+		return;
+
+	shinfo = skb_shinfo(skb);
+	for (i = 0; i < shinfo->nr_frags; i++)
+		if (skb_frag_is_net_iov(&shinfo->frags[i]))
+			return;
+
+	skb_walk_frags(skb, iter)
+		if (!skb_frags_readable(iter))
+			return;
+
+	skb->unreadable = 0;
+}
+
 
 int __skb_wait_for_more_packets(struct sock *sk, struct sk_buff_head *queue,
 				int *err, long *timeo_p,
diff --git a/net/core/dev.c b/net/core/dev.c
index 3202166848563..22990226848de 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -4168,12 +4168,36 @@ static struct sk_buff *sk_validate_xmit_skb(struct sk_buff *skb,
 	return skb;
 }
 
+static bool skb_devmem_xmit_dev_ok(const struct sk_buff *skb,
+				   const struct net_device *dev)
+{
+	const struct skb_shared_info *shinfo = skb_shinfo(skb);
+	const struct sk_buff *iter;
+	int i;
+
+	for (i = 0; i < shinfo->nr_frags; i++) {
+		const struct net_iov *niov =
+			skb_frag_net_iov(&shinfo->frags[i]);
+
+		if (niov && net_is_devmem_iov(niov) &&
+		    READ_ONCE(net_devmem_iov_binding(niov)->dev) != dev)
+			return false;
+	}
+
+	if (unlikely(skb_has_frag_list(skb))) {
+		skb_walk_frags(skb, iter) {
+			if (!skb_frags_readable(iter) &&
+			    !skb_devmem_xmit_dev_ok(iter, dev))
+				return false;
+		}
+	}
+
+	return true;
+}
+
 static struct sk_buff *validate_xmit_unreadable_skb(struct sk_buff *skb,
 						    struct net_device *dev)
 {
-	struct skb_shared_info *shinfo;
-	struct net_iov *niov;
-
 	if (likely(skb_frags_readable(skb) ||
 		   dev->netmem_tx == NETMEM_TX_NO_DMA))
 		goto out;
@@ -4181,14 +4205,8 @@ static struct sk_buff *validate_xmit_unreadable_skb(struct sk_buff *skb,
 	if (dev->netmem_tx == NETMEM_TX_NONE)
 		goto out_free;
 
-	shinfo = skb_shinfo(skb);
-
-	if (shinfo->nr_frags > 0) {
-		niov = netmem_to_net_iov(skb_frag_netmem(&shinfo->frags[0]));
-		if (net_is_devmem_iov(niov) &&
-		    READ_ONCE(net_devmem_iov_binding(niov)->dev) != dev)
-			goto out_free;
-	}
+	if (!skb_devmem_xmit_dev_ok(skb, dev))
+		goto out_free;
 
 out:
 	return skb;
diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 8ac7ad1378a12..c854bfa850f35 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -2822,8 +2822,7 @@ int ___pskb_trim(struct sk_buff *skb, unsigned int len)
 		skb->data_len  = 0;
 		skb_set_tail_pointer(skb, len);
 	}
-	if (!skb_shinfo(skb)->nr_frags && !skb_has_frag_list(skb))
-		skb->unreadable = 0;
+	skb_recompute_unreadable(skb);
 
 	if (!skb->sk || skb->destructor == sock_edemux)
 		skb_condense(skb);
@@ -7262,6 +7261,7 @@ static int pskb_carve_inside_nonlinear(struct sk_buff *skb, const u32 off,
 	skb->len -= off;
 	skb->data_len = skb->len;
 	atomic_set(&skb_shinfo(skb)->dataref, 1);
+	skb_recompute_unreadable(skb);
 	return 0;
 }
 
diff --git a/net/ipv4/inet_fragment.c b/net/ipv4/inet_fragment.c
index f330d0a398233..e9e8bb4169fd0 100644
--- a/net/ipv4/inet_fragment.c
+++ b/net/ipv4/inet_fragment.c
@@ -639,6 +639,12 @@ void *inet_frag_reasm_prepare(struct inet_frag_queue *q, struct sk_buff *skb,
 		head->truesize += clone->truesize;
 		clone->csum = 0;
 		clone->ip_summed = head->ip_summed;
+		if (unlikely(!skb_frags_readable(head))) {
+			struct sk_buff *iter;
+
+			skb_walk_frags(clone, iter)
+				clone->unreadable |= iter->unreadable;
+		}
 		add_frag_mem_limit(q->fqdir, clone->truesize);
 		skb_shinfo(head)->frag_list = clone;
 		nextp = &clone->next;
@@ -710,6 +716,7 @@ void inet_frag_reasm_finish(struct inet_frag_queue *q, struct sk_buff *head,
 				head->data_len += fp->len;
 				head->len += fp->len;
 				head->truesize += fp->truesize;
+				head->unreadable |= fp->unreadable;
 
 				*nextp = fp;
 				nextp = &fp->next;
diff --git a/net/ipv4/ip_output.c b/net/ipv4/ip_output.c
index 94a40e7ed534e..5908ec2756918 100644
--- a/net/ipv4/ip_output.c
+++ b/net/ipv4/ip_output.c
@@ -601,6 +601,7 @@ void ip_fraglist_init(struct sk_buff *skb, struct iphdr *iph,
 
 	iter->frag = skb_shinfo(skb)->frag_list;
 	skb_frag_list_init(skb);
+	skb_recompute_unreadable(skb);
 
 	iter->offset = 0;
 	iter->iph = iph;
diff --git a/net/ipv6/ip6_output.c b/net/ipv6/ip6_output.c
index 55aacec894bdc..0c249bae3aac7 100644
--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -739,6 +739,7 @@ int ip6_fraglist_init(struct sk_buff *skb, unsigned int hlen, u8 *prevhdr,
 
 	iter->frag = skb_shinfo(skb)->frag_list;
 	skb_frag_list_init(skb);
+	skb_recompute_unreadable(skb);
 
 	iter->offset = 0;
 	iter->hlen = hlen;
-- 
2.56.1.987.g2ec0ab4260-goog

