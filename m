Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551513;
	b=Ljba815cYs2oPE9PW6TNXIsBL/ksheyPAYjOqIr4zOBM2rXKu0KQQ0y85o8FVyGqVO7Z
	 1Mvrl6cdePcA+0aey90EWzjE3kCuyST7hKTpVXqzo4HtOGl6D0We8DMELj3r25vNYh9d2
	 EQk0KIsh2YMKPpFf7N1KM92JsZh/R/EWfpo3+6GRYI1WtBax7t/E7mlDHHXgLVsaiDnWL
	 RFILPY4k97qdCscIzfiQ/iHOTlFHzCjiAufTZY6otjFY6VAKaiLncnItqU7GtadmmLsFR
	 qVny2a9y78rCNz8W93c29QtBGW4B2vSssM/+XiJmPv/WjHiBphRCEslslYhHocsIXjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fq67dx2qjR7Yy2OoLKZ9FEV71MSg0sL2PHVyc43f2Dk=;
	b=aKok1imzk+wTp1fFlCN8pvOdyzuzZbnB35q/HrB2YG8/VTTMFbHEKbmHNdcVmj+lN9LS
	 xS+dgZLdqhFuyODG9hxtGvMJHW/Bk/+DuN4RgDjvQdwekFs5TvjWL5yiA1PiQF2AImLje
	 KA9tTrNURPmyGG5TjQiGSjptI8K/y+ZT0yQi2u3B5Ooz+cKAokyWTP1pvAcrg8pTbgsbb
	 8naEpUiwUT/PcwO6iHOJLH3wOsJQBSr1zDiVJhVnHNEBYErj8OsOlFipLXvvg8ohlr8Fb
	 /d48vNEpPt+22lVYQoyO45P89Wt1qPdkje7q5f2pJp0lHH7amuKbyQ5xdr13d0J8ZKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hkM4Fd6v;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96926606A697
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 10:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96926606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hkM4Fd6v
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5198302d38so394950266b.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 02:05:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796551512; x=1797156312; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fq67dx2qjR7Yy2OoLKZ9FEV71MSg0sL2PHVyc43f2Dk=;
        b=hkM4Fd6veAKEoVyQirnbzb+vegrWCP/VuBHNoxKH7KIfltTqHZS/PgT6q4wwCCleIz
         S6NqKmtumhLqpyEeMApABr2W/jIdgqDYVa37xKuYD+3z2sQPI9neF0iYvlYz4q8ugXxM
         Bs3Y9yDEYWMsFeQPjdvLbbqsbWinPoKWUlKeHPLFW5E9e5wmENZLEBj5Jl9h2eHhKX81
         8wJFzXm06Rx44CzTUFIyuqso3ng5owgl1jtuebcpE3oLakx1iLmnuku1nJgVqpvQAMqv
         tWBYFVZJLCVFs29cuZqY+HNA+7f9mMNG2Bf7txO3hJDdnjoqTNb6XNgoajR9LVEawbY6
         zpjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551512; x=1797156312;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fq67dx2qjR7Yy2OoLKZ9FEV71MSg0sL2PHVyc43f2Dk=;
        b=DLTWgbY9SrogriNR9cT2vJUPfaJWKUBLr28trMBEaxpFsTMYFre8ye195wn8Ednh7A
         fUG77x+bcaOC6UNgBpyxfeLJewlOjXsVi4ve+HON0L1om2xB5PWDMb4mV3w3ObF+4XzM
         rlssPLFPim+NZE/wT0w9pD9Bvnu91foC5+YdRw1lxmckvECfPGxdVwWxukxfhA0kiQaX
         xbfGenwR1f8hZDzvY1WMhr+s8iUJyrEav+hfE3QZAIzYNlOwJWnJP8/QjlMp/fYzdd+S
         NR7wHInvFwFUKwDeXSjHDxBQqjerrjisRWU8AyBgVjMivL6aBEPG8ZzWRFa99HwahM5n
         pLaw==
X-Forwarded-Encrypted: i=1; AL+hErER03hxfWRKFGQBwQt5XtIQE+vfE9AwRhmH0/B68Uec1mvM6m7JhBpu0nqZQbaAwWc3do26enU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9y28FDTDusj8nkubMihLJWbWBVehqwNJO4W+5nOEM+AzkAm7NJ
	NppPbVceGmj0hfgCIbvX5h/ju+GyMVQvSzwDo/hayuaCJW9298ZkO6Vih9UnhMMgOw==
X-Gm-Gg: AZFdTZcX98lq6hNWv9PQjXMsSU0uHDPB1JzC9t/8blw9u6iPj/8VSQPaxd1AJZBn8sS
	hzEEEsbUjGliCkNPmc9eOIjhsssNbZOsGT0CimIBeaIvxmdCHZ0kN4A3YdJL+iEo0zqMdh5Nh7g
	40PD6qPKuK36pcFGTHHbNbf5uihptBJ7BSVxYPq7rL7d+xRBTWFTqAsUrvapmWGmwpdEG+sjL0+
	Hr6efrXxQatUhi6dorB+iYF34RTFLXw36FYX4pXRTGp4rIewq8Q6OwI5b/tRug7yYGf3gYglxen
	HVclwymXERGj+y1PljwjNBVQ49BQEWhqNyh56RJnxw6YntmMJ+MB7kfGocob2Jbak+XrihARQYr
	7WuW9do8azB7KugRctrt+wVcWlvWo1x7ii3H+4oqJ3yu8uUZiND1AMXHGC96+St8zWqeB6CYEtc
	lGifXbfEwQxCwBDd0JkE4ywcipTuYGdLilX0bY2k3l/IkIrqZ5SeRMRWSNW1CnwcU7S29SaKyiq
	ClGsFJFgD52w3h4KsrI2S5O5rvuPEc67DfQQQ8S0SlAbMiWmB7DNgV5emCjlzNC7s/wPCkd/KQI
	eCMbm77GxCdHLczhLQXbWj0BI6auh1cltoQFWllgsoBTnFDGE0Kh9b4JHmluo61L8gCo3MtTyjr
	lmfovqJORWmUnOfHS+MnZnDa0CBaFVPJJ6kI5XE7Cz40Ha+O8oK4VvQ0umm909IyLDJR3P2ct39
	o3rDO1cqxhdsWhijdiQTHLkP9IFnpENXkSTazX0X/wxGEaHz3xN94xo1SnWOTwTFme6P+/LnQ4I
	tvOdrqPtC1tBNYrZj9eCBIlPg+k1Np1yJRRnB9V6Wtfh7L5n8S3HWIQa4EiGzEVemm9ywMCP62W
	J3nCLHhobLOoTEaB5/J/L8Xup1U0R+3ojs6O/GtGDgE=
X-Received: by 2002:a17:907:d64a:b0:c50:4b6e:329 with SMTP id a640c23a62f3a-c52624e2cb1mr504380266b.15.1796551511949;
        Sun, 06 Dec 2026 02:05:11 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affa7c.dip0.t-ipconnect.de. [84.175.250.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2baac1sm329371166b.1.2026.12.06.02.05.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:05:11 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	=?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Stanislav Fomichev <sdf.kernel@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Florian Fainelli <f.fainelli@gmail.com>,
	Pawel Dembicki <paweldembicki@gmail.com>,
	Tobias Waldekranz <tobias@waldekranz.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Russell King <linux@armlinux.org.uk>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 5/7] net: dsa: only set the shared TX forwarding offload flag on bridge join
Date: Sun,  6 Dec 2026 11:05:02 +0100
Message-ID: <20261206100504.1409651-6-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206100504.1409651-1-julius@bairaktaris.de>
References: <20261206100504.1409651-1-julius@bairaktaris.de>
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

struct dsa_bridge is shared by the ports of all switches of a tree that
are in the bridge, and dsa_port_bridge_join() overwrites its
tx_fwd_offload with the answer of the switch whose port joins.
mv88e6xxx offloads TX forwarding only on a chip with a PVT, where it
maps the bridge as a virtual device, and on leave remaps that device
only if bridge.tx_fwd_offload is set. In a tree with one chip that has
a PVT and one that does not, a port of the second joining the bridge
after a port of the first clears the flag; when the port of the first
chip then leaves, mv88e6xxx_port_bridge_leave() skips the remap, and
the PVT row of the bridge's virtual device still lets FORWARD frames
of the bridge out of the port that left.

Only ever set the shared flag on join, and offload TX forwarding to the
bridge port by the port's own answer, as before 857fdd74fb38. On a chip
without a PVT the remap on leave does nothing (mv88e6xxx_pvt_map()
returns early).

Fixes: 857fdd74fb38 ("net: dsa: eliminate dsa_switch_ops :: port_bridge_tx_fwd_{,un}offload")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: new, from the Sashiko review of v1 4/6.
 net/dsa/port.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/net/dsa/port.c b/net/dsa/port.c
index f71dfd78bf7c..7ebdc9ce6b92 100644
--- a/net/dsa/port.c
+++ b/net/dsa/port.c
@@ -521,13 +521,18 @@ int dsa_port_bridge_join(struct dsa_port *dp, struct net_device *br,
 	if (err)
 		goto out_rollback;
 
-	/* Drivers which support bridge TX forwarding should set this */
-	dp->bridge->tx_fwd_offload = info.tx_fwd_offload;
+	/* Drivers which support bridge TX forwarding should set this. The
+	 * bridge is shared by the ports of all switches of the tree: one
+	 * switch whose port cannot offload TX forwarding must not clear what
+	 * another switch's port set up and has to undo when it leaves.
+	 */
+	if (info.tx_fwd_offload)
+		dp->bridge->tx_fwd_offload = true;
 
 	err = switchdev_bridge_port_offload(brport_dev, dev, dp,
 					    &dsa_user_switchdev_notifier,
 					    &dsa_user_switchdev_blocking_notifier,
-					    dp->bridge->tx_fwd_offload, extack);
+					    info.tx_fwd_offload, extack);
 	if (err)
 		goto out_rollback_unbridge;
 
-- 
2.53.0

