Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712099;
	b=x5SLta7lb4JqoTwj9rN0Bf1pHIuOiNFsbOlOw8oU8JelVB8oUPRvTAvrSqb9Q6IIfSyn
	 csnrjCzqmX7DZSng/e3EsVAcv+1fT62ypjPFARTdPcKWfNBgN8YWTvaybse9P6hpG3w/u
	 Kvv4wBP6z11UserQGg5O0s/g9YbGvHpwdy2wezCFWr9z2cl2rBqcSSWMyF0IqpGf6NinJ
	 L+kfn9s1TiBBXOd/52LILpxdmUqkm81EG0iZVHV14hqr6khF086g5zYWWlFmXvrVAwekm
	 Rxx5WfvMcs0bGQfeJ6qXE3Qx7tpenBg5idzjV06cPxiw7KigSdfUeUMvVFj5ONhBCfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712099;
	h=DMARC-Filter:DKIM-Signature:From:Date:Mime-Version:Content-Type:To:
	 Cc:X-Lms-Return-Path:X-Original-From:References:Subject:Message-Id:
	 In-Reply-To:X-Mailer:Content-Transfer-Encoding;
	bh=74/qOwZWC5WGRVGwp3tqjNLd4knWpJEbsKke1v1QqBg=;
	b=2YwusSOyW75nWMqwRlVoUkyxQw1JwNghwy+s44u+pipMfP7/5pkdRJl5/nMgvvlZhell
	 VHgi5EJ9f1kZRkfI2JXkPtWxeaO835D65Vqmju082z+WRA083YRkRQ+QQIBcHXw/d21a2
	 QiU0OmAAwxBxF6ToY/aJXrWoUxinRXvVCyU2jFMW/44jMfGOYEUGwzXfhV2YVlcEd8DTz
	 fxzyHhTH15yVd8QEVUpcOFkyxbEpoz6wHkYwV+++uwmvQFRYc84E33ktarSfI4k78Xd6Q
	 ZxAjxVWwVQQUM8E5rzpQSmk3/TM0L8MhAcsIfoTa+tWlkIInocfMgsSRwkWaer6KwSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=bIPvPe9f;
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94045606A32F
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 06:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94045606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=bIPvPe9f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796712087; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=74/qOwZWC5WGRVGwp3tqjNLd4knWpJEbsKke1v1QqBg=;
 b=bIPvPe9fhxVWgrLr2jvOEKW07zC6tlGzNHEGNz96vzek6zgwKeyrC86q+1ddf/+qdz7mWL
 x8ZETFhbBA/jpvXog6oKUH5SCtl36ya2B/+WReHYOn4LYsAsZ5j4PcNU7HD905At7PRUun
 Z31U38PFsqBwEKENdCYpb15GDGUK2qkIdyc9GHRt648jgai4mqsWd9tUJ8WK3Dw/6M20u7
 FK0z82aJd0n2QUeI65AC1+IL9t8icbTc1ckdt5bpJXiH1Y5VXCFVx1+4MDCIjo8NIdtHyd
 a8wsLZbqEOV0rwP8m0Alb4lG3HPG4w1mfVm+yEGzJZFNzjqU/dG0ZGxg2iYkmw==
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
Date: Tue,  8 Dec 2026 14:40:39 +0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
To: <netdev@vger.kernel.org>
Cc: "Willem de Bruijn" <willemb@google.com>, 
	"Jason Wang" <jasowangio@gmail.com>, 
	"Andrew Lunn" <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, 
	"Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, 
	"Paolo Abeni" <pabeni@redhat.com>, "Simon Horman" <horms@kernel.org>, 
	"Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>, 
	"Narcisa Vasile" <narcisav.kernel@gmail.com>, 
	<linux-kernel@vger.kernel.org>
X-Lms-Return-Path: <lba+26b17a694+c7466d+vger.kernel.org+zhaogongyi@bytedance.com>
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>
References: <20261208064041.21819-1-zhaogongyi@bytedance.com>
Subject: [PATCH net v2 1/3] tun: reject oversized skb head allocations
Message-Id: <20261208064041.21819-2-zhaogongyi@bytedance.com>
In-Reply-To: <20261208064041.21819-1-zhaogongyi@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Transfer-Encoding: 7bit

tun_alloc_skb() moves payload beyond the page-fragment capacity into
the linear head without checking the resulting allocation size.
If the head exceeds KMALLOC_MAX_SIZE, kmalloc_reserve() retries
without __GFP_NOWARN for tasks eligible for pfmemalloc reserves. This
can trigger a warning and panic when panic_on_warn is enabled:

  WARNING: mm/slub.c:5459 at ___kmalloc_large_node+0x111/0x140
  Call Trace:
   kmalloc_reserve
   __alloc_skb
   alloc_skb_with_frags
   sock_alloc_send_pskb
   tun_get_user
   tun_chr_write_iter

Reject requests whose aligned head, including headroom and
skb_shared_info, exceeds KMALLOC_MAX_SIZE with -EMSGSIZE before
allocation.

Fixes: ce7c7fef1473 ("net: tun: change tun_alloc_skb() to allow bigger paged allocations")
Link: https://lore.kernel.org/netdev/20261108180953.67715-1-yanhaishuang@cmss.chinamobile.com/
Cc: stable@vger.kernel.org
Cc: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: Narcisa Vasile <narcisav.kernel@gmail.com>
Signed-off-by: Zhao Gongyi <zhaogongyi@bytedance.com>
---
 drivers/net/tun.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index 95bda80bed255487c58bf40574b9a70910c9ac90..fa2780424e32af3afad823ac29a9a0854b9b1322 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -1570,6 +1570,9 @@ static struct sk_buff *tun_alloc_skb(struct tun_file *tfile,
 
 	if (len - linear > MAX_SKB_FRAGS * (PAGE_SIZE << PAGE_ALLOC_COSTLY_ORDER))
 		linear = len - MAX_SKB_FRAGS * (PAGE_SIZE << PAGE_ALLOC_COSTLY_ORDER);
+	if (unlikely(SKB_HEAD_ALIGN(prepad + linear) > KMALLOC_MAX_SIZE))
+		return ERR_PTR(-EMSGSIZE);
+
 	skb = sock_alloc_send_pskb(sk, prepad + linear, len - linear, noblock,
 				   &err, PAGE_ALLOC_COSTLY_ORDER);
 	if (!skb)
-- 
2.39.5 (Apple Git-154)
