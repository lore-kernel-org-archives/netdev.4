Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674134;
	b=d1CdraImFc8Zjz+kMXQ1JbhMVTTPTVsCNdenNr/EYs59TYFQRaeyjgfLUxsDxhD8RoB6
	 SV85Mxgl9R0PuHGSnXAToxoOhHSTgZ10e7CHtMkYMjR45whhLt9BEM/YXebwKhgbJ6WTy
	 VE9VkuASghAzGQtXZoTx7RVqQW3FN83YeRknjOtYUjXH2l5TniBFyd9vDjQXrueEvreGN
	 AcA6s1wJ7nLzMBlgXwrCJ3C2CmxV8CwHxK3Xxq+bg+aRpGMgSxhsvUe+4Sczmvz9UDEFE
	 e7lfiJcTz4wjDvoidW6bkevdj8Ome9Do7ZIMMcYTrPVlx450Geh5J59eBKMQxbsRk+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=G9a2lO/BhmA8CihiuFGs1H8eEc/EwLN6Kr7xcXkljlo=;
	b=TO73ApYKfm9w1xaJKOd7qBiUfbkXAZxiGnwiRaXNAzoNiYAEhC8rp5g82PcGqJYSkirV
	 IciCa/dj/YS+kkkYo5BQ686wAJwS2VA2v4+Mfi+Avt446eeHfwTvqqpGZ8JZrSH90ePO/
	 Plun6GzyJgBMik+8J7OP/mUztvF0b1BNaFMEUxRn1DgO9EI8a+dLnwMGFAQQze3kj3hLF
	 1rNDD5v5/hlgFE6XN6ZMzf+jdkVXKZy0Cb2ruAe2WmGxEic1XrZGynhyG6eqbHvNvapOB
	 ldxGq2EgzlLxDscaL6w4LR0tW3p9TsjjJ/o5B8fcWw7MzSi+iljb0lR3go/3Oor1ceg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fvj9FGGA;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9630A606A682
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 20:08:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9630A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fvj9FGGA
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-8615cc92488so2521822a34.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 12:08:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796674132; x=1797278932; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G9a2lO/BhmA8CihiuFGs1H8eEc/EwLN6Kr7xcXkljlo=;
        b=fvj9FGGAGSdpwnayZ32Zl95FYpOuZ9PDLfTzQABTa02FRCHG4AeaqjiyRoHk8UXhXm
         Xfzp3T3rnOZfgyUWG0NboLe23/JlkfbmHlNdz0siLEWoztgl/wKszTDhVfg62YwYavQD
         4NxfM2U3jjtgo0+IaNZ34aYLX2Ro4cltbggA3Etuf5r1yUlRlB5zeYdQxOU5OUYaN+gd
         ynylrShO8lZny+81i2A1YJaG1THtbjiJJFP2/qC0BSqOtMvKsgMjnTmJfAVfEJ3fxku7
         jhsbWWUkgX42D/4WWER9PpaMI8eHcRt0DV0QlR0sYNA2RhePUu+vFcNCkAdT2ynxf29K
         /hmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674132; x=1797278932;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G9a2lO/BhmA8CihiuFGs1H8eEc/EwLN6Kr7xcXkljlo=;
        b=nDc2vRGr/osRLNBVNYu3tpjN9UnDFanRbjVu38Nk38Tel5pWVuVM4N/CpWciziPEMz
         xtGHg9Va+kmWwSSdG7NIua2hj5NxQrecv5dNO5POIqXLWNfRkyHwniRt6MZzYYHwHaFA
         SovCA22IhbtC0OJAvV4k+O7KFABPjkPIeZNSLsy03JSrAfqZSFIEQKkWKvvxEFkC95FO
         fWNNp0Qnbjkucy4mi4fXuU0xU5TDpCOn0mbbnV9ngQhLGAi4kgw7gfBi+FLDyCzj9SpM
         Aw5Rnq2RDY1ZPXkIhTTygBzj79FZAWfNATDLawElF41uPAsrHl7FIaph59baCrG4dDmz
         3IXA==
X-Gm-Message-State: APuU4Z/zGRd9mZHYamo2lK5Gae1hsLyO6DDJ4GUxT8th4bBeXV3QTPja
	qQLTDdcQQ3FJqQJQgIRPEIG+da1WAuzIHC06RCqFGh0MSu9uMBKe8MGRY2VHtPvB6bP2Vsx7f47
	deFrhq668cNS46FprqM+uWeLZafHgHscT7gbYYLfyeUbI2vFBH8e0k1PfTiYJmCLIREh7uz2cCW
	UKInyJzedHdRzcy2eNF+HqmbbxzkGSMgk=
X-Received: from otjf5-n1.prod.google.com ([2002:a05:6830:a0c5:10b0:82b:27e4:68be])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6830:3494:b0:862:c089:d895
 with SMTP id 46e09a7af769-863f884f796mr10987264a34.0.1796674132115; Mon, 07
 Dec 2026 12:08:52 -0800 (PST)
Date: Mon,  7 Dec 2026 20:08:40 +0000
In-Reply-To: <cover.1796673102.git.tavip@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796673102.git.tavip@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <fa7f6e2bdd27a01981bcb64eb192c489822e02a5.1796673102.git.tavip@google.com>
Subject: [PATCH net v2 4/8] inet: frag: propagate unreadable flag during
 fragment reassembly
From: Octavian Purdila <tavip@google.com>
To: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: Mina Almasry <almasrymina@google.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Kaiyuan Zhang <kaiyuanz@google.com>, David Ahern <dsahern@kernel.org>, 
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

Similarly, when inet_frag_reasm_prepare() wraps an unreadable first
fragment that already carries a frag_list into a freshly allocated
clone skb, clone->unreadable was left clear.

Propagate fp->unreadable onto head->unreadable in
inet_frag_reasm_finish() when chaining fp onto head->frag_list (after
skb_try_coalesce() declines mismatched readability), and copy
head->unreadable onto the wrapper skb in inet_frag_reasm_prepare().
Unlike rejecting mixed-readability fragments outright, this preserves
fragmented datagrams for consumers such as io_uring zcrx that handle
readable and unreadable fragments individually.

Because head->unreadable can now be set while head's own frags[0] is a
readable page (with the unreadable net_iov living in frag_list), update
validate_xmit_unreadable_skb() to check skb_frag_net_iov() instead of
unconditionally calling netmem_to_net_iov(), and validate any
unreadable frag_list members as well.

This issue was found by code inspection while developing per-socket
devmem RX and reproduced and verified with the accompanying net_test
KUnit tests.

Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
Signed-off-by: Octavian Purdila <tavip@google.com>
---
 net/core/dev.c           | 39 ++++++++++++++++++++++++++++-----------
 net/ipv4/inet_fragment.c |  2 ++
 2 files changed, 30 insertions(+), 11 deletions(-)

diff --git a/net/core/dev.c b/net/core/dev.c
index 3202166848563..9d5ffe3bfe665 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -4168,12 +4168,35 @@ static struct sk_buff *sk_validate_xmit_skb(struct sk_buff *skb,
 	return skb;
 }
 
+static bool skb_devmem_xmit_dev_ok(const struct sk_buff *skb,
+				   const struct net_device *dev)
+{
+	const struct skb_shared_info *shinfo = skb_shinfo(skb);
+	const struct sk_buff *iter;
+
+	if (shinfo->nr_frags > 0) {
+		const struct net_iov *niov =
+			skb_frag_net_iov(&shinfo->frags[0]);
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
@@ -4181,14 +4204,8 @@ static struct sk_buff *validate_xmit_unreadable_skb(struct sk_buff *skb,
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
diff --git a/net/ipv4/inet_fragment.c b/net/ipv4/inet_fragment.c
index f330d0a398233..0614d616569d0 100644
--- a/net/ipv4/inet_fragment.c
+++ b/net/ipv4/inet_fragment.c
@@ -639,6 +639,7 @@ void *inet_frag_reasm_prepare(struct inet_frag_queue *q, struct sk_buff *skb,
 		head->truesize += clone->truesize;
 		clone->csum = 0;
 		clone->ip_summed = head->ip_summed;
+		clone->unreadable = head->unreadable;
 		add_frag_mem_limit(q->fqdir, clone->truesize);
 		skb_shinfo(head)->frag_list = clone;
 		nextp = &clone->next;
@@ -710,6 +711,7 @@ void inet_frag_reasm_finish(struct inet_frag_queue *q, struct sk_buff *head,
 				head->data_len += fp->len;
 				head->len += fp->len;
 				head->truesize += fp->truesize;
+				head->unreadable |= fp->unreadable;
 
 				*nextp = fp;
 				nextp = &fp->next;
-- 
2.56.1.987.g2ec0ab4260-goog

