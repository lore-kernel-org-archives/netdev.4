Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890368;
	b=fHIsnggQg5laySXS1pZWJ9vg3Mh/Vy3zb40zCRXwiRx32gMWBuWoZ4GzAbt1cdwyMl6F
	 JJheqezgf13mfPZufFYs4NohDp5xCEE1Gy5EfEjC1ZOyEkvDbKrsWKxgtn30kymqAgp+T
	 avuIWMzZWHHeZZVfFNhW/wBOSJrqdhNkSE/F6NbXOv+OGaA6P06DMnEHyjR19ZQiMrYsU
	 JPbwLGmeYSO8yKqzumSc9yKAUwae4Z4PmAP7lZ+91qneAlMGvUbqXUmWnlIESLjkZRle5
	 zY+5Yvn0+twyr7cOzMokNi3fVzwJdT22oL21nPKbyhKbEazGULL68d5UG7cIIpxonCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hjsTLW6OtnuF6ayw97WeH72acL6Z6lp0K9JfUMdjc9U=;
	b=UNVsYdra/8b8Oa0tVjUUd9TXf2/nMSVUqqcl9gky99kKx/uXg18OdVMiySbOAVkouHGn
	 CSxUOvHj0lVMe0Ha6EMrREKgvxUm+ML4+gRhs6GScoErl+WibfCKwWfmECTaRRlgZrNG+
	 hw3F821AZ43RPiNT4ud6lvRMg27IzOFNDk9xVwfDxpG1HADJizcz95KVmO/4j1Z3Kto2g
	 hpWggzhfkmQ2Z5D6kezkIwiBJZsYmzITmFGYyvJnIIn7ENb4ruNzexLe+YXKwtCFvAiiE
	 /7H8DKQzYUl8mblMkVxb4k1UPkAa0ILyJCgU5WdG/ElUxRzVGBp7ce+vRq1WfZspMgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jzhsfZja;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C830606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:12:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C830606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jzhsfZja
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4efdc8c20so1936827b3.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796890367; x=1797495167; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hjsTLW6OtnuF6ayw97WeH72acL6Z6lp0K9JfUMdjc9U=;
        b=jzhsfZjaX8w4y/8QPtEP+wAXGfI7AnyeUCYgaV7e3tXu2X9/p77OgMvNzLdbmFo/9i
         E0aG5uMxePlPrsU9O+epihWbcHMuQO0SV7hFblIkBAMeWaAatl71OBKcWGpcCdQnQklW
         YHBbHCYxc4yEFpV22ByXPKGD7IiVdikasHXivhHy18HXIewzh2kVy91YXONK7iLB2PYe
         fQbNoJBzAvTVqAWE+PuPFahw+El8OQcl6lgqO74w9CcxJB+UbWeotufauz9U6XBQSLgM
         IlacL04A4NoKFqBANmlCNP/WSFkG+we/EjNyhe9cMM1iN6VjRSdOlgFxjcJYzTLFsCrJ
         xTtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890367; x=1797495167;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hjsTLW6OtnuF6ayw97WeH72acL6Z6lp0K9JfUMdjc9U=;
        b=FMQUG53Z9CXEnJEEBuXtlFyHFw4p3EYYnqyGVvurMGwdanMdZt0Q2NPv7gOtNBO6Ly
         wrdPMLVk3qtJZ1ilww2KEa4Pmk8uVkfGAfsYJMZI4fICQV0tFH7YMV/x9GdTgBLLm9d/
         HSPaefGUiL1lv9At3acRtIwqPZtGINicVeTJftVG60JDgeQ+iRDTS08heovc7ty7uz9S
         rA2GGIwyz23JdMnxEhfQt/7kzjfz9DAETaMdrj73cDhsB/6RSOg64G2ivhk5NTtPkQzd
         nhTXQOYsilxms7aAnfQPbV7PagW8B0l161HGmTqasC0k68/liSdNa+MfzuEsZhH0az7w
         +qHg==
X-Forwarded-Encrypted: i=1; AL+hErGiMEM+KB20+URflIhppDWBFtcREkvo89xAI9gmDxmWYr/IAfxvtNU8g9iELMUPu0BHCwvpbPs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9B4+4hcyCsZyeXFru4/4GtN//drM06efPOs432oZmCC+Qow5vV
	/4dpSLv5mlOt0BqSMEwmgvuo4+wdg/2SPtbqgBX2r9qmnaVJlgNCIrp0
X-Gm-Gg: AZFdTZc0Z8cSwTEBkWyNjx8eK4Nx4bu43oL7yBoZhfflONdg8JWnhxHH5cfq+bgaWsf
	PSZBXXDk3XBeWc0eJ4VfeyRHhZWxGUHA2OtkykZlDKoYwaStlEGtugbZ3Z02T/jwX9BFSjlYUvv
	Gvg5heJXd/adF2bzNlf3v6G3IW/hm8BRi0Knrdy5UQRwgKrYCDMtOg5kTCLGjXdFpVsrvUCyFlR
	57Pz/c8L+XfAl1MO+qA9EvvOOrFqMqkciP/yDPDeL/IoTvW04IAZGZ2ntGIQOf5/W9hh6XbhUnL
	ykI+luoM31hbOFelNhE6id95p83BWrUgIzPjgroDMzkLDUB/+Tl0ZfvbFumyhOvx+pN5T6ufQA2
	88oXMENCzywCQZB3Fs/wRhWmdD6IsETmMOlXYtdEqq+ol0Ov87V5SM9ty+YWXHvIkPTNwS8l94Z
	2pOyza974k37b0LFRtdxzwn9kBv/zeC545Hr3LSD5zyIi6VjcOT9zZldTZbXgrPkDEyhmmhy0Hl
	hsUVvhSnMN84syd/pLf4wLVISnP7IcsIfmjrb8hF+876rjufHkedn7QQKMuYiIoo9uWuGN4zFao
	Nbv8wVWHgD1yO2PlD8MfeTkhxXDwBF1tktzgJ8ifkhG76Gfc2TiTFF2RXzveSoRiqIEt7PXFZSy
	TTAqOiro7Gmw4azVOQfH5yJvtRe8thQIlV0tqREUvZUEP/kVwPm4mJTtZ5OUtLKxp4r2eHXvDs5
	lMFxe5C2z/CZMpayXsNToCtXNy+GidGFAGqU1A+22eBSAW8uDZipW1oA10GqT0/BcReqBKb1fV9
	Rp0H7KGnnxEom1KpngOJ3kp3t78D5wLbktWJg==
X-Received: by 2002:a05:690c:6991:b0:8b3:90df:3952 with SMTP id 00721157ae682-8b735af2540mr22984027b3.30.1796890367215;
        Thu, 10 Dec 2026 00:12:47 -0800 (PST)
Received: from tokyo ([2601:c2:b00:663::c746])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73664d889sm21281797b3.8.2026.12.10.00.12.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:12:46 -0800 (PST)
From: Atharva Vartak <atharva.a.vartak@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Atharva Vartak <atharva.a.vartak@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] xfrm: fix UAF in xfrm_dev_resume() during async ESP crypto
Date: Thu, 10 Dec 2026 03:12:07 -0500
Message-ID: <20261210081220.971668-1-atharva.a.vartak@gmail.com>
X-Mailer: git-send-email 2.56.1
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

When ESP encryption completes asynchronously, esp_output_done()
calls xfrm_dev_resume() which accesses skb->dev to pick a TX
queue and transmit.  No reference is held on the device while the
packet waits in the crypto layer, so if the device is unregistered
and freed before the crypto completion fires, xfrm_dev_resume()
uses a freed net_device.

This is reachable from an unprivileged user+net namespace using
software ESP states with asynchronous crypto (cryptd).  No offload
hardware is involved.

Fix this by taking a device reference with dev_hold() in
validate_xmit_xfrm() before calling the offload xmit that may go
async, and releasing it with dev_put() in xfrm_dev_resume() once
the device is no longer needed.  On synchronous completion or
error in validate_xmit_xfrm(), the reference is released
immediately.  On the error path in esp_output_done() (both IPv4
and IPv6) that frees the skb without calling xfrm_dev_resume(),
the reference is released before kfree_skb().  When
xfrm_dev_resume() re-queues the packet to xfrm_backlog because
the TX queue is busy, the reference is kept until the backlog
retry successfully transmits.

The receive side already handles this correctly: xfrm_input()
takes dev_hold() before the async decrypt call.

Fixes: f53c723902d1 ("net: Add asynchronous callbacks for xfrm on layer 2.")
Fixes: 95bff4b580e7 ("xfrm: Allow to use the layer2 IPsec GSO codepath for software crypto.")
Cc: stable@vger.kernel.org
Signed-off-by: Atharva Vartak <atharva.a.vartak@gmail.com>
---
 net/ipv4/esp4.c        | 1 +
 net/ipv6/esp6.c        | 1 +
 net/xfrm/xfrm_device.c | 8 ++++++++
 3 files changed, 10 insertions(+)

diff --git a/net/ipv4/esp4.c b/net/ipv4/esp4.c
index ae701561d9f1..e3b1dc584b1f 100644
--- a/net/ipv4/esp4.c
+++ b/net/ipv4/esp4.c
@@ -229,6 +229,7 @@ static void esp_output_done(void *data, int err)
 	if (xo && (xo->flags & XFRM_DEV_RESUME)) {
 		if (err) {
 			XFRM_INC_STATS(xs_net(x), LINUX_MIB_XFRMOUTSTATEPROTOERROR);
+			dev_put(skb->dev);
 			kfree_skb(skb);
 			return;
 		}
diff --git a/net/ipv6/esp6.c b/net/ipv6/esp6.c
index d654f0f44238..ea31eed136a2 100644
--- a/net/ipv6/esp6.c
+++ b/net/ipv6/esp6.c
@@ -266,6 +266,7 @@ static void esp_output_done(void *data, int err)
 	if (xo && (xo->flags & XFRM_DEV_RESUME)) {
 		if (err) {
 			XFRM_INC_STATS(xs_net(x), LINUX_MIB_XFRMOUTSTATEPROTOERROR);
+			dev_put(skb->dev);
 			kfree_skb(skb);
 			return;
 		}
diff --git a/net/xfrm/xfrm_device.c b/net/xfrm/xfrm_device.c
index f153bf695b9d..bc33fdba7561 100644
--- a/net/xfrm/xfrm_device.c
+++ b/net/xfrm/xfrm_device.c
@@ -179,15 +179,18 @@ struct sk_buff *validate_xmit_xfrm(struct sk_buff *skb, netdev_features_t featur
 
 		xo->flags |= XFRM_DEV_RESUME;
 
+		dev_hold(dev);
 		err = x->type_offload->xmit(x, skb, esp_features);
 		if (err) {
 			if (err == -EINPROGRESS)
 				return ERR_PTR(-EINPROGRESS);
 
+			dev_put(dev);
 			XFRM_INC_STATS(xs_net(x), LINUX_MIB_XFRMOUTSTATEPROTOERROR);
 			kfree_skb(skb);
 			return NULL;
 		}
+		dev_put(dev);
 
 		skb_push(skb, skb->data - skb_mac_header(skb));
 
@@ -203,10 +206,13 @@ struct sk_buff *validate_xmit_xfrm(struct sk_buff *skb, netdev_features_t featur
 
 		xfrm_outer_mode_prep(x, skb2);
 
+		dev_hold(dev);
 		err = x->type_offload->xmit(x, skb2, esp_features);
 		if (!err) {
+			dev_put(dev);
 			skb2->next = nskb;
 		} else if (err != -EINPROGRESS) {
+			dev_put(dev);
 			XFRM_INC_STATS(xs_net(x), LINUX_MIB_XFRMOUTSTATEPROTOERROR);
 			skb2->next = nskb;
 			kfree_skb_list(skb2);
@@ -495,6 +501,8 @@ void xfrm_dev_resume(struct sk_buff *skb)
 		skb_queue_tail(&sd->xfrm_backlog, skb);
 		raise_softirq_irqoff(NET_TX_SOFTIRQ);
 		local_irq_restore(flags);
+	} else {
+		dev_put(dev);
 	}
 	rcu_read_unlock();
 }
-- 
2.56.1

