Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674129;
	b=SsBLkKjkFClIHC4Pr22cRIM5ZAjyQ4LDcUOMlg42Tf20AzqUMvxAo5TsAASIRPc0Pn1u
	 ByZiAwGppIM8JcX48iSPOm+mllkRZCA+EPMoxCg7QU/AnFdfqHqJFX8/oqdb4DkdAPAbv
	 EmccWnHAJjQh4Um49oNoLY1mmORSoYQL6Xh6BMwID8SV+4RXoNbrPzHnar4gsCZxxGLcR
	 Cl+qkOi+/R7p/933yHvu3cfKPwqyFyMBtHPRzRyVWZruyrmjTYQduQAri176yiRFk1cmI
	 EruRLBd59esJrKTrRljlU39lShGiXJSWivYTRLrfr38hb6rg/x2A1ihD7YwUPLnz/Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=d3kRmuWHSZZcjaLPCX6T04kRv4zOuDKKEslLme0VqCM=;
	b=sp3r1DPW71uRVWvI1LU0zS8DWJhO/yxyoWsunu+4KbJvWv86DC7e5VBOaPoBbBmzAV2y
	 Jj1PrLjz0X/WKpIfQBU9SztYQizRCjyxhHzLyiE2xbGjFKDaWTF/MeutEyz0Y2MhRlx8h
	 hmCMGVpDHzVB7mQwRwgoJK1wgNO2BSoUTHSY17JJjcFyW1skFa83e458hRpoLf50yDnAy
	 FiNIco7XMtgFUX3Jfk8iSM3m3lLn28i2dBwFxaqhJ9pmEZOqIIYBfQIXpHPEfcuM+l290
	 jtUus23mGcGQgftNtqRwOfu49ph8BiaWyo7D4asMm9Eh82qwU7NiyG66gCFJTVRJRuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nJsrIyCx;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6056F606A697
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 20:08:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6056F606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nJsrIyCx
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f053f95aadso38769615ad.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 12:08:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796674129; x=1797278929; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d3kRmuWHSZZcjaLPCX6T04kRv4zOuDKKEslLme0VqCM=;
        b=nJsrIyCxR+4nrbHe1CPJYVzowWuWZG2zX9xDj1JlaGsatMNw3QFPCq4g6bKIw2tmxz
         4NkhAJmDRYWIYhCxU8YqsY5rUW9kc2+wgS4ol4nyUya6ura+KaF44CXSACfTxJLnfq3G
         z/xn3XEBShBwhxnP73xI0HYyqUpQKvRcUHB51YSbcOTDOnLl0ZMWnWEHdf+BzY1XkgvN
         XUJ2DPF3Hk9883GeJ/uqrnFvgfFiBC032fTPY+R36KrSeTM309A4y9E28zJGqcg9I/hu
         PddlJRKtC64457AQDaXpds/F2uK8cbe1RFzO/NhaAB4jk7lBtCab8n32sVVgxwk26PO2
         nWqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674129; x=1797278929;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d3kRmuWHSZZcjaLPCX6T04kRv4zOuDKKEslLme0VqCM=;
        b=mRCyQJ+zreY+RT2WXjEXF8UPOoWqPS1pGp5ZGASMMhpdZzWuI/dIfzlAbVcGD9c7MT
         jm1QMUfLplvCwCf0tXQgbt2lL0y80RYaPkgg80+ev00ujsKQ3TbcD+WdanOqZM/zDaY1
         bIrGtdygRk5O15V7Wi5QeOqPI7GZfqzPNhnpb7psy1pB62doZAxKAvRHFN6ABN1rUeUk
         bOOrakJ2Elbqv5/6iYzQIiMqxgu3t11qjl7RdJwVpw3BYhlgnNTRLwtiJgdRewb7jwRu
         PgMYt/6D2tSCtrGXlnWQVhhHMuwl22yVfH8NO1P0lPY58cJY+sCuI/0Rz2Cd+yamsuIe
         s1bA==
X-Gm-Message-State: AB4q+uE/RxEwI6uWsfGLKXfZdXUGdAVqyJXi3hCy1q3jFw+jmltb/dR6
	aXxDclPmBH1VeALUs+stdY5/yAMG75J1VdsICwbYMV203TAqalcQG+mEkHo9l2YXRvhFEMsPwLO
	Ke86mISv+FSUDjG8CZNG8ZvrcjHA/ljhEGDZesZxDG4oG0LgWpc4ns1rP2J8bpdiYifeqtYT4vz
	BT+saZPzCxfdB3P1hfdi8I9vFEb0MYh14=
X-Received: from plal19.prod.google.com ([2002:a17:903:53:b0:2f0:2206:68e8])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:cece:b0:2ed:379:1592
 with SMTP id d9443c01a7336-2f1ba1a1933mr121690985ad.26.1796674128592; Mon, 07
 Dec 2026 12:08:48 -0800 (PST)
Date: Mon,  7 Dec 2026 20:08:38 +0000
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
Message-ID: <85955fcda28a7cbb8082cde1fc34b73c9ef0c95e.1796673102.git.tavip@google.com>
Subject: [PATCH net v2 2/8] net: gro: reset unreadable and pp_recycle in napi_reuse_skb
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

Reset skb->unreadable and skb->pp_recycle in napi_reuse_skb(). Do not
reuse an skb whose linear head itself is backed by a page_pool page
(for instance via tun IFF_NAPI_FRAGS with generic XDP skb_pp_cow_data()),
as clearing pp_recycle on such an skb would later free its page_pool
head through the buddy allocator instead of recycling it; free it via
consume_skb() instead.

This issue was found by code inspection while developing per-socket
devmem RX and reproduced and verified with the accompanying net_test
KUnit tests.

Fixes: 6a5bcd84e886 ("page_pool: Allow drivers to hint on SKB recycling")
Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
Signed-off-by: Octavian Purdila <tavip@google.com>
---
 net/core/gro.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/net/core/gro.c b/net/core/gro.c
index fb730017fd3ba..1e0df5e1ba45b 100644
--- a/net/core/gro.c
+++ b/net/core/gro.c
@@ -681,7 +681,10 @@ static void napi_reuse_skb(struct napi_struct *napi, struct sk_buff *skb)
 {
 	struct skb_shared_info *shinfo;
 
-	if (unlikely(skb->pfmemalloc)) {
+	if (unlikely(skb->pfmemalloc ||
+		     (IS_ENABLED(CONFIG_PAGE_POOL) && skb->pp_recycle &&
+		      skb->head_frag &&
+		      page_pool_page_is_pp(virt_to_head_page(skb->head))))) {
 		consume_skb(skb);
 		return;
 	}
@@ -697,6 +700,8 @@ static void napi_reuse_skb(struct napi_struct *napi, struct sk_buff *skb)
 
 	skb->encapsulation = 0;
 	skb->ip_summed = CHECKSUM_NONE;
+	skb->unreadable = 0;
+	skb->pp_recycle = 0;
 
 	shinfo = skb_shinfo(skb);
 	shinfo->gso_type = 0;
-- 
2.56.1.987.g2ec0ab4260-goog

