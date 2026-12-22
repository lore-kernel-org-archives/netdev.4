Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908580;
	b=z/NM2aBSatRj8AyXr+v9pzdETnux9bo/onN1mKCMsdcOY1N1yJdv12VcRQI4QThHGKT1
	 HvK/CUFwzwSBZetxWgkEFr+JaJn+U7G1//N79294fNc13tkiSuhoiCWT1zTrvhkVf70WE
	 UYF5bb4khVqYrsuMsAa9PS+beYOitVu4K755R8ZAwhGwjc2bmn5qESNof+hK8vKAlItzU
	 G/t7s/kpd4xcWV1iwYBOrdg//UQ4SoCWAEIXTGXvJEKjESYVZLhsvWQCRpyHP4VExMr35
	 TSYvyoFME3JaP/rKSlFOPgDXu+BEI8K0MDIlGVItDW7jhqIQJh774pvR4bqJO5cBuNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dcemvIzBmf05qhwlL5XBujQYgoZoIyL2CAIRuIHBBEM=;
	b=uZTl6f/hF8JIpF4qCfbXwWJQzmN4K7nXAKljdCG+V6LtRCgWunUnBwGMsrf1/05ZIF7w
	 1HR68XmoR5nViDUcUmCJdmjsfGlwfLIN9TvnZLKkE3dEJGQxeKbFK9y5HO/2WzQxHn6kE
	 FIQi2jaBi/lYrz4u/bgH4/HTh/PDpYl5Mhcky2UQUxbwY6xWR8fUNGitlaORbQs15uplw
	 M+7qZhBwMkHhij7KPrg+rcobB8VgjHE/XGBeF6d1348fw4UauFbM7csDtZc4Axxkm7Uh5
	 CaXU9Yl/h2q9fjkpYvLSzAAq4we3jKRQzOxXTkbFbaGkx/uDIQNK8ZA0FC6K0KqCuhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=presceralabs.ai;
	spf=pass smtp.mailfrom=presceralabs.ai;
	dkim=pass header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=SyLNGJTV;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D81F606A333
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 03:02:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D81F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=SyLNGJTV
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce1d97764b4so215270a12.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 19:02:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=presceralabs.ai; s=google; t=1797908579; x=1798513379; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dcemvIzBmf05qhwlL5XBujQYgoZoIyL2CAIRuIHBBEM=;
        b=SyLNGJTVSC9lhlylrrzUcWdwhfmsAXlJuvzjiVZ5f65shrnTPePXlRA1sv9G31mtGf
         AGQPWtS2EDr3G320UySlEpU89PvkDuQJUmw0uuJJCv0hLmRnVFb0Hj7eqn6WCtVuGoJL
         XZQdPUFLamM+xkBHGnaRMM0LWBwntQSsbuH2x4/TN5d5o20oQYHb4v2I8W2+NjWWnpIo
         GubdmkifBRBt2uN2bNjPYMJ30Hz80n+r1pxXkNwNVAMytVHGWwrQrIHQHMOvVSE1mDug
         vYnPm2nbzM21ZHZlXU0NsWEN9N2nUBAxsw0dxqH/g5yPmlU1pr3Orj7g3hWAoB5sNZi+
         rglg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797908579; x=1798513379;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dcemvIzBmf05qhwlL5XBujQYgoZoIyL2CAIRuIHBBEM=;
        b=kbsaj51w3hy2C1vWLmG9YqVgUgejeeNE6esiOZZVNpuAichKYn386wfbIscLsfcBHR
         S4UaXabjlppY6rHrbFdqjdb0eC4DMNqQ3+8c+yZ7Oxgc3bLvT3QcKQ4gvJ8QZCIRuZIm
         FILu/qbR06OvHqxVKZHprm77ua4qRDgzJVykxN71MaaW8AfUuQvqUapDFKoAxTI9rfze
         RtruhPJ9mmqADS9h2M7wPtVRee2aA+g+EDA/fsQ/CR+jZGKdXgICGLkD/LuS1Ba+6vSq
         yXeppMYmPE0806MdfGYQQRU010US+oqeVpYYeqS9h/W4ZVVnw7R9IF1NSYZQ5YM63IkP
         n49A==
X-Forwarded-Encrypted: i=1; AL+hErG4UVEwSBQsp2MJX84xIDA4fGvx6KbAbBEB2blFTLSzrbBlN/OKpUkktUCnxegcX0u0o2AWMoM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVlHT6Cwl/1iIDhtXdnMn6yyOAL/iTpZporCmaFtgKgVhDqoFQ
	uVyjVJF/fGK3/WZTpKn6GSl0GnA3YvTAQvfYGsuodsq2F+tpAL0VKfgtkSVhtiEcQe0Y
X-Gm-Gg: AZFdTZcKqUdz+PesOyZ+kkRlC6yjbogf5E6xaLFqOiLJyEggtAXuJAQ/rYQxfYX9aND
	PIj76pLiGcSVmnz2FXQdT6YylpO+C5eT6HpPtF6PRda/W1aT6olka5hVodxLQDQZn36TMAbk+uC
	wTaJpOr6hpUxWr78n3WJnpG6iYmqkYaf1Iyh6XiHVAqgi0fwRMRq01eWKrt7Lk+7ujeuTxwps4w
	batkkba+lRrJHvn0OMyDtQADUJPvDkOgHwjn0vqSr17Y+Haej+Z87k/pTzdLqjq0bEpHAbSjbNL
	17llaw4dyn2n3qDZElh7ONjY8GKpXHgI8FWCdIJNLDNZYxdSLRnvAkH2WKsg5cAr9ihXejuznwI
	+141/M2p2c9GRikMSU3XNM7EoX0tnGjL0n9akVmapFoBEFWrQjDb6JI2m+074EmcwqkaPw3kEo3
	QM+IZ9NfyxAxyq82Vniu0yomNF3VS7CMLPPaiPpUE6OFbRwJMjp7r93WEnsprcw5HAGGwh8hmzL
	lEmeohF9uwSiqg+Dhf+pNyGAeh+N+pJDh1lhpTsyMhZ8G2rzG2sCkRTHDOOWAcpuEZsxkiw7KMA
	63Bft2yGP7XSW9gLcw9oNI+lD0FDT2Bfp/6YaSLwQ5jD2n0=
X-Received: by 2002:a05:6a21:4eb2:b0:42e:cbae:8569 with SMTP id adf61e73a8af0-430ddd0b834mr747954637.53.1797908578670;
        Mon, 21 Dec 2026 19:02:58 -0800 (PST)
Received: from sparc01 ([106.51.126.61])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535a5sm7016595a12.18.2026.12.21.19.02.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 19:02:58 -0800 (PST)
From: Piyus Kedia <piyus@presceralabs.ai>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	netdev@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Sabrina Dubroca <sd@queasysnail.net>
Subject: [PATCH net v2] net: fix KASAN out-of-bounds read of alloc_skb_for_msg() headers
Date: Tue, 22 Dec 2026 03:02:52 +0000
Message-ID: <20261222030252.588102-1-piyus@presceralabs.ai>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When a stream message starts in an skb that has a frag_list, such as a
TCP segment reassembled from IP fragments, strparser wraps that skb in
a new empty one from alloc_skb_for_msg().  __copy_skb_header() gives
the wrapper the header offsets of the first skb, but they are offsets
from skb->head, and the wrapper's head does not hold those headers.

espintcp then pulls the message into the wrapper and hands it to
xfrm4_rcv_encap(), so the "IPv4 header" that xfrm finds there is
stream data from the TCP peer.  It is used for the SA lookup, and when
its ihl is larger than the room before skb->data, esp_input_done2()
wraps the transport header and xfrm4_transport_input() calls memmove()
with a length of -65476:

  BUG: KASAN: out-of-bounds in xfrm_input+0x3035/0x4090
  Read of size 18446744073709486140 at addr ff1100004c414d10
   xfrm4_transport_input (net/xfrm/xfrm_input.c:401)
   xfrm_input (net/xfrm/xfrm_input.c:705)
   xfrm4_rcv_encap (net/ipv4/xfrm4_protocol.c:84)
   handle_esp (net/xfrm/espintcp.c:56)
   strp_recv (net/strparser/strparser.c:301)

A user in a user namespace can trigger this over loopback.  Without
KASAN the memmove() overwrites the memory after the skb until it
faults, and the machine goes down.

Copy the first skb's headroom into the wrapper, so that the copied
offsets lead to the same headers, and its mac_len, as __skb_clone()
does; count the new head in the wrapper's truesize.  ESP-in-TCP
messages that start in such an skb are then also decrypted with their
real addresses; today they are dropped.

Fix it here rather than in espintcp, which cannot tell the wrapper from
strparser's usual clone of the first skb.  The other strparser users,
KCM, sockmap and ovpn, do not read these headers; for them the copy is
a small cost, paid only when a message starts in such an skb.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: e27cca96cd68 ("xfrm: add espintcp (RFC 8229)")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@presceralabs.ai>
---
v2: copy mac_len too, which xfrm uses to rebuild the mac header, so IP-TFS
needs no change; add to truesize instead of replacing it (Sashiko review).
v1: https://lore.kernel.org/r/20261217093204.1095823-1-piyus@presceralabs.ai/

Tested with KASAN on net/main 8092f60a2062: our fuzzer's program reported
in 3 of 3 runs before and none of 6 after.  With v1, tunnel-mode and
IP-TFS decap of such a message lost its Ethernet header, and IP-TFS
wrote ETH_P_IP over the inner source address; v2 keeps both intact.
Reproducer available on request.

 net/core/skbuff.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 81d101efb8ce..17be88856a33 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -1642,19 +1642,28 @@ static struct sk_buff *__skb_clone(struct sk_buff *n, struct sk_buff *skb)
  */
 struct sk_buff *alloc_skb_for_msg(struct sk_buff *first)
 {
+	unsigned int headroom = skb_headroom(first);
 	struct sk_buff *n;
 
-	n = alloc_skb(0, GFP_ATOMIC);
+	n = alloc_skb(headroom, GFP_ATOMIC);
 	if (!n)
 		return NULL;
 
+	/* __copy_skb_header() copies the header offsets of @first, which
+	 * point into its headroom.  Copy the headroom as well, so that the
+	 * offsets still lead to its headers.
+	 */
+	skb_reserve(n, headroom);
+	memcpy(n->head, first->head, headroom);
+
 	n->len = first->len;
 	n->data_len = first->len;
-	n->truesize = first->truesize;
+	n->truesize += first->truesize;
 
 	skb_shinfo(n)->frag_list = first;
 
 	__copy_skb_header(n, first);
+	n->mac_len = first->mac_len;
 	n->destructor = NULL;
 
 	return n;
-- 
2.53.0

