Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797042559;
	b=NqmQ61TMwONYjiCbytTv+A7Om3o4ZLlKLrjQoYenGqjmaJdW/cZu1jEjeECv3XYwi6vG
	 Xnm+Y4xJD4bWEw7ma3bVBeWgBscgo0/Vxo1XXfBLjjI1/7Z2I6/2Ox6YdCIePxJ2+V7j0
	 O12Gddfgr6O//Pj5zm9vpnInmwN7/fQNC1x4B7lbLxHcj2ZOqAhRucP1RkFq/yAWvMSJp
	 7rWo2sBFkhTpfoZd9rsGL/tWUnkid3kB0AwhPdI4EqpSnqay35pEyyPnK3iwEj0nsYMQj
	 sqxZKg2nyLkiz+cFl/ghmGpAnIkoaR9CYauxM18gu9GEJFU9haZ/zcFGbEaxKWk5wRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=jT/QrLqSXm2OqYhyzlZN5YWdjGctQIq8ZuSFvfPg15g=;
	b=ziZCwrZn5kG2ypO9j0kdeLyy7CVQKDjAtgGUvS72ceEaGDLkKqhGojDaZAZ++hygVqx5
	 erLqn9RFYhP10aqTfpWlgn6XZYUSOz46cTRHu7KVZOTFveHFxZGu3aOED/o7qt5xQ/zuu
	 FQMVHpxGNpOw7K4cqCyZKqLXAJeI/r316LcZZXw4NyIDk6fH/LItkRb2P3H9V0MPO+jj5
	 vWmLPLpPSf22v9SCqo9S0vROKAxvOVCVWkoDpcASDe0gML7vDcRXCcyPChsnhPJLIVeA+
	 6DboMgoa8C0Wlslk0A02YRZ3YtibLZ0kgireNy9R4fGDtCdPJhar2NcHRNIWsRfdD7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kUB5AgRr;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9EFB606A32D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 02:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9EFB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kUB5AgRr
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce138b2a7c7so1135525a12.2
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 18:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797042558; x=1797647358; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jT/QrLqSXm2OqYhyzlZN5YWdjGctQIq8ZuSFvfPg15g=;
        b=kUB5AgRrnLe1V8Ln9oUGrjnLyBIfc5tGKaWGM+iij4omub4HaeiCAFSfi51X3GumpX
         AsGJd3DB2bRaU7TP/9nbrND1KVK0U8ljdI5H9NJmRJH+lRWsXYZHSfX4FPImwJc0Od30
         Aaap7RPql+XrSJS7gvzYb2I8v9oWej5Q8wVrSfFMzLS/hksXjmmovoCGxAZGdXWuZ4wi
         M9QnZGMrGvqsUGEuI6h3igyZvxnG6zld9W572fdmPZJs04PQYrpztmgptJE7mIW+bB5P
         N0jwb9w1wBWBIfuJxU/OJZ47iHkoDFzEU5oXiRRqzg8JJFFabFs7RqfOi/6pvGDQTB48
         DIag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797042558; x=1797647358;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jT/QrLqSXm2OqYhyzlZN5YWdjGctQIq8ZuSFvfPg15g=;
        b=ZEzhEaH+A9oGaGMG4ZRkLBrO2zm9gKpK3+suz3Xg5/s8mSAlpAy+Loo8AJlLQ8QL4c
         vGsuJxaZldkDerivbAGdkMdh3Sv8tTVtZirtY/3yYS4ZmOSmpriXIt7zp44ROiagv/yg
         +bw4goPzRf7rh1ggLOtOFTA2uEObjEYDU9uTNiJDcaMYjyg2uWZaEQmbBvtUNmg0sa9d
         DbNmLcnvEGUdM5dSwonwZZiKeMTVObVj4BZDyQqCTCTW1x7wVLNhdPz23FNeLz3F40GN
         Ok+ST45WRmjLyQddATuJJMjeAjseHyNh/IWFOeOHRewnLNlLrXxN4s/93KFBon4NtlJj
         P1LA==
X-Gm-Message-State: AB4q+uEF4NyFTd+uGPYiK4fWnsshHjNEqM/uAycZFbmxQx4PazNOcJuu
	wPOhPklAypUP9ET4DIXgF+gWz8vnI+JXUfO3TscO2G9biRp2LV5tgBOLb537HDhjPHei9L13rEe
	3ciBIwyjoTyWIluVZZAkIyi4RQgV5mflrINXA2fEC/ijwpmnV0WAgxIz08884EdLitRnhIMrL04
	kX6YY6KR4iOB/b+xhNnf3iDiWEIaaxg6Y=
X-Received: from pfbbd33.prod.google.com ([2002:a05:6a00:27a1:b0:8df:407f:a7e1])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3fcb:b0:3b7:e5f4:2321
 with SMTP id 98e67ed59e1d1-3b8e06267abmr401561a91.19.1797042558091; Fri, 11
 Dec 2026 18:29:18 -0800 (PST)
Date: Sat, 12 Dec 2026 02:29:08 +0000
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
Message-ID: <c97ca36036d76daa47d4155ba00f9b633ce9b0ce.1797037761.git.tavip@google.com>
Subject: [PATCH net v4 1/9] net: gro: free skb on napi_frags_skb() header pull failure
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

When skb_gro_header_slow() fails to pull the Ethernet header in
napi_frags_skb() (for instance on an unreadable net_iov fragment without
a linear header, or a short/malformed packet), the skb still has its
attached fragments (nr_frags > 0, data_len > 0). Calling napi_reuse_skb()
on this error path caches the dirty skb back onto napi->skb without
releasing or clearing its fragments, leaking attached fragments and
corrupting length metadata for the next napi_get_frags() call. In
addition, napi_gro_frags() passes the resulting NULL skb straight into
trace_napi_gro_frags_entry() and dev_gro_receive(), dereferencing a NULL
pointer.

Free the skb with kfree_skb() in napi_frags_skb() on header-pull failure
so attached fragments are released cleanly with their original recycling
state intact, and return GRO_CONSUMED in napi_gro_frags() when
napi_frags_skb() returns NULL.

This issue was found by code inspection while developing per-socket
devmem RX and reproduced and verified with the accompanying net_test
KUnit tests.

Fixes: f55720680080 ("gro: Fix page ref count for skbs freed normally")
Fixes: 1d11fa696733 ("net-gro: remove GRO_DROP")
Signed-off-by: Octavian Purdila <tavip@google.com>
Reviewed-by: Mina Almasry <almasrymina@google.com>
Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
---
 net/core/gro.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/core/gro.c b/net/core/gro.c
index 1241b23d66efa..fb730017fd3ba 100644
--- a/net/core/gro.c
+++ b/net/core/gro.c
@@ -776,7 +776,7 @@ static struct sk_buff *napi_frags_skb(struct napi_struct *napi)
 		if (unlikely(!eth)) {
 			net_warn_ratelimited("%s: dropping impossible skb from %s\n",
 					     __func__, napi->dev->name);
-			napi_reuse_skb(napi, skb);
+			kfree_skb(skb);
 			return NULL;
 		}
 	} else {
@@ -805,6 +805,9 @@ gro_result_t napi_gro_frags(struct napi_struct *napi)
 	gro_result_t ret;
 	struct sk_buff *skb = napi_frags_skb(napi);
 
+	if (unlikely(!skb))
+		return GRO_CONSUMED;
+
 	trace_napi_gro_frags_entry(skb);
 
 	ret = napi_frags_finish(napi, skb, dev_gro_receive(&napi->gro, skb));
-- 
2.56.1.987.g2ec0ab4260-goog

