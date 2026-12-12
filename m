Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797042561;
	b=cx0bKTREycQ4vDjmVhmNdiPrReJCApcoH+r8FRMAB4GDXMxCa1uLUf284DDMyTSQ+fFc
	 NORq13cTBxK4qmj5lcVRovFeBt0LKGtxIvdf9S2vliHoOu8D49qJRh7Vr4LrDGS6h52i8
	 y//lOpp7dLZZnXgDK5gyA/mg0hOzt10mxuvOexvQa8usCz4TVDXH5fomTAfBUKejedPVi
	 RDsrzOMLX/7/GbLedUuk/HJD4PIOxIJyVKCzH0Sr0wcMArvC8rcp+MHaEqmjOhvanicm6
	 bpRIIEqhe+3al12ig1f83ps8TJg9gg+BuRetJ1No0l5TWzzAp9IBdGobyp3tQORircQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=3kgHjSsCi96S7+4hhD0cz50BQyjSGAB9T8PyUtX2bLw=;
	b=T+oB4Mf/YVCQ+zHYHEoXg+MS8idiEKxWtmr7rjZ2uchiwR/7kQPopC/0A7Wt9ixi0IBr
	 eJ3IT9JQptqBJ5v4+UbzVwxWJa49yURVYHIfhojBWeM3/oXuKLd1RdZ/BGvutXrcA20F4
	 +50ERfpvpPaSmXuAqSVb9yb9rtgHmTwxDcf0roJXA4y6MqnAy2zy4Tx+etmlLT89ags+D
	 05VQsblXjH6ALQwds0anmOEC3lGOZbfa1NQTig7DcT2PDdRsofRjFhoPl79uD+wf5eCh/
	 N6/w3UIekfaSKPCzBP1ON8cXeOwGKNI4eoQMhk4q5v6E3q/OwkclcAgxYU0DccdlDPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QdiQeeSQ;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 346CE606A6A4
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 02:29:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 346CE606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QdiQeeSQ
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b626b43b1dso1340845a91.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 18:29:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797042560; x=1797647360; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3kgHjSsCi96S7+4hhD0cz50BQyjSGAB9T8PyUtX2bLw=;
        b=QdiQeeSQ/g7y+eqY/yX5g6+4LU7nhr/mCpG++CNdxYpzeJOVCOcZhpJiU218a5/bRV
         ZXSoh8/KvnNole/5QdNpV2fUP6o7ZAq1/wvgBD6GkIqoX9qrpZOzE4BMcFobHtCjM56o
         hWUfLwv6SYMCMZKT0OL8py07FepPo0qSKGbndO2TI36c87GX8torAyNNCJZA4f71AnbQ
         k8tOBQx7hx/RqJwAUeWvsbfI0UQUhu3AvH/qCZSLq4JucdGH/5adOgZqqj+YsE+cr+gP
         7hYabXytPR5gjmnQolNoYH2p3+nwD/v9l2t/5LxM58nZ5ORdazdkuvp7F9O4Ib6QCzeD
         ZUYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797042560; x=1797647360;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3kgHjSsCi96S7+4hhD0cz50BQyjSGAB9T8PyUtX2bLw=;
        b=yivSB0ShPxVZ0Xz1AdZpU9JNsgKeOV2Pbhu1G+TZQ+CdblhJnlurGpvh5dPeh6Abar
         MhcGk89eFKZvqQqfsGYmpD1isPXSEixoObUN9dIcqwXlVCJgJrLT40Ldo9sq/27U57Jk
         rZBPu+/y8yuwcfTY3e4MBQnu+QZv5g94WvNEGGe3sC/3eB2j3rk8ep24JqDysC/rshIL
         oC12yppJRwKL7mV7skBxQMtjcw4GMR3h+qHw9Jbl3Knr0gxe+yjU06piTQneisB4+vp3
         rsWAA3U5xMQ6ssr9LScKodPVhwaRuLT1AS6cLG6CK4dYk5RPmWr9q+bjAmkxtlaNHa76
         kkvw==
X-Gm-Message-State: AB4q+uF2S8cx8n4s1nN6G85dItunX5/xWpXCgO/tDqrsSg1flwrRZpMR
	zxImD2tT5A9AToMhnvpE1Si7+DPcF28F6lWBz5AF6ZNCpHa5XwryyFxhRvRiWC/gDvxMzkToGdI
	NTfa5l1sKJUDUay11FDwDcV/roc2QRcf3MJH+4CtZ/tH5CZLwSucz0Chx9s1ljhV9eueSCGr1Pt
	LDf7GGTU9QrddWkm152SHaRK0/tdkScOU=
X-Received: from pfbcj26.prod.google.com ([2002:a05:6a00:299a:b0:8e1:921c:d5e6])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:39cf:b0:3b4:1bf2:73c1
 with SMTP id 98e67ed59e1d1-3b8dd372df6mr541114a91.31.1797042560113; Fri, 11
 Dec 2026 18:29:20 -0800 (PST)
Date: Sat, 12 Dec 2026 02:29:11 +0000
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
Message-ID: <526b63a1e35cf690cd8219c928a135d89d18c902.1797037761.git.tavip@google.com>
Subject: [PATCH net v4 4/9] inet: frag: reject fragments with mismatched readability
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
net_iov fragment from a devmem or io_uring zcrx queue during RSS
reconfiguration, or a driver whose size-threshold placement puts small
fragments in a readable buffer ring and larger fragments in an unreadable
ring), the reassembled head skb keeps head->unreadable clear while
chaining the unreadable fragment onto head->frag_list. Subsequent
callers that check skb_frags_readable(head) before pulling or copying
data -- notably __pskb_pull_tail() -- then hit BUG_ON(skb_copy_bits())
when reaching the unreadable frag_list member.

Similarly, when inet_frag_reasm_prepare() wraps a first fragment that
already carries an unreadable frag_list into a freshly allocated clone
skb, clone->unreadable was left clear.

Reject a fragment in inet_frag_queue_insert() when its readability
differs from the fragments already in the queue, mirroring
IPFRAG_MIXED_SECPATH, while continuing to allow uniformly unreadable
fragments to reassemble. This preserves the invariant that
skb->unreadable is uniform across an skb and its entire frag_list
without adding per-frag_list walks to core skb helpers. Also propagate
head->unreadable onto the wrapper skb allocated by
inet_frag_reasm_prepare() when the first fragment already carries a
frag_list.

This issue was found by code inspection while developing per-socket
devmem RX, reproduced end-to-end on fbnic_qemu with ncdevmem
(triggering kernel BUG at net/core/skbuff.c:2918 in __pskb_pull_tail()),
and verified with the accompanying net_test KUnit tests.

Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
Suggested-by: Mina Almasry <almasrymina@google.com>
Signed-off-by: Octavian Purdila <tavip@google.com>
---
 include/net/inet_frag.h  |  1 +
 net/ipv4/inet_fragment.c | 13 ++++++++++---
 2 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/include/net/inet_frag.h b/include/net/inet_frag.h
index c1fb419a9cf03..668cb042b36b3 100644
--- a/include/net/inet_frag.h
+++ b/include/net/inet_frag.h
@@ -175,6 +175,7 @@ extern const u8 ip_frag_ecn_table[16];
 #define IPFRAG_OVERLAP	2
 #define IPFRAG_MIXED_SECPATH	3
 #define IPFRAG_TOOBIG	4
+#define IPFRAG_MIXED_READABILITY	5
 
 /* Max sum of the truesize of fragments in a queue. This keeps the sums
  * done in inet_frag_reasm_prepare() and inet_frag_reasm_finish() well
diff --git a/net/ipv4/inet_fragment.c b/net/ipv4/inet_fragment.c
index f330d0a398233..caf07cf1a411c 100644
--- a/net/ipv4/inet_fragment.c
+++ b/net/ipv4/inet_fragment.c
@@ -444,9 +444,15 @@ int inet_frag_queue_insert(struct inet_frag_queue *q, struct sk_buff *skb,
 {
 	struct sk_buff *last = q->fragments_tail;
 
-	/* The reassembled skb keeps the first fragment's secpath. */
-	if (last && !secpath_equal(last, skb))
-		return IPFRAG_MIXED_SECPATH;
+	/* The reassembled skb keeps the first fragment's secpath and
+	 * readability state.
+	 */
+	if (last) {
+		if (!secpath_equal(last, skb))
+			return IPFRAG_MIXED_SECPATH;
+		if (skb_frags_readable(last) != skb_frags_readable(skb))
+			return IPFRAG_MIXED_READABILITY;
+	}
 
 	if (skb->truesize > INET_FRAG_MAX_TRUESIZE - q->truesize)
 		return IPFRAG_TOOBIG;
@@ -639,6 +645,7 @@ void *inet_frag_reasm_prepare(struct inet_frag_queue *q, struct sk_buff *skb,
 		head->truesize += clone->truesize;
 		clone->csum = 0;
 		clone->ip_summed = head->ip_summed;
+		clone->unreadable = head->unreadable;
 		add_frag_mem_limit(q->fqdir, clone->truesize);
 		skb_shinfo(head)->frag_list = clone;
 		nextp = &clone->next;
-- 
2.56.1.987.g2ec0ab4260-goog

