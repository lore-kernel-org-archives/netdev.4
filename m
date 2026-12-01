Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109703;
	b=uk6qEOWx+1r/hKGwSPukMWvowkP7hN5cE3bACBPgWDfhihAljiHprv39JQ6Eo0oKXmMo
	 Q/qe0DykJF6A3KOfMtSt9WAolyfOdwsU0DaTn9dhC0sdYEdI3m0khEI9iOG2f1H3Y2XFG
	 AVTOPVv6FyHoDVA5Doo6FBTN3IB6XwbDsXO1VSi1CbbdOUbERx+pzSGy9x2YbOQqjRvXq
	 Ti0DpomsMP+cgr3prY/Efi3kzQY5zoMaNNxLIYXY3VLCehEIC9dsyB5Equo0XbjHpWzaS
	 5X0kDoLBUuQOL94UWXN2LGBkEvLIBbDJExfAABFfLQa70h9g3OWao4i/4w/P7+PYaWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109703;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=e1I/E/W0/0Dtj2T9W0RF3db3FuqpkIYp8YDTVPShuaY=;
	b=T23DP7J19WL8QRo9jXKTqSVBLTWRnMqKa84WQp42O7KuFrUoPISKtx8tGZQYGvnXHGYk
	 Uz8H5+m94WxcU4u/ptRk33cLXX7Xr7lFjQ9fnH2gLxTQT6LYQf86jUZNO7/regyzt6W92
	 Z8pg+wKHfRwftxrUE3bnw2tJZkXwhs9b2gFBlNnFWNcwP1TbRAkjLnMVo/+KlYLtKAsNE
	 ysZAtRx33q+Dqexh5fJEr9TgANz/B0c8d9SI5lWlWQcfnlOQxeBFHYsBrYpajKYPy7RqX
	 TWWeTHqq/paxP8q/rwHezGlrnd6Vw53NMb4iPEhK0eGPYnKrtso3BcSd9EGpqSkROXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 080DF606A333
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 07:21:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 080DF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4f4095a7aso101241807b3.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 23:21:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109700; x=1796714500;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e1I/E/W0/0Dtj2T9W0RF3db3FuqpkIYp8YDTVPShuaY=;
        b=ng3OVUOV55uO4V5Ga62OjhEXlm3g4MNx7fYAEZ9UNISVGLm700DPilGquNYSZ4kgrf
         xlu7tJECE7iosEL+0dkYiD2N8gaM0iTf6k66cnKDCX7OdEP8ewgfJYgsvwZo4lNp7yM/
         rsoUCyUIeSyrP+0bgjP09bnnXGQL2WkAXnQlRq2BesStoXbGvJGtm3HYSx6Q7un8CfLd
         HEzJsdUsXwCug0R149refml3R+Gj93rDedcfV37hJUpcTSgUBn//jFxvFmUJT9VI8wXX
         2BEfWqKT0D9f2B1RiHPpDs9PJjnYR4t5SwrdiCoAFaRAsO+cBykCHs5zx3NwmqWn0opG
         6pUw==
X-Forwarded-Encrypted: i=1; AL+hErEXACFz6MyvTzx2fvoKYT8NXH9Cc2ZDDkyD0csvx6BtN/q2aXo/RyXO7FnJfkUbXt033b38ez4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Va2AGOeCzPZQltX+6tkQIcs0c3nFQcXcvGm3fOE2lCNpt0rt5
	biKMvJXRZkm+MqgEe0fr8VxdpYbkoY3n3DuL8ayLquWxwTjl/B2umi0S
X-Gm-Gg: AZFdTZf0dM4KObDwyMT530Wk2bfnayxOEi9xZX2xfYxh6k6T9aU9cpHwwTejktJx5ag
	Syy0Lxe25Ntf0s4YP+YhNL/4GDIprc1GYeyIsG97hSPqylKI2W9jc/o7jfaoonXpPJfDoLLper3
	ZPL5wysP8rDkvu4k856YHXIA9iQN2Ms8QYV5SXHmjNVAZCMY0GDBfIcddFl+/ZzeFeEk+xgPwxD
	LPy7A6+XOF0gcKWSnH10uH6rWD7m4CKvRWhk92BFe2z4Nk2L5rBMt/9fSvfaXhyi2XCOgdvBt5K
	KPBqi1EwgqkvnXGyUNESNCWo+L7VNj9pdg3200oi5x7uA70K90feug8EyZqrRBEH806W7xsFdue
	rrBY0ve+vQRgD3L2GoVC+v+SOpCnuQ/pg8kp5akcTTTsyYywMsy6cdKYqew+C9NFFt6E6MwG4Cg
	dVnSgpE1l3CMHaiHIi9nPehOYEyLPJOxh4SEafin+hY8gAFTSCZEisZY8auTjclBlrRaq/h04O8
	55Cbh+zD4Lw079cz8cphaHFXMR3qvEbs0Om+i+qRmHKKWgw4OZPpUUaAyvl1yuFu+htbVxXw5sy
	uRmmo3N2m1vH5SZTtx5KSv7K6F6vIx6hVkXwMuP2qvGy2WwLBnoYCKRagOhTFKsVImcEM9VXacV
	YBdcT1KMP/S0FfXX/MTZAIs5tqxXwBYl1wW2dvr+cgwWm0U0QZFW+DYoIUTMGGiKc56QrOcafnl
	HFKgTxe8eT4Jkx1rEB2mihFUk=
X-Received: by 2002:a05:690c:2a87:b0:8b3:3fe5:f6b3 with SMTP id 00721157ae682-8b520537719mr163399887b3.50.1796109700161;
        Mon, 30 Nov 2026 23:21:40 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52028c7f5sm141501177b3.12.2026.11.30.23.21.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:21:38 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Tue, 01 Dec 2026 02:21:20 -0500
Subject: [PATCH iwl-next 4/4] e1000: disable EEE on a CE4100 PHY under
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
Message-Id: <20261201-e1000-phylink-v1-4-21e6f1c816a0@telaak.dev>
References: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
In-Reply-To: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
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
disables EEE in the PHY.

Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 drivers/net/ethernet/intel/e1000/e1000_main.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/ethernet/intel/e1000/e1000_main.c
index 60ccfce3c889..914482f5256e 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_main.c
+++ b/drivers/net/ethernet/intel/e1000/e1000_main.c
@@ -1058,10 +1058,26 @@ static void e1000_mac_link_up(struct phylink_config *config,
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

