Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848485;
	b=Q8SrAGYLwFOUYb+NRsgeXc0maM5UZOIYcNKA+2CpUz3n0TSS4ukK+GCbT/Ci5saRtnzh
	 BnMIOP1DMPx11LaXgcnSNyMQe4jNs7RYT2XYYLUR7fX0ZAJiMLCUG3RITQR55PwaWJVWp
	 uQuPyGQeejoe5dXAVqPgiHdrwl00XBxEJl1qGbMAsmrM3G7M9Ia1VfHOsNrJW+Ys5gq3m
	 AExBsZewBI3TiJZbOg3AJK2u4/YVXuXcoDfoC9lmzAWDfq7AAV1BrVtdxGqFWuZPS9iXC
	 CAKw+MBufpe4Ltrue6Qb7Kp4fKa1fM3lJkTnMSutvCBYtJJq9/3Xk2liA7Inbz4plCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848485;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=5mgebzhZGiTbCaeKzw5iBz0ALvbpNGEnwgfNvAvM6VU=;
	b=jpdzG33KHOG7ejpgFysaodlLcl5qxam6r8BTBfnvtCYuKiahsD5tuV5rNtDWT6jprG1Z
	 l1iOaW0eHj89zGiRI6XXriF0tRr0V+VOaYzd39CFsvNSckTbkK2Pnd5pfVmWppU/s9+x8
	 rHyiNQpvN96d/BrPwbgN9ggo4VvpORgeFxzRc3l51D1odnZfmBqfa8EsjifZw01euSgxI
	 5lPS4oqNfO1+j323xumDN7IphXxz4tjcFBRsq3doDuK4nHz2NGG0KjNpLqLMaGMpr7sFL
	 NxKVq9YVineraHXQliz3Re/WgFWpoIWV1qbf6WfpdGHajuRyi87yH6VcAgPZpNe1pBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TNFd6oK2;
	arc=none smtp.remote-ip=209.85.210.226
Received: from mail-pf1-f226.google.com (mail-pf1-f226.google.com [209.85.210.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1BE7606A6AA
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 20:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1BE7606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TNFd6oK2
Received: by mail-pf1-f226.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so838648b3a.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 12:34:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848482; x=1797453282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mgebzhZGiTbCaeKzw5iBz0ALvbpNGEnwgfNvAvM6VU=;
        b=rE12Jc2OpJ7WZgLdkVOqh0JkJIzTzAhuSehYWMOYVpMuLz5/X7qU1MH61q/0sA8NRs
         hEgexAMntzJBbfSkcg+jW1+FIwoII8/CPAcqnsuDWSZTkOkznLH8KtlCwEafP2r4wqrZ
         yCgs/CMIZ8Uj5XiBzNOMWaPNyI28lToNbkP6Mdl101ieDQ8mgIhgUE7QEH4yH9LbCO1i
         PboCZSGUfnauHn6wr14e6IkvYwleZe3Mei0nJKORHl/YU12Un3UMXMxhSCpSSXv36my+
         8ZPaH6+v7tEV4WC/Z8h/s2H4sU0X9fcUFsEa/yKhcXtm0+1Ma8scOjiMyllTEE09c26J
         8szQ==
X-Gm-Message-State: AB4q+uHV5t2n5EaYhCSRm6aGvVcBSW2Cfr10iXp3EJKdjGUDQzxUyp/1
	qs23x8l9F8dEgba2QJ2NNrvq4/kQkyMPfvkKC+99mOXa/19EYUbhMImxgueLNmEhmIiQtT5wach
	mc8s1/oAzOuKfjPDf3tWe5zT6hs8Kysc5wpEVRdunOL/6wiZQ8tPIDIOcEyoWJ4PUl3MamNAgdv
	EfsZzfrUh2sKPGO742XucnxrMBRNq7E/Kwg2xWp7fIwcfVHVexheIIp6PCnx6QLyJPOZa8CtuxR
	rtl4LBx6P4z2A4w
X-Gm-Gg: AZFdTZfVHc0NYFjAnoebQkOiQYdPW3ji88aMkrb9IR01SZDfI0ziUfId82/FvXKj4KR
	M5eAjsIjmUWSr3w76mNxq2MAwDPxhO01vtiu+MDJS63Z7eAXFeM/WEkp6wO3LINPn3vP/mqoYkm
	HAnQkbuxJe8oiG0yftDct8wYZnVrRDOsdJ1nsLax4fGRSdfgbAaMyv2eAMjsiVoh8yC4pssw4Sh
	KNmgoMATF4OoVogg/y6RXzV4bfH4z+YGMkHgKASpU4F768upbyDGIrbEqLBwkau3+70OFX35RPS
	y15Bv3qdPiTSbaclHyh6272n88mlkqp9mZdgo3qp4lUFZUNRgqML0fbNVXEfXO4g5xox81cP5Oy
	P8eHW3TZ7Th9DKo/j+edgMsf4cTPLKUPK9ds7ptRA/01jOEIRh897syOXjMGq6fHB4Tif6McaZD
	GTbkP1FopPdeEl5/GwtY1vqHyQSZ15BVp221PBIgMI3Pc=
X-Received: by 2002:a17:90b:2d84:b0:3aa:f875:3385 with SMTP id 98e67ed59e1d1-3b86f310e12mr4086884a91.26.1796848481947;
        Wed, 09 Dec 2026 12:34:41 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-125.dlp.protect.broadcom.com. [144.49.247.125])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b89d59bbe3sm263671a91.5.2026.12.09.12.34.41
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 09 Dec 2026 12:34:41 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e6eed6e76so32068471cf.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 12:34:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796848481; x=1797453281; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5mgebzhZGiTbCaeKzw5iBz0ALvbpNGEnwgfNvAvM6VU=;
        b=TNFd6oK2e2AVEjT1dvhu1TjAXDXENjWngIbHf/Wl4t+w52ox4VXyEytjcz9gUViIqb
         qEycOWol9+7vyyChs71bQd/yRFILRMZQHQsSsDAVPwxiWcjk4gSa6RYv7lg9398kyoxY
         77N6deu+gAzckQjBZ5BCtM33BbdJG+0hHqI/8=
X-Received: by 2002:a05:622a:30d:b0:53e:35dc:9be6 with SMTP id d75a77b69052e-55e7da85bf9mr57654321cf.62.1796848480907;
        Wed, 09 Dec 2026 12:34:40 -0800 (PST)
X-Received: by 2002:a05:622a:30d:b0:53e:35dc:9be6 with SMTP id d75a77b69052e-55e7da85bf9mr57653571cf.62.1796848480248;
        Wed, 09 Dec 2026 12:34:40 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c90ab2fsm28693041cf.1.2026.12.09.12.34.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:34:39 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	bridge@lists.linux.dev,
	davem@davemloft.net,
	edumazet@kernel.org,
	horms@kernel.org,
	idosch@nvidia.com,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	pabeni@redhat.com,
	razor@blackwall.org,
	andrew+netdev@lunn.ch,
	andrew@lunn.ch,
	bcm-kernel-feedback-list@broadcom.com,
	conor+dt@kernel.org,
	corbet@lwn.net,
	coreteam@netfilter.org,
	devicetree@vger.kernel.org,
	fw@strlen.de,
	jonas.gorski@gmail.com,
	krzk+dt@kernel.org,
	linux-doc@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	olteanv@gmail.com,
	pablo@netfilter.org,
	phil@nwl.cc,
	rafal@milecki.pl,
	rdunlap@infradead.org,
	robh@kernel.org,
	skhan@linuxfoundation.org
Subject: [PATCH net-next v3 5/8] net: bridge: allow RCU readers of the port STP state
Date: Wed,  9 Dec 2026 12:34:08 -0800
Message-ID: <20261209203411.1103378-6-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209203411.1103378-1-florian.fainelli@broadcom.com>
References: <20261209203411.1103378-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

The FA flowtable worker inspects bridge port state under RCU rather than
RTNL. Prepare the bridge accessor before introducing that caller.

Use br_port_get_rtnl_rcu() to accept either lock, read the state with
READ_ONCE(), and pair that read with WRITE_ONCE() in br_set_state().
Keep existing RTNL callers working and avoid taking RTNL from the
asynchronous flowtable offload worker.

Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
Changes in v3:
  - Split the RCU STP accessor preparation out of v2 patch 3 and place it
    before its FA caller. Pair READ_ONCE() with WRITE_ONCE() in
    br_set_state(), as requested by Nikolay Aleksandrov.

 net/bridge/br_stp.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/net/bridge/br_stp.c b/net/bridge/br_stp.c
index c7e7e924f1557..e704d74e4f2b0 100644
--- a/net/bridge/br_stp.c
+++ b/net/bridge/br_stp.c
@@ -42,7 +42,7 @@ void br_set_state(struct net_bridge_port *p, unsigned int state)
 	if (test_bit(BR_MRP_AWARE_BIT, &p->flags))
 		return;
 
-	p->state = state;
+	WRITE_ONCE(p->state, state);
 	if (br_opt_get(p->br, BROPT_MST_ENABLED)) {
 		err = br_mst_set_state(p, 0, state, NULL);
 		if (err)
@@ -70,17 +70,16 @@ void br_set_state(struct net_bridge_port *p, unsigned int state)
 	}
 }
 
+/* Caller holds RTNL or RCU. */
 u8 br_port_get_stp_state(const struct net_device *dev)
 {
 	struct net_bridge_port *p;
 
-	ASSERT_RTNL();
-
-	p = br_port_get_rtnl(dev);
+	p = br_port_get_rtnl_rcu(dev);
 	if (!p)
 		return BR_STATE_DISABLED;
 
-	return p->state;
+	return READ_ONCE(p->state);
 }
 EXPORT_SYMBOL_GPL(br_port_get_stp_state);
 
