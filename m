Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535534;
	b=x/uO8SEgVjli89icy3Q8UlKFkx69bSfXFZuIHk2qrtMCx1xS00YDEcqDUMyGoAbhQynE
	 P1e4bEwsnG5aiQgfsmqq0p2V+As217uQePmUPKZBcUTuq5splg/nEBx7PrfGUjok7/Dwm
	 t/wWWYtgdBUpZzH4gDXzuvDwvSKUqTvi2drcldBKfuOABAyX0l57MlYTQhrWytzfRgujN
	 2ojzP+TTklM72NI6KPvlKj9qONQsS4xLJhu6V92816Np+2MmIre8cBkJkw+NGoPNHQ30n
	 RHCXssKkxycacQ2jQkJZVmNH1UoOZvFBo+4c1SMIxQ2VFHVfSNeQ3WIq2fXR3f+SyYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535534;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=KM1FzY47xXI7CUiVsgM2OhwHcWNQF9lfP5/6SZMHpP8=;
	b=uKKkWl5NU+0MTHsYJ2Y1oXek+FeEgk4W/jEJep2AsqkSMV/1FB2Foi5u+aNGpi8+C96b
	 ZjWcGV9/KySVgvUBQILMA/kEX7vpEDrOkP9B7I/XluCyHbPXSjdRZrTvIp3rJoDx6wEVc
	 OxOlOm2voMIHrU6pEcnZz3xjXd3z0hX6dDX8zP0S3vj/SoiI51dAiK4zrBWWEcEXDtRdc
	 B/p5RXiVmwunfN0W98Xzl4TtS9YF5Q990kaSVv9j7fMKHcfc6myC9ZG+b5EvHSKe9gE/f
	 oeh2e6E787MgdqJkzStsbZCbDWJfCh/zcjTEVH2cJ4qHz43TrJWrIqhMv4TrS7IlhOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ONaFETyD;
	arc=none smtp.remote-ip=209.85.160.228
Received: from mail-qt1-f228.google.com (mail-qt1-f228.google.com [209.85.160.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63478606A681
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 19:25:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63478606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ONaFETyD
Received: by mail-qt1-f228.google.com with SMTP id d75a77b69052e-55ece5e9717so15314811cf.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 11:25:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535533; x=1798140333;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KM1FzY47xXI7CUiVsgM2OhwHcWNQF9lfP5/6SZMHpP8=;
        b=ROD2NZGKpHTC1xmYEbd6YjnALUYwJYTRgit/2THevJ6z9ql2trVewG26m3dP3gLqOq
         9r/CyNATsqUOGlvOGW0tpSrzRtDVrbl2frxvWHLcAZbZKWcgYqJp7BzIJiSqSeisWl/Y
         KPhlGjQKBu6XSQlDkh8EO8yBXtzr/t/ulNhvedWa18W76Yc8nEWVIGnTIrlfMHHIO8jM
         5Y3pmdN0MgPWcv5ButiXGPuU+xOyT9UaS7fiRSxVAGHkBLSulPP1eUVV229qxKbQl7FF
         ztDwDuDUw50iJb2Q+tiH9+6vYWwJQLYKrAU446GKzOR3sfVjZeRnjp+IoykQwGPoDWNW
         xJYA==
X-Gm-Message-State: AB4q+uGmlNOX0ie3A3/WVu9IVsD9PYJuD6cUV0YRJUcWW/NrwRQJJpd/
	dGykrHdUB8Y6TJJiPr0Dg86Nok1v7UBNVUlCPBa/ES6qzxkQOj+3I7bTY0ihPe7/YMUlAqcnIWr
	g6tgAHZ9IEoJPZTg9DjcsODpC34d1FV9rbGSGNq6JFp898jrGtnuH2SLHzE+YSEPVpzNG/vGyHQ
	01E7XAHmV9Sk6s4VfjYZC9Dax+swcQTdt87K67OYtjm6G0Szh5XHmkzHqF/QbhuHzxB1Bq0bNlg
	v9dHkgbCMSlxMdT
X-Gm-Gg: AZFdTZdsUmSmMHC8nRFM07++N1o796qvI45YCft+dNqJQRlIs9jJ58crYUlwZaNneUa
	jR25LNkFuqrGKQO6pL6cPrsLJtOeq8VOMUaAg6NZkS3lXSZldBnQsPenHU/QUL84en3E09tUneq
	13YuP3DHhmhwNHxichJrvu73vwHoeXwPyfhNEDqr31hTTCj+BOlxQ6gRqv1YayAjV+xJRPX/e0f
	A8pYHMQi+IKT3Fb1m0S+QSbufEUhINFGRRzhOBXxug50QH6CYsjDOLj4DSfuGAfLQVMNnbJJB3+
	Ze+iinG6YNGl1gjLXf9SmIEBQfkCaAsDkHnDuGv1YmCfhqX88bI7Qd+SSNoYpsskMFK2kgzjLbF
	l9hqqwwFpn7q7mAEtC3Jaq3RVIoDJn/BwL5HYJirHRcbjr+dR3eCK4xCgokO6ZHK+to8O85y446
	29x/M61aIHTeY+BNbVk/S6SmBI3cjQBFzCEZliMTTggXV4YiMV37w=
X-Received: by 2002:a05:622a:5d2:b0:535:1d5b:a7fa with SMTP id d75a77b69052e-560509f1718mr44817231cf.14.1797535533259;
        Thu, 17 Dec 2026 11:25:33 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id d75a77b69052e-5603e052b25sm508071cf.26.2026.12.17.11.25.33
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:25:33 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94ff1ac3a60so49282285a.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 11:25:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797535532; x=1798140332; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KM1FzY47xXI7CUiVsgM2OhwHcWNQF9lfP5/6SZMHpP8=;
        b=ONaFETyD7SMkdSYDlspYwIZKikTwMMOUuGhbe70vM8XwGEoAgURQThaYsUCeF/vxo7
         KZlgfA1B4RlcmmZ9eHZH3j4kJXzQhloZLO56X7vhaA3Ar2c8PznurRsIwVLrIQtq8Nue
         HSu42MGbUtKWU6v53coJwKV5duCD9AnIgv3RI=
X-Received: by 2002:a05:620a:29d3:b0:94c:a370:37e7 with SMTP id af79cd13be357-94e6d544992mr837190085a.23.1797535532212;
        Thu, 17 Dec 2026 11:25:32 -0800 (PST)
X-Received: by 2002:a05:620a:29d3:b0:94c:a370:37e7 with SMTP id af79cd13be357-94e6d544992mr837179085a.23.1797535531125;
        Thu, 17 Dec 2026 11:25:31 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bea5bsm50486466d6.4.2026.12.17.11.25.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:25:30 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	bridge@lists.linux.dev,
	davem@davemloft.net,
	edumazet@kernel.org,
	horms@kernel.org,
	idosch@nvidia.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	razor@blackwall.org,
	willemb@google.com,
	andrew+netdev@lunn.ch,
	andrew@lunn.ch,
	bcm-kernel-feedback-list@broadcom.com,
	conor+dt@kernel.org,
	corbet@lwn.net,
	coreteam@netfilter.org,
	devicetree@vger.kernel.org,
	f.fainelli@gmail.com,
	fw@strlen.de,
	jonas.gorski@gmail.com,
	krzk+dt@kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	olteanv@gmail.com,
	pablo@netfilter.org,
	phil@nwl.cc,
	rafal@milecki.pl,
	rdunlap@infradead.org,
	robh@kernel.org,
	skhan@linuxfoundation.org
Subject: [PATCH net-next v4 5/8] net: bridge: allow RCU readers of the port STP state
Date: Thu, 17 Dec 2026 11:24:54 -0800
Message-ID: <20261217192457.2164510-6-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217192457.2164510-1-florian.fainelli@broadcom.com>
References: <20261217192457.2164510-1-florian.fainelli@broadcom.com>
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
Changes in v4:
  - Rebase without changing the bridge STP accessor implementation.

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
 
