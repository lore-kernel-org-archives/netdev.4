Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785626;
	b=gxbgegm+Je+N5b5+uqewYxSFow6F/CKB9Hrrz3aG+j4S49+TTtYkJdHNHlwsWaUDoXST
	 sG2doJLzImS+Cnyxt8UlFh94wkMBModoLDBhyHoAa4pRaO8v85LzzaLWWAxDtKqmGkPSm
	 LPbkmxGuZwhxfGjaAuJ/4eZeU1j9aYcnki7OYww9mmd9YXWffxPFNKbcdiIaTzCticie9
	 vV7tZ29S9WXMnkTrwj6wkiEZ2D9SeihqCtj7AptH7QjAnXXB8mOOrHTNkW09YkdSe4NMN
	 x9H8MEg4fGAgkSpUImqhFIP4OVEmbmoCyWSy+rnMJgO2ST4AVgINSyNooDx1zaOGoXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=jT/QrLqSXm2OqYhyzlZN5YWdjGctQIq8ZuSFvfPg15g=;
	b=VEGjuAR7D1k9KiaKpjupC7HbahzrzGOYcmnU+sVspAVBSVI6TQNsU3F/dVsAqxaRd980
	 BLA76jL8XyM19o6Oou+WXSjSksJKhuMwJpSZYVAsJnk7CymHEVWTN9EaLSsXy/6oZZSS7
	 dObEmu8n9+5sBDb5RPQp8gaynz47JGZj/L2hIRIaMnNjCXGrswgjpUapXsAP5zO6uK9Qx
	 9wMIYKxuY/he0YCBDDz4ypSJXcAzKa80r1+mvglc6ClDhStX95u0bl2GjDJZ+0r6NWREi
	 mmT8Y5bwG/0fZp+pgKL4B4TypHXQzb2WBnjKvIP/5x5sok4MGzBYoteo3B0OI/WTUoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V9q9+vA3;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC3F606A334
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AC3F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V9q9+vA3
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso473199a91.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 19:07:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796785626; x=1797390426; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jT/QrLqSXm2OqYhyzlZN5YWdjGctQIq8ZuSFvfPg15g=;
        b=V9q9+vA3aCGfjTItVWqMOEXjPnD8JCmSoUSt4Rki+bre2zPFXE/4T2RyVPi7HH2spq
         so+HHsi+gUS+XN2kIHhbiI91+oBkfII55Gg/v8JTxQQq4IS6Iz0lIwIm81zNUK3WnGqL
         7fSDeWWT4e6QZbSJgAZlHfdAmanFcEeeecfn+Dx1TAYNqXk5hrHGRaUCD5ZnVpM8Xzvn
         JJ1BBEvDgPirf7kl5YOeaQRhuN3xXJut5w2ejNLZbyvxTpEw0crHZDi+GQHKmaz7Wuq9
         tHBgrsHLikrPJnAQsyD/h2LWgnNtkSGWaZKYF38Y+LCYpI/Q2QZ5e73WF6OZiibU4JaW
         1JIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785626; x=1797390426;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jT/QrLqSXm2OqYhyzlZN5YWdjGctQIq8ZuSFvfPg15g=;
        b=qtsEUTJpVOje3QI6wnhMMFM+vaKxkTJDcUvSKPETifFKtfHMiewUcAr6AksCNHOyxR
         PGGLTwtUOFKpJv3mCayIeNE3COvft79pbY0Lg/+FVYHFF8N6VRlrqdls/9gb81v3wqxT
         JPksHfP4GK4XU5xhP2R6P31eU8AhkydyVOzYadDhavjtl3vlZIz7B35fByxajDjLW0yU
         udTEM7DUxN6yB+6HPN7xy2LsaSCbqEy0KqBOWYFMWZefDIuF7pVcHH2j+Pv6r68p9fV4
         T0sv5JQRZuqa7TPFnUFtJr4aSxg4lqRr3Gv6l1fABsvP59zXDRa5hP3Ru0rhDj5S/DsR
         eUjg==
X-Gm-Message-State: AB4q+uFUWK5vXbJ09pXE5KF+lca+8FEGd6UbinrWqy4d9og7hCCmyMPA
	Eod161n1MXnI/uDDUQ70VMpcu+0yHLM2LcIwlt8p9CRHM/f3JEFMYPszInOt7d63uU3DPS0PQZi
	sJBOZfq0i56Onzfj8T6Nf3o3HH5qYwgid1qJ6ANDk4p9gLTvTuPx8hm4CVKkY4VtF7h5Jxh2BOA
	48EOvDPGrYfxi1cUjmYAF7U+JIpxXZMnM=
X-Received: from pgil7-n2.prod.google.com ([2002:a05:6a02:8587:20b0:ce1:68cc:1a06])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4b83:b0:3b3:b36e:8c40
 with SMTP id 98e67ed59e1d1-3b86f38ca92mr1788162a91.62.1796785625015; Tue, 08
 Dec 2026 19:07:05 -0800 (PST)
Date: Wed,  9 Dec 2026 03:06:56 +0000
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
Message-ID: <93c980a80fcfc2bbfc445b8551488e3a9a3ea357.1796769075.git.tavip@google.com>
Subject: [PATCH net v3 1/8] net: gro: free skb on napi_frags_skb() header pull failure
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

