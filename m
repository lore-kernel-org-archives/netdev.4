Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797042562;
	b=mZ0lXEsl91CD7nFU4ZKpLhnsHWg/DH+nJYsFkAGU2rqWAubfA4OnfxqI5BWWShR0DT4V
	 tFdEorXmC8Ic+hO39amRnGOPO+/XH2ODSZWkf+oXymKV3o+ZGJ8lOXfT3RKnDrXRZwkuG
	 uclQCjlepTK1adwS2eOCOj3/wxU4qdfNXlpswYX0xcEwVPG3tEsSBNOdFBbDFVPlxmfka
	 NJi8F35EVfMZqpLa8Np59vR7F0uDxT5Aj0iUGlcQ5eesbOZ2STUMPlod+3Cm3F6Hq1fJH
	 0TmNqtfXvYonNWFm60TOw1XtX1Lg+Q1u5+2FTQDlYT1n3Vdlj1QKoC0XNqr1yRls1TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Tm09ey57EAEc67bkiszzjHZCbrpOtwgdvakl1mNwZ9U=;
	b=qIs5pr/MRYAuU3jYqIrq0gEg9U5Q7xmw1JE8L/iK2KPo2AkX/53J7WvWg3xjL8aLSSdX
	 5r/I54LFMZsqpfuNYSn12uHyMzUMT1JnThI68VLXw3Ah9GpkLApRcfnkOiuINv+He1utv
	 HyAcYcg5lB1JdldJs+rU55rAcamjf3/yzYz8V6iO77qyj54PpNd1knS14XEvQfEPw5NoT
	 e2lbYHKgob8x2EAbQjP9RRto/9Tnj+j+oneklr1Sb/h3S5Dp+7k5OQsiYRm7H7mFlcyi+
	 fSwkcmWagdOlm0emo2tcgdNkC5BIBYWzq2CGEQ/RFP+ofDsVt1L+h8P+UBhVEzdFtww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iOJsEBCf;
	arc=none smtp.remote-ip=209.85.210.200
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD077606A6B1
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 02:29:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD077606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iOJsEBCf
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e2273d58baso986819b3a.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 18:29:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797042561; x=1797647361; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tm09ey57EAEc67bkiszzjHZCbrpOtwgdvakl1mNwZ9U=;
        b=iOJsEBCfHZkKS4jpHq66vi+rwGIZw86xjAgz5ZIHb9t47eWxfHwLfuLHNXHTDJUKLY
         lT/LtCpd2peW9CL0+8fDYP/3k4lAVWh1lpISpMGKVxsrSaoc/p90LJX2HTwJlTnN24rM
         FdxyvTFFJshtFtLRhL4285R/9tT+aXyk6Hb/OElItwYGng7azMTy377abqfcLgV8EmD4
         u9Hywmrp/FxFYj5fSekB0LADGay4bfwL/bQ+9XO1t1/3qN7Djt5jywtsP6DxuVEJF3I+
         KVR9gk1baR5hdRJoLFckIUHwUrz3eardcoJbt2MsjXMYb/8/Bh7SLUkE9eT2/+Av7yP6
         ZTgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797042561; x=1797647361;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tm09ey57EAEc67bkiszzjHZCbrpOtwgdvakl1mNwZ9U=;
        b=kwvtfv1AVCIngwjX/h6mo5LO1BOh0SQugyH8iCZpIcUZVdsJet+vspRi/bSBXl7oI+
         G81G78t3GKlie1bM6txjg2XMC8owtSY97vuqUMrBo8G7gDjgwIpXyuTqD+Urqie1QOfr
         C02BTi3P83bnyxnhYOetRSbJipxhRswiKlWFmTd/2gdv8afKnMt+LpgvGykfpRYO8I57
         /CaBaWgxvDF/i7bFDPjv0kxxC5vc8lclSFqkQ7kdF6v3JRrAe9mjqAOfgKGu/PTwTfhS
         J7093qj4AHsjwsHa0fHGX+wLz2DdpfFBjci98g0fHskhsOO26iplZMVcR8pUdwaaBpSD
         5Olg==
X-Gm-Message-State: AB4q+uFrjSei+u4sjY8DSrvgIfPPx9TrDytgTExp3ik4iAgmooksT5Eq
	MEGQOqDhQWu1J+fsgiIFhzCERUhv3qhdCwEi7pTM1r/aJDtr8gJD6hrCRkMnGC0mcHlVIM+OuVl
	vbMevHaHqp5HOkR+9PR2w6LshwKU9RfAC6K1UrWZ33Pba+d7b/aW2/eS7sNxjVWnh+ByWAhS09n
	G6pTLFfGQ86JU1JIEQvVQ+RILFl7jrTCg=
X-Received: from plkn9.prod.google.com ([2002:a17:902:6a89:b0:2f1:456d:641d])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:8cc:b0:2e8:422e:19c5
 with SMTP id d9443c01a7336-2f49f55a4a9mr3478585ad.55.1797042560827; Fri, 11
 Dec 2026 18:29:20 -0800 (PST)
Date: Sat, 12 Dec 2026 02:29:12 +0000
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
Message-ID: <e8ff684b9f20497e40363fd4cdb2bb0c454608a0.1797037761.git.tavip@google.com>
Subject: [PATCH net v4 5/9] ipv4, ipv6: reject unreadable skbs in
 ip_frag_next() and ip6_frag_next()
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

The IPv4 and IPv6 slow-path fragmentation helpers ip_frag_next() and
ip6_frag_next() copy payload bytes into newly allocated fragments with
skb_copy_bits() and call BUG() / BUG_ON() on any non-zero return.

When an unreadable net_iov skb from a devmem or io_uring zcrx RX queue
enters slow-path fragmentation -- for example an unfragmented DF=0
datagram forwarded onto an egress device with a smaller MTU, or a
reassembled datagram whose geometry or cloned state bypasses the
frag_list fast path -- skb_copy_bits() returns -EFAULT and immediately
panics the kernel in softirq.

Check skb_frags_readable(skb) at the start of ip_frag_next() and
ip6_frag_next() before allocating or emitting any fragments, returning
ERR_PTR(-EFAULT). All callers (ip_do_fragment(), ip6_fragment(),
nf_br_ip_fragment(), and br_ip6_fragment()) already check IS_ERR() on
the returned skb and cleanly free the datagram.

This issue was flagged during automated review (Sashiko), reproduced
end-to-end on unmodified net using fbnic_qemu with ncdevmem by
forwarding a DF=0 TCP packet onto a 576-byte MTU egress interface
(kernel BUG at net/ipv4/ip_output.c:725), and verified with the
accompanying net_test KUnit tests.

Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
Signed-off-by: Octavian Purdila <tavip@google.com>
---
 net/ipv4/ip_output.c  | 3 +++
 net/ipv6/ip6_output.c | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/net/ipv4/ip_output.c b/net/ipv4/ip_output.c
index 94a40e7ed534e..b7a3eb80f7d68 100644
--- a/net/ipv4/ip_output.c
+++ b/net/ipv4/ip_output.c
@@ -680,6 +680,9 @@ struct sk_buff *ip_frag_next(struct sk_buff *skb, struct ip_frag_state *state)
 	struct sk_buff *skb2;
 	struct iphdr *iph;
 
+	if (unlikely(!skb_frags_readable(skb)))
+		return ERR_PTR(-EFAULT);
+
 	/* IF: it doesn't fit, use 'mtu' - the data space left */
 	if (len > state->mtu)
 		len = state->mtu;
diff --git a/net/ipv6/ip6_output.c b/net/ipv6/ip6_output.c
index 55aacec894bdc..be2ef5f4d16e8 100644
--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -818,6 +818,9 @@ struct sk_buff *ip6_frag_next(struct sk_buff *skb, struct ip6_frag_state *state)
 	struct frag_hdr *fh;
 	unsigned int len;
 
+	if (unlikely(!skb_frags_readable(skb)))
+		return ERR_PTR(-EFAULT);
+
 	len = state->left;
 	/* IF: it doesn't fit, use 'mtu' - the data space left */
 	if (len > state->mtu)
-- 
2.56.1.987.g2ec0ab4260-goog

