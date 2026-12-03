Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796278439;
	b=yfzYkFSIwVk82qps/3jELzrMWQXQjzy9Dt+8HL0BEjzErpvAWIRKBD4IT4K62hSs2mTh
	 7BpyWlgDdGN6W3Xg2B/eoVNGkMkeqkiI/mt8u4T6glBLSqRR2dXHrFH5vRL1RtbM1wE+O
	 0tINjnGQHP/I/z8Zz3ZWdnwfolekClnNcifQlTlIR8ZJDWMUijay6qnBo7Mtz+9A+t0CM
	 y3dgm/tNl47J/WNddM4nXIo1IzJWA742KpjTeNkHvaDza1hRAD+H89I1Lch0Z7XnERHhB
	 0SYs8pDifCOppVbTbWHe4+tWVIlANtovEmPZKlviFnzHBScd/YPN5duRdbdWIQg2ilw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796278439;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=fvdTz3MyFg/Ftt/i49alKqetlPP8YLRxx5BcRUo0sBw=;
	b=Y45onq+fSk4f8ZAzYcQ84LVkRUR4meCIdW12xqQVdts7yfv3MfI5sRRWhBrDWlTMTcSj
	 Mx8vAc48sbl3EsauacoSQ544CtLe57dpM6a0cySXAHLgJCpqUJJLFedTTAXKd0IjWh6U6
	 O7KZBNKYl9rChyXlVKSu1C4qfY52kfWXLwhKXXXbtXyFvDfE5NWJP5XTYKv9NxT+dT25d
	 ATMBoP6d+/21Yq5XomDdL+ZTbmJdxaBDtuUOjKQWqqyQHXk9KMpsmHJ62AFG3NteulEKb
	 BAbY9SbxKOVSSBEb7Cq7nbW62mXwQNTnsRSVkU9ZyH1A7rBqUNnOTXWj+SZH9l9WZiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3D3D606A6AB
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 06:13:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3D3D606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94a440c3a02so413951785a.2
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 22:13:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796278438; x=1796883238;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fvdTz3MyFg/Ftt/i49alKqetlPP8YLRxx5BcRUo0sBw=;
        b=ZztM7LqkjKry4kfeqPGuo9T02Vdh/cCeymCerP+TAFV6fr8Q65PmMDYivQoG84G0iy
         DExDFDO5h/KLDJb40rZGqfthHqQh3GQAtKOHfeG4EYRa3Dr0ii7m1roBJVTX6wEmFXV3
         40UrYFpAAiFVXgnBbH7xnMFUpw1vdVNgjzyAQbxUly+MXIrD3nhqbAb8TRfe0rWm2QnL
         cYiwMP9gdenCSvCZxy9k9YLGW9wQPuc4mTyPmzb6YdvxndabGRgiT2GRKmg+TpKmToUW
         uE9M+pdEEDhRYW9ci1UxEWFR1qgVFu6karMYbpnFYutx5YJV8CwGdT6k5rjONHs5lXWr
         NvJg==
X-Forwarded-Encrypted: i=1; AL+hErEYQOyARWEdKI4iAm4nh/x/Ck7Z+1ogYJDOkr9LMBh2BL/Po3+/y+P/1+bSSEYFpYzXpzm1xn4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/knokMAw/XGifKNsoJ2mayk7v3xSnbGVtsIw2EhQoWjh7YFCGL
	UShSRYWQe4kQRWSWCzssWz/7cgAqYfVRpILnxLqDfdUSC6bNVulRUBZ8ox9W8ysfTqc=
X-Gm-Gg: AZFdTZcWwFB4v6R4eyw249QSpR/MOxj3OOzlzVwJXRqMMapLnqa/NgyIxXsCAJvzF19
	pLBDvTwQDARjLbDyJUq2i+am2jtGz7O30eR9Z0NdiYnyywWPQKIa21a+0ECOxtmVd1Jvvk35oqW
	Y9sSZ7bcECG0Sr5pScxCZj7toLK8FpiXxh21P4pnVaT5oDdZ3md/zy82JTGv8gXB6SJCttGsfhX
	nPlab21cyqILSlvBCHPstIFFa+/hrVnL9/9+HN3yBsot5LtNt4UXcwMTXhLQuQkJ3m1dari5eFJ
	SRujcP+O3l48tVKdXoVAqxn/gE+46jQYiX9Y2oKTeJRtn4qVNIFyCe853sRpU42ycSrVQgTQCtI
	pPFZX8WZbBxdgHpZbxEDvoScjdVHH7hUHNrtNyjPswcsomUwsN8DPiyuIUTedqcRmCvOtn6DSIP
	DCzneLqWnQx1jFbRGMEFxN2TkuXYe4Fh0hm8cDhpVlPUKNOqp/5kea8W5Grouk7zNwE0ZZ8wimD
	W96KT2OX0DlrsqnEbbq5DjJKKz6sUXYt9zO5roSYXzc+lK4k7jTHVsP1GhgZ9QMrrLGfByrEWUK
	0TEfU6cQrvUUZC3b8BpCoqKf5BdzSSR+rZ/mvrQhAwTjGP69Lvlyy2rt2vnCqjm/uQORIiUy2Jk
	uVFm5ThjYJUG2LMSiPqw2YNp/9YDEcurj3hOB7gIm8S4HcczTZeIR5+0evf0YbL9nPPXoFLwZ2o
	H5a2YqhKGq9PtmX0M84eD/C31a
X-Received: by 2002:a05:620a:4606:b0:93f:22af:cce7 with SMTP id af79cd13be357-949ba7cbc42mr8041798685a.12.1796278437957;
        Wed, 02 Dec 2026 22:13:57 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949ca98d9d6sm3077137885a.18.2026.12.02.22.13.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:13:57 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Thu, 03 Dec 2026 01:13:50 -0500
Subject: [PATCH iwl-next v2 4/4] e1000: disable EEE on a CE4100 PHY under
 phylink
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-e1000-phylink-v2-4-0a8f80515363@telaak.dev>
References: <20261203-e1000-phylink-v2-0-0a8f80515363@telaak.dev>
In-Reply-To: <20261203-e1000-phylink-v2-0-0a8f80515363@telaak.dev>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0

The MAC has no LPI support. phylink only disables EEE in a PHY when the
MAC implements the LPI operations, so the PHY keeps its default EEE
advertisement. With EEE negotiated, an RTL8211E blinks its link LED about
once a second while the link idles, and a link LED offloaded to the PHY
no longer shows the link state.

Implement the LPI operations with no LPI capabilities, so that phylink
disables EEE in the PHY. With them, phylink also tells the PHY when it
attaches to keep its receive clock running in LPI, as
eee_rx_clk_stop_enable stays false.

Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 drivers/net/ethernet/intel/e1000/e1000_main.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/ethernet/intel/e1000/e1000_main.c
index 1ac21f2c18b8..a8ca9bb95a8e 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_main.c
+++ b/drivers/net/ethernet/intel/e1000/e1000_main.c
@@ -1076,10 +1076,26 @@ static void e1000_mac_link_up(struct phylink_config *config,
 	mutex_unlock(&adapter->phylink_lock);
 }
 
+/* The MAC has no LPI. LPI operations with no LPI capabilities tell
+ * phylink so, and it disables EEE in the PHY.
+ */
+static void e1000_mac_disable_tx_lpi(struct phylink_config *config)
+{
+}
+
+static int e1000_mac_enable_tx_lpi(struct phylink_config *config, u32 timer,
+				   bool tx_clk_stop)
+{
+	/* Never called: no LPI capabilities */
+	return 0;
+}
+
 static const struct phylink_mac_ops e1000_phylink_mac_ops = {
 	.mac_config = e1000_mac_config,
 	.mac_link_down = e1000_mac_link_down,
 	.mac_link_up = e1000_mac_link_up,
+	.mac_disable_tx_lpi = e1000_mac_disable_tx_lpi,
+	.mac_enable_tx_lpi = e1000_mac_enable_tx_lpi,
 };
 
 /**

-- 
Git-155)

