Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785627;
	b=v6lE/Gvuw4CGHSptIyLJmtYeSf2O89J/YTofZUA0hsjhYztpCP9ECgyuLlYVY0twDMCH
	 Jw6CVBDW/KXVDkQ1XP1kMwvN0xoUcQFu574mvJKJxN7Nfi7ySFlAb4WFM7NJg56vDh0zj
	 J7KUAkTRF9lbzznypFurSP43l9BnIWnG3Xd7Kb5hPrnbU13AXvHkUQleA9q6k2poRsdpP
	 SOQKwgc4rCYnYr3Dix0RDAj4MIABH4YOyjh/sgccJptJ7T2mJIMRDZ80b4dnLD7BWpy/M
	 pQHrduTKR7WPvxerOEs4CgERd+EuRqkA42VHT+F0Q2CnYxHjxjgjZTbwLVb2mWQdE9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=0dWlEBYUHU8YutJ2/2RWzothnhck5WWXYg7FvTKOzVU=;
	b=CfjxJsas+eKhlnVOso4x1XiuVtWYmc6J6kiu/nxEDTN/jK4SdjFBk9Y9oBdidQ0h7zm5
	 ZLKPUBMM6AKkctTgb4I2AScoART9B0hE6b/gOHSElwwRR4Rp/UxLlxreBzST0oKzX/01J
	 t7PtyzerV/ElgzmaI9LjblbrzDAjoJbqtFO9cQxCHOjR7O3YNsJbIsKuU2itF7IdHByTP
	 IK9Seznwy3sLdMI1zXpAVixyPgmUqdcAAW551aeD7zM+4Azet5MwgJYBe/DalZt0xggyN
	 31kvZM/UUsYnYYc9RdQtqCNPVnlPuYsdZe1UUw0yauT5koWnDk1FlSCNDn8F16A6j6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gAf6L5QH;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 962C1606A33A
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 962C1606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gAf6L5QH
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd0cf3b1c70so258044a12.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 19:07:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796785626; x=1797390426; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0dWlEBYUHU8YutJ2/2RWzothnhck5WWXYg7FvTKOzVU=;
        b=gAf6L5QHB1Bjr5CA2M528/aivFzSeepuHddRMGAnpPZyEOe6Z5zdpJKbqJzNuj+dcw
         4G8eLO426BOED1YF9Ug+BI2aCRMpExDns66OOAI9gPV1Clar57bVFWSIESkhHLsLX1CJ
         +Atds/oUjAtBhmu7APqnuxAcQLhVjZY3bzAzjIf+97vyC+cSQxuLrUzJQqOLhHuRVmN/
         wQ8U3QpgST38XTEMQ2niYGXndMrNTLNOj7SGmIyVoxy3iT3TcbtnNRVuaequ45Db/Ebj
         SjPI/b4CtIUZei6TiWFIsVRSCHzl0TMexM6LQwTCgme3+omYESx8B9uAuPgGuQaj+Xqp
         TxwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785626; x=1797390426;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0dWlEBYUHU8YutJ2/2RWzothnhck5WWXYg7FvTKOzVU=;
        b=jkwvwy5+AdOxEUsa5q+XWuSLH3N5Om2XzXaUgYrfZuMvzLgfU75zeyfVf/ZMWOHGbb
         al1qQoNoKR6cow9M5G1cg5sLNsdbrwaqkJ/qPiIAgxGEl01CvP2YVquiPWNmz1LgqSMx
         g8zEs6mMWDKRg86rh7AKsKcNrYuRPlmZwy+EluAb8LTgdESrHtsAlXzVyNZG6ubEpXu1
         9oPy94tq9iQam331o8Nr++2HKXS+0/x2BHGM7POXIsCyP6HQ2lH+PKo3EJThVufem+p/
         ZFnn1F9bxN4Z9mmay7heS2kirK8HOe1v0gNM4V6evhv+ZzhO82d7mY8MXdhAzRmYspgn
         MD8A==
X-Gm-Message-State: APuU4Z+O0GeRGFbk4Zzw0PbC9y93q2h1PEhb3oU0RhRxAiKxEIusaMd+
	2lv3PgqrB9XDZW9xKJus+NpIwwV0YtviZ6rP+TeunssDMFb94/jxaW4/UbzyfCYrSP5iWgmvb6V
	yvv8Yrqdkv9od+rU/0ujNSf/BiEiKLi6JEaJjPQE6kf2jfa1OdoLco3h4/NYzGj05LFipKTS4dd
	H/8YKStVSxkMtNmdQEV81AwLz81Eu6sEE=
X-Received: from pgbn13.prod.google.com ([2002:a63:590d:0:b0:cde:bc05:128e])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a21:a98:b0:3fb:5869:81e9
 with SMTP id adf61e73a8af0-41c5b6cff06mr1568721637.27.1796785625708; Tue, 08
 Dec 2026 19:07:05 -0800 (PST)
Date: Wed,  9 Dec 2026 03:06:57 +0000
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
Message-ID: <cd72ed5131e75918d1c86c6deed85e7bbdf1de2f.1796769075.git.tavip@google.com>
Subject: [PATCH net v3 2/8] net: gro: reset unreadable and pp_recycle in napi_reuse_skb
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
clear skb->unreadable or skb->pp_recycle. When an unreadable or
page_pool-backed skb is cached and later reused for a readable or
non-page_pool packet (for instance on a shared NAPI instance or a driver
mixing readable and unreadable descriptors on the same NAPI), leaving
those flags set leaks stale state onto subsequent packets, corrupting
readability checks and causing skb_gro_receive() to refuse GRO merges
due to mismatched flags.

Reset skb->unreadable and skb->pp_recycle in napi_reuse_skb(). Also free
skbs with skb->head_frag set via consume_skb() instead of caching them
on napi->skb: napi_get_frags() always allocates slab-backed heads
(enforced by napi_get_frags_check()), and skb_free_head() only recycles
skb->head into a page_pool when skb->head_frag is set (for instance via
tun IFF_NAPI_FRAGS with generic XDP skb_pp_cow_data()), so rejecting
skb->head_frag protects page_pool-backed linear heads from being freed
through the buddy allocator after clearing pp_recycle without an extra
page_pool lookup.

This issue was found by code inspection while developing per-socket
devmem RX and reproduced and verified with the accompanying net_test
KUnit tests.

Fixes: 6a5bcd84e886 ("page_pool: Allow drivers to hint on SKB recycling")
Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
Signed-off-by: Octavian Purdila <tavip@google.com>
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

