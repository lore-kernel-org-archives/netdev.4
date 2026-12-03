Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332166;
	b=2r4revRat1TXuLOa04o3HYUK6XRrdV/blDJw3QFAZ97PJGVvH+ifRTVds73aE+3Z1VZ7
	 gC2qJ18rtcdeUCTnjB/GCbpweWs5qJ7CwyN5lRpSu+f6nJvY7Eq/XmE6uohEfNU+1HVNi
	 sXMAsa1H6RzU1DKsxPZU1me7WNcVEUbYq/Ta7wMFJADgXG+2ompEGptI8bxG3/achl0Hy
	 /5gfyPz/ns4qclWo85uLPg8Oe6tj5wSBS8spdoBCFt7rQEvHBMi//eWvXyUT7VXKXPUag
	 rIjHBkBkXPAfTLLRDgp9lHy3tC7QVPgSpesO/UAJ7nkgFYQG+UQtgkYXjDLYlwRdPRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=bgL6T2sZSBN21wsA0pkM5mC9nSHyWYB5LTL7c8SvflE=;
	b=pvvuHcfQBppQ7zcxRq9JvoYCiC4YJAyEMRd/kvUr8eq7A8mPIoP3m2lb1B5cGKODha/L
	 yRo6247+uVTaUJ9S2zXKE/SmCkR1GngolVHn5nQMzCnS+pj8Ed9qUbN1UPs4ZTa4tOyYF
	 hIwJNSF4/S9if5gbmMsL51viXI6EY5b2KsR3437GzS3ckKIfXtOz7lD1KBJQS+qqQnnRR
	 opSdrSpa/wiApBQQ+hfSu3K03IPtG3lwAmm3ppTHDjkEt2a2zptU1gdTVf/cDFVuwCAeu
	 Cqyk/G0R2Qd8Ti0MfSAEj0CXU7qV7dpEj4dtP+RgR5uhL7fju9m5I4hT30lemKkY85g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ELxhwGAD;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD2F606A6B6
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 21:09:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CD2F606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ELxhwGAD
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f09a37f41dso2860715ad.3
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 13:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796332166; x=1796936966; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bgL6T2sZSBN21wsA0pkM5mC9nSHyWYB5LTL7c8SvflE=;
        b=ELxhwGADHqUtK7KFzCD49HiGNt+VEmA0+aP3bvv431ORQOeAk1kWiBFOZGquVCQNQw
         cP9i0DMGtoMCW9D1Ag/5oiwPh1iKXB/NAMh6/6p3y9wE5TKjKQYTI17MVx85/hMJ2Igp
         iZsJJ2Gc3KhFEwEa838bIlNecVkFWx1022++UJcwIaPZVlygK3MC3hP9ZiLvRZabYMGH
         gIANFqgdvJri9KmGYkjUAbFLrmG8JB/cjTG5MFiHCdnKfYvCTrhY5EFHWSteiNL1fsGB
         BukMw2xRATqzNo32NVdvLvIuXlAn4UATMRaz3LwAAgIB4Hjwem/VneKrchlZWdCdiM/q
         apGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796332166; x=1796936966;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bgL6T2sZSBN21wsA0pkM5mC9nSHyWYB5LTL7c8SvflE=;
        b=0t4hLoKt9hBQQgXWyq5yRZz0iA2Ym/kU5h142VnoEc2Eg5LpRqWxAP45kQWyDkj4SH
         xkOl12Eg+Er/TOL7YX1hsuXFkP1SzNx9YHLvOaplT7AzIJDaxgiKShiF3G/u3FUBG8Yd
         405cesI7tMz/8vzxnMvvlQ+TCYusahlkfCg/0Ml7d7z7hHIOy1fOwT4C5zPBHsnZnTeX
         517j/Vuwk1sxB2AFnRS9utBjyGzWuJ8+qXim+sxVdlb8HzrGAraA/rlQwRQO7r6H0u/B
         qL+rH9jZJfqH5m5MFamp/mC6IgD3gAabhoVXMrMMzqFNObA7ZhmsJaamxmUqlGTcDCXS
         B/hw==
X-Gm-Message-State: APuU4Z+Y4dxdeC8sv7OypI3aBTezWyt6IIZcHIV15j0TDdsLzUX8E9gb
	XiCR5M3T2T0S7GuAdyQhufzZB00JLkwa2vm61nleaJKWWfZaExJ8eyjeZApZIpX03fxtpaEjl4o
	VpOpQYQuua2XTHMbglgJVknVhDCFB6SfR0mkgp5cCEhtbNnnyJP8aqtqQltSSHzhaQuzsu2ZlHI
	ewRg4ZzbVRSTMVmU1DO+HLYeytJcCxn5I=
X-Received: from plgx11.prod.google.com ([2002:a17:902:ec8b:b0:2ea:775e:19b7])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:4b03:b0:2ed:ebc:460f
 with SMTP id d9443c01a7336-2f03f2118f0mr473892685ad.33.1796332165420; Thu, 03
 Dec 2026 13:09:25 -0800 (PST)
Date: Thu,  3 Dec 2026 21:09:15 +0000
In-Reply-To: <cover.1796329894.git.tavip@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796329894.git.tavip@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <ca7838ea6e679590625fe463804e046b9bbe0244.1796329894.git.tavip@google.com>
Subject: [PATCH net 05/10] tls: reject unreadable skbs in tls_strp
From: Octavian Purdila <tavip@google.com>
To: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki <jakub@cloudflare.com>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina Dubroca <sd@queasysnail.net>, 
	Shuah Khan <shuah@kernel.org>, Mina Almasry <almasrymina@google.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Matteo Croce <mcroce@microsoft.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Software kTLS receive parses and decrypts TLS records on the CPU,
assuming queued fragments are readable struct pages. If TLS_RX is
configured on a socket with unreadable net_iov data in its receive queue
(or receiving from a devmem RX queue), tls_strp either anchors unreadable
skbs for CPU decryption or triggers warnings and advances skb lengths
over uninitialized memory when skb_copy_bits() fails.

Reject unreadable skbs in tls_strp queue validation and abort stream
parsing cleanly with -EFAULT if unreadable fragments are encountered.

This issue was found by code inspection while developing per-socket
devmem RX and reproduced and verified with the accompanying devmem.py
selftests.

Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
Assisted-by: LLM
Signed-off-by: Octavian Purdila <tavip@google.com>
---
 net/tls/tls_strp.c | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/net/tls/tls_strp.c b/net/tls/tls_strp.c
index 53d3256d0114a..a9e49384a1692 100644
--- a/net/tls/tls_strp.c
+++ b/net/tls/tls_strp.c
@@ -45,6 +45,11 @@ tls_strp_skb_copy(struct tls_strparser *strp, struct sk_buff *in_skb,
 	struct sk_buff *skb;
 	int i, err;
 
+	if (unlikely(!skb_frags_readable(in_skb))) {
+		tls_strp_abort_strp(strp, -EFAULT);
+		return NULL;
+	}
+
 	skb = alloc_skb_with_frags(0, len, TLS_PAGE_ORDER,
 				   &err, strp->sk->sk_allocation);
 	if (!skb)
@@ -53,9 +58,13 @@ tls_strp_skb_copy(struct tls_strparser *strp, struct sk_buff *in_skb,
 	for (i = 0; i < skb_shinfo(skb)->nr_frags; i++) {
 		skb_frag_t *frag = &skb_shinfo(skb)->frags[i];
 
-		WARN_ON_ONCE(skb_copy_bits(in_skb, offset,
+		if (unlikely(skb_copy_bits(in_skb, offset,
 					   skb_frag_address(frag),
-					   skb_frag_size(frag)));
+					   skb_frag_size(frag)))) {
+			kfree_skb(skb);
+			tls_strp_abort_strp(strp, -EFAULT);
+			return NULL;
+		}
 		offset += skb_frag_size(frag);
 	}
 
@@ -349,6 +358,12 @@ static int tls_strp_copyin(read_descriptor_t *desc, struct sk_buff *in_skb,
 	if (strp->msg_ready)
 		return 0;
 
+	if (unlikely(!skb_frags_readable(in_skb))) {
+		tls_strp_abort_strp(strp, -EFAULT);
+		desc->error = -EFAULT;
+		return 0;
+	}
+
 	skb = strp->anchor;
 	if (!skb->len)
 		skb_copy_decrypted(skb, in_skb);
@@ -438,6 +453,8 @@ static bool tls_strp_check_queue_ok(struct tls_strparser *strp,
 	u32 seq;
 
 	first = skb_shinfo(strp->anchor)->frag_list;
+	if (unlikely(!skb_frags_readable(first)))
+		return false;
 	skb = first;
 	seq = TCP_SKB_CB(first)->seq;
 
@@ -449,6 +466,9 @@ static bool tls_strp_check_queue_ok(struct tls_strparser *strp,
 		remaining -= skb->len;
 		skb = skb->next;
 
+		if (unlikely(!skb_frags_readable(skb)))
+			return false;
+
 		if (TCP_SKB_CB(skb)->seq != seq)
 			return false;
 		if (skb_cmp_decrypted(first, skb))
-- 
2.56.1.915.g69d5ec7298-goog

