Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710004;
	b=mfhgGxgd6PnrBlhurjHoMcX61yk0iRCi+kGR4gHwyMR3V01MxtQvii//yQZsIizAZygK
	 xND2cqtywnQHAFb2Esj101t2S2IWPLef9uWiEzGz48a1DT9vWA3y6vXVh1orn1vjb6JQ0
	 tTOmsmOoACkqBTy9mfo8GozEmD+Cc8yKtCYzieZsunj8i2GKLEy2y2u654q/QfSBvOAVE
	 wJF3X8Kn8vUeXXti62fKjbIdN+0TdKWdjrTAIC8ctY54GEv/Ups2t//KzUyMdU9ShOpCF
	 qh9fZLZZ5abpfKT6SXJfzuRk7xm7/n/EE0dTgJjVWHHnAUzYwwQUERUXgFJ++esPOKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=aiolqPnDgGAmXO5CDOpWDOFKtqIj18l96aXrprNhXVs=;
	b=BsDLIG60C7rL149c08Wpt0I6/u36E/Hz9PNdwKq8W14+ZgP0Iu1XYkoMk2oXTHMSnfPt
	 oCybknV0OIvUEe0QbtctMUUKEv2I3zkLkRBeY1d50LZKzCpdK7PQRt1XcgoTsXAsYIsl0
	 dNktgE/govXPjkU2CZ77U8c29Nby8lm03kwXb/7skuQJhb9o2zF6opuQbnPFIV584L+8f
	 U+1QS/W/iqg+6xO8glRnFMcrkGHXR4ZKEz8I12TP4wMEvxKkdan0K1Gb8eqzrkPQYpYWk
	 Al+BSLgESM3HAj8g31fIzUQIESkClXTiz8aWzBM24WkFGvq9X0torriWhS7vp1u198A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VK7SvNqd;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1229606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 09:40:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1229606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VK7SvNqd
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so54212985e9.2
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 01:40:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798710002; x=1799314802; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aiolqPnDgGAmXO5CDOpWDOFKtqIj18l96aXrprNhXVs=;
        b=VK7SvNqd6NRQYB8fSGblXeVn4dbkVRD2Pb5gAlwgl5MWUyB5xh+l6I8ISykTdoc1Y0
         hfG4E9nve1iu5IPl0yrJgOzqAswuZTqh1IDOQA01UpJJ3AkFDMTs6rmd7JwzMCmUmeJX
         wcJiKtJT+2BzyzaKDjKjG3zmGNYJWGsMI+MEm03Gjj/j+3D2aWs6SqSC7wvdsZ+KqB18
         RnVv8nFSoWdwbADCKT93aBH5Z8hc8TCFBB+mLP1Ach2p4U6rYjxyftljmxIRJHQ07Cwj
         pRRgarUkVyK81jnLzVBFiWG283wpOs7cb/iI/w3N/myQyzz6NLb+xpctNU1EVyU6Mj7/
         jxjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710002; x=1799314802;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aiolqPnDgGAmXO5CDOpWDOFKtqIj18l96aXrprNhXVs=;
        b=b49xUw1j4N8Rr1UGs0ihx0yBdUXFlI5R4kt43wHUxbdLV7OYbVFYPPexbkNl7jWK1F
         e1NIo0NrBXSRlVtbm3C544NVAR160CJYh6pqaNEZAXoD6YEFG9ntn8AZafJ2ASOzmgOG
         x0cWmPmUoPcsSVbWtgbICXY1IgG4id5m4C33RYNVy5mVnx0d/OIS1yjL2flTmB9FeeQ8
         IQp++tPXUmbBBF2BW3f+OwhcUd5yfZ4CEOyiEMLoiQUmelGWhSpC6GyVjlMkscLXH5dm
         wb4fdnX9Mu785EbbSiynFlv7+Flt9s4vZtxHqWPOz8tRu7sC4KWStdeGSuLFNV3t627h
         Xcxg==
X-Forwarded-Encrypted: i=1; AL+hErH7Cmcy639mHwuS2zy2P5pA4KP+K/tx6NwFT4AhGNslcvGtTcJ70PQEwbhDKS3QaHznxB18Mo0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHr85EAo3FUEocuZM9E4/3ItvtoAEwFNXXXAfm3Vb7Po/ZQkdVc
	52JuSasA4d4wM/uG4Pnqevs30kQvx5qWPIlC3hnb4lmTXRKgtw8IERxi
X-Gm-Gg: AZFdTZcMYkwoB2fhx3CuVLO4HbQmg0uX9XvgT73NJgUxO2LaRLxh5zfp9DqCImEQxX9
	XgSvlJESbbYMy0VgP3k6/oa8lz2asxYLgzVW7qTvJYHY5jqp/CMRaqEWvt55v0mzB4Q38Kg28m8
	d8RvBoJdTB0da0QYSIz0lMIzXNaRyeRLCiC3ZhQqCrsKFVyT7wOnf8NOTEjDtnxfJsSus4e7P2B
	xCjWckNt3LeUFsY23DZFKov5UDqYdxyCo5Xi6HgEBQQnq52kU0yJaIjUElpwYiVhNbzXN3pST/v
	41mu9/c0w2nPZ4on9XfzZdgReySZAz3StRQIZCO7Tt5btp8JfMD9EkRGTmGE2jHEy8dRYGIE67U
	rOlol0GNb5sbA9Uak9amIRealYMUPtrLhgpTc5o+onnDRAJF3feXwPBN9cDZZ+QKFbUIPRktimQ
	rpEB0SCgwUWwHEflKafPri/VaCGQIqKfdk08kj3wVb5lDazOA0Jpej6Eeczb8ABWRyG/xfl1eBS
	nxVJoGs0UhR02mZedHB7ppizX2I3kuN1cE04isR2sIAUz+yYU//3eewtGZG/UsYjFgIKXTz5cci
	TzT6/jwzXb4jgqiI4DakqON/OjTV+bmZv1r7LYjZDy1/LFL0N8Y55vbgfaOec2gfwshanBM=
X-Received: by 2002:a05:600c:3489:b0:4bd:99cb:5dbc with SMTP id 5b1f17b1804b1-4bdcf85be6dmr450744695e9.4.1798710002269;
        Thu, 31 Dec 2026 01:40:02 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm925692685e9.5.2026.12.31.01.40.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:40:01 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org
Subject: [PATCH net v2 1/2] net/sched: cls_route: store fastmap entries under the full id
Date: Thu, 31 Dec 2026 12:35:06 +0300
Message-ID: <20261231093729.297940-2-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231093729.297940-1-omermetekaya0@gmail.com>
References: <20261231093729.297940-1-omermetekaya0@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

route4_classify() clears the lower half of id before it searches the
table for wildcard destinations, and stores the result in the fastmap
under this masked id. A later packet whose realm equals the masked id
hits that entry and gets the wrong class. Packets that match a wildcard
filter never hit the cache, because their lookup uses the full id.

Use the original dst->tclassid as the key.

Reproduced in QEMU: packets to one destination are classified to 1:1,
then to 1:3 after another realm was seen. With this patch they stay in
1:1.

Found by Sashiko.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
Changes in v2:
- Read dst->tclassid once and use that value as the key
- New patch 2, for fromif filters that never match

 net/sched/cls_route.c |   12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/net/sched/cls_route.c b/net/sched/cls_route.c
index 6f8b4a98bb..c473ca670b 100644
--- a/net/sched/cls_route.c
+++ b/net/sched/cls_route.c
@@ -125,7 +125,7 @@ static inline int route4_hash_wild(void)
 		}						\
 		return r;					\
 	} else if (!dont_cache)					\
-		route4_set_fastmap(head, id, iif, f);		\
+		route4_set_fastmap(head, realm, iif, f);	\
 	return 0;						\
 }
 
@@ -137,14 +137,18 @@ TC_INDIRECT_SCOPE int route4_classify(struct sk_buff *skb,
 	struct dst_entry *dst;
 	struct route4_bucket *b;
 	struct route4_filter *f;
-	u32 id, h;
+	u32 id, h, realm;
 	int iif, dont_cache = 0;
 
 	dst = skb_dst(skb);
 	if (!dst)
 		goto failure;
 
-	id = dst->tclassid;
+	/* The wildcard pass clears the lower half of id, but the fastmap is
+	 * looked up by the full realm.
+	 */
+	realm = READ_ONCE(dst->tclassid);
+	id = realm;
 
 	iif = inet_iif(skb);
 
@@ -194,7 +198,7 @@ TC_INDIRECT_SCOPE int route4_classify(struct sk_buff *skb,
 	}
 
 	if (!dont_cache)
-		route4_set_fastmap(head, id, iif, ROUTE4_FAILURE);
+		route4_set_fastmap(head, realm, iif, ROUTE4_FAILURE);
 failure:
 	return -1;
 }
-- 
2.43.0
