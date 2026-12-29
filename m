Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528839;
	b=My1Kv73wzjI8YQvTJsQ7A7aF2yr7MUfJbGJOlejuHk01LebK7ocA16IGbzvAGRd11FCZ
	 46dwWfBIHKvVgsNsTnSwyPWreVrqC5zWq3bt5JUDx48WvRuqPtJA482Mli1rC6PQYzMal
	 iHLEJi6DXBTlMmkhpVQKTVWkSD+eg9XF0Vtlb5WUxgGmffRpeuSiF/UhOoiWGYgTemi1j
	 dl7fY5yFCwijLLDsGXpMbrDT4f5YQvM0S5rIssGngFzEw8bdYHbkA81ABCW4cMy36x7Pb
	 JxDx8YN9GRgP3GxfMKjq2p91UOrmmuslBnghZqDz2dEAfaG21JIdXkNsTrJu1dSS86Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5fWrBHAs3iFrxfmmvu7Hgrg6ed43hP2yxpxrlrxSy4Q=;
	b=EC/MRui06tI/wOWZrfVTA0VcBVhT+FNU1RFLd3r8q0FbpKA8m9ssjhdbyqeN3ck3iS1O
	 x1GHKwwvrWKas3Mq3/Hwe5gPPUu/OAkhhBm2wcGg292YP9R30y5DtAk6S14aywjNnmdzr
	 RC+2Xyr9BUWRjFM5auG92XPPgefqHj/k1dlO2M6hOFXSC48OvQfYUG9iNcbbviMJWrXnc
	 HLHsAKWvFaL8/Go8IJR77falnd1dwxdazfVVbwqu7uo0cEgHOy+IzZxR2BYQYXqS2ojp1
	 q+8Qfnxh6bPvDv/Q8zC4q2kJvRFEq+KczGdC5E5UKOaTfsj2oE9VVx+4h/pCpTfehUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EMjdxU9+;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C10606A330
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 07:20:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4C10606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EMjdxU9+
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bb81a06d39so2815364a91.2
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 23:20:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798528838; x=1799133638; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5fWrBHAs3iFrxfmmvu7Hgrg6ed43hP2yxpxrlrxSy4Q=;
        b=EMjdxU9+mnD6RsLx3UuiKoM8HgXdKMQSiV9FYLqtcU9StX+Z/Bkhyl0PJfFFwG3iO4
         4igM1a+cRMHZRKpBgouREt6HIJkSPn1sOr+KpU3T0N8iTuvRCWfFeQr3Xn2wzqvboxfP
         k4Neo55LT/1vkz9pMEwLUaIwgmN5LaXe0CQxszoW4d066imEzI6pSJPMPDcZ7OWgGa3V
         XB/5+bE+7gmQnrbg4z8UBJBXi2FiKYviJNDyGbZo+wHbRkOWrkLyIevc32beY0cH7wjs
         4vHA5FAJnPfwIfCYCX6dsHsg2IAAww6iCW34Tv9IsLjRl77O26BrrUWkg/sxO9RL7JbJ
         dHoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528838; x=1799133638;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5fWrBHAs3iFrxfmmvu7Hgrg6ed43hP2yxpxrlrxSy4Q=;
        b=rC4m5z6D9DjBiHBV4b4Wzg2DBp2g3gsR5gk2RshtxrobeYx6SsMYtWNppPUpSUY3Gq
         ioDUjeL6z7lQRKW2GPrQ42FZCxPDezkGn43bVdYTMeWPyB+8gfLYGA/u7+UmAUSRT2b8
         sXTc4BBbUaR++Hz058xMpsXDzGGlTKS7HxDYCMgXjH83FyZzZ96kKpT1jx6793atmXa5
         b6IF8Nb/r7qQV8OqUfkFtVw+fWUJWLOYa4Ze1N6xEuNkQnfcMwzLO4WwGPcTqc+o0hh0
         q7tyj911akgK8u6CQyytNYasBWQkiQlVIw7fM0JQcBlGDWiro+e4bIW3RYVZdx4w+z9m
         kIEA==
X-Forwarded-Encrypted: i=1; AL+hErFUw8NdtKusPP1H4AgtixmwuWb3COqN6V5O/s8DRIS8wCTOVKtQiDsVg0hPwatQyn0ksX0JX/E=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6JgmoCVu6x945YMvkWUU/cwXGfLTysfG1VMgXEzzEOBK224y1
	1WcXivDhgvJa5aO0uMPNiZj3ZZtGJyWgqmmKEuzvEW+MvzU83FcPuoXs
X-Gm-Gg: AZFdTZcMH3zjhCG0+dg2kG7DiBAcZRSPnrPsbgwYoRKURZvQXbMHCkPWRrjGXoENY8c
	XMlHgjijY89u+RuBFPXa7AS9b30thi1T2Zrr249DKpCqpL5SIrsiclINUALBuQtduDaAT4WjxLA
	1xx6vl8aTCzG/0J5fvNA33+ohVkotUvirLH1EBy9eY4P7mFTgYzZ3d4LWq/YvDq50TotNj8UGiF
	e4DIDBZ/US/nKRXj6FAystVVbjvI24ugZW4PEuXFBxgS+FXnTJqN0TZS4A/Ph5lJ322xMLnvKnK
	qTGwX+CaMC5QS1en7sCY8RAX8zvr1NMw7GlJDu92g8LFLfRfet3mqrazzoEqPc9qZINL91jZKgE
	zzsm04dcqOTRHSKpswuOp5bQD4rQaApq8XGR8+g5abrMM2XvxDkkfRJXH7Fy68NrOK+qIOu1+b5
	xy6YO91vuTmiPb2XBk1BJVgzX+jhIrknhMzkrpIwZCp0bOybXLBYmypPbgSquhjzWvcvCD+xlnW
	Nda+RMglocE0JyfSsj06dmuK9cpYPExv6PQ/ziZcZbGIzRybszRD1LNNxuNGAI+5P/HYNGPT4lF
	Xxfw6kYJpFLgH3chbjD0hoyP3CKX5mxPlT+FFteUg13Byeo8G88IzxP55TiTreUDuw==
X-Received: by 2002:a17:90b:3ecd:b0:3bb:82b8:4225 with SMTP id 98e67ed59e1d1-3bbbb7e09f2mr16541794a91.50.1798528838270;
        Mon, 28 Dec 2026 23:20:38 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb190f8c1sm3614866a91.1.2026.12.28.23.20.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:20:37 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	ipsec@lists.linux.dev,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	Zhenghang Xiao <kipreyyy@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH ipsec 5/5] xfrm: hold the VTI device during async crypto on input
Date: Tue, 29 Dec 2026 16:20:13 +0900
Message-ID: <20261229072014.142-6-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261229072014.142-1-sbfmt06@gmail.com>
References: <20261229072014.142-1-sbfmt06@gmail.com>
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

VTI input stores a plain pointer to its tunnel in skb->cb. If the crypto
layer completes the packet asynchronously, the VTI device can be deleted
before xfrm_input_resume() calls vti_rcv_cb(), which then uses the freed
tunnel. The packets do not have to be valid, because the callback also
counts errors on the device:

  BUG: KASAN: slab-use-after-free in vti_rcv_cb+0x5f2/0x6a0
  Read of size 8 at addr ff11000006f249d8 by task kworker/2:1/45
   vti_rcv_cb+0x5f2/0x6a0
   xfrm4_rcv_cb+0x8c/0xd0
   xfrm_rcv_cb+0xa4/0x100
   xfrm_input+0x50f/0x6950
   cryptd_aead_crypt+0x326/0x6c0
   cryptd_queue_worker+0x109/0x1b0

Zhenghang Xiao reported this in May, with a patch that takes a reference in
vti_input() and puts it in vti_rcv_cb(). The review found that this can
leak the reference or put it twice, because xfrm_input() may drop a packet
without calling vti_rcv_cb(), and may call it a second time if it fails.

Take and put the reference in xfrm_input() instead, in the same places as
the one to skb->dev. In the drop path, put both only after the callback.

The fix and changelog were written, and the bug was reproduced, with the
help of an AI assistant (Claude). It was tested in QEMU on x86-64, on
mainline and 6.18.71. For IPv6, only traffic was tested.

Reported-by: Zhenghang Xiao <kipreyyy@gmail.com>
Closes: https://ratatoskr.run/netdev/2026/05/17030428/t
Fixes: df3893c176e9 ("vti: Update the ipv4 side to use it's own receive hook.")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
 net/xfrm/xfrm_input.c | 49 ++++++++++++++++++++++++++++++++++++-------
 1 file changed, 42 insertions(+), 7 deletions(-)

diff --git a/net/xfrm/xfrm_input.c b/net/xfrm/xfrm_input.c
index 5ed87d51392..6021a518c47 100644
--- a/net/xfrm/xfrm_input.c
+++ b/net/xfrm/xfrm_input.c
@@ -459,6 +459,23 @@ static int xfrm_inner_mode_input(struct xfrm_state *x,
 	return -EOPNOTSUPP;
 }
 
+/* The VTI device that the packet belongs to, skb->cb points to its tunnel */
+static struct net_device *xfrm_input_tunnel_dev(const struct sk_buff *skb,
+						unsigned int family)
+{
+	switch (family) {
+	case AF_INET:
+		if (XFRM_TUNNEL_SKB_CB(skb)->tunnel.ip4)
+			return XFRM_TUNNEL_SKB_CB(skb)->tunnel.ip4->dev;
+		break;
+	case AF_INET6:
+		if (XFRM_TUNNEL_SKB_CB(skb)->tunnel.ip6)
+			return XFRM_TUNNEL_SKB_CB(skb)->tunnel.ip6->dev;
+		break;
+	}
+	return NULL;
+}
+
 /* NOTE: encap_type - In addition to the normal (non-negative) values for
  * encap_type, a negative value of -1 or -2 can be used to resume/restart this
  * function after a previous invocation early terminated for async operation.
@@ -468,6 +485,7 @@ int xfrm_input(struct sk_buff *skb, int nexthdr, __be32 spi, int encap_type)
 	const struct xfrm_state_afinfo *afinfo;
 	struct net *net = dev_net(skb->dev);
 	struct net_device *dev = skb->dev;
+	struct net_device *tdev = NULL;
 	int err;
 	__be32 seq;
 	__be32 seq_hi;
@@ -487,6 +505,8 @@ int xfrm_input(struct sk_buff *skb, int nexthdr, __be32 spi, int encap_type)
 				      encap_type == UDP_ENCAP_ESPINUDP))) {
 		x = xfrm_input_state(skb);
 		xfrm_proto = x->type ? x->type->proto : nexthdr;
+		if (encap_type == -1)
+			tdev = xfrm_input_tunnel_dev(skb, x->props.family);
 
 		if (unlikely(x->km.state != XFRM_STATE_VALID)) {
 			if (x->km.state == XFRM_STATE_ACQ)
@@ -495,8 +515,10 @@ int xfrm_input(struct sk_buff *skb, int nexthdr, __be32 spi, int encap_type)
 				XFRM_INC_STATS(net,
 					       LINUX_MIB_XFRMINSTATEINVALID);
 
-			if (encap_type == -1)
+			if (encap_type == -1) {
+				dev_put(tdev);
 				dev_put(dev);
+			}
 			goto drop;
 		}
 
@@ -661,15 +683,20 @@ int xfrm_input(struct sk_buff *skb, int nexthdr, __be32 spi, int encap_type)
 
 		if (!crypto_done) {
 			spin_unlock(&x->lock);
+			tdev = xfrm_input_tunnel_dev(skb, family);
 			dev_hold(dev);
+			dev_hold(tdev);
 
 			nexthdr = x->type->input(x, skb);
 			if (nexthdr == -EINPROGRESS) {
-				if (async)
+				if (async) {
+					dev_put(tdev);
 					dev_put(dev);
+				}
 				return 0;
 			}
 
+			dev_put(tdev);
 			dev_put(dev);
 			spin_lock(&x->lock);
 		}
@@ -704,8 +731,10 @@ int xfrm_input(struct sk_buff *skb, int nexthdr, __be32 spi, int encap_type)
 
 		err = xfrm_inner_mode_input(x, skb);
 		if (err == -EINPROGRESS) {
-			if (async)
+			if (async) {
+				dev_put(tdev);
 				dev_put(dev);
+			}
 			return 0;
 		} else if (err) {
 			XFRM_INC_STATS(net, LINUX_MIB_XFRMINSTATEMODEERROR);
@@ -747,8 +776,10 @@ int xfrm_input(struct sk_buff *skb, int nexthdr, __be32 spi, int encap_type)
 			sp->olen = 0;
 		if (skb_valid_dst(skb))
 			skb_dst_drop(skb);
-		if (async)
+		if (async) {
+			dev_put(tdev);
 			dev_put(dev);
+		}
 		gro_cells_receive(&gro_cells, skb);
 		rcu_read_unlock();
 		return 0;
@@ -770,8 +801,10 @@ int xfrm_input(struct sk_buff *skb, int nexthdr, __be32 spi, int encap_type)
 			gro_cells_receive(&gro_cells, skb);
 		}
 
-		if (async)
+		if (async) {
+			dev_put(tdev);
 			dev_put(dev);
+		}
 		rcu_read_unlock();
 		return err;
 	}
@@ -779,10 +812,12 @@ int xfrm_input(struct sk_buff *skb, int nexthdr, __be32 spi, int encap_type)
 drop_unlock:
 	spin_unlock(&x->lock);
 drop:
-	if (async)
-		dev_put(dev);
 	xfrm_rcv_cb(skb, family, xfrm_proto, -1);
 	kfree_skb(skb);
+	if (async) {
+		dev_put(tdev);
+		dev_put(dev);
+	}
 	return 0;
 }
 EXPORT_SYMBOL(xfrm_input);
-- 
2.43.0

