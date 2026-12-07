Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666440;
	b=OFtTsALTRdGbCI2vqFblOeQf+wCtXUdIIspa2JmesqAtJfCv1KgPGHpf4BaKXDLPLzKN
	 G51cue0XIy7MiT/7y1zjD4SCCkX2+juiipV54GWVkFQm1LtRSAhQg0/Tp2TxRNL+wrfZV
	 ENXR4g7Dgbv9mh/wD/YYEf+e5yIgvGkpQ5JtjfsA8eL/AT+F51u7mGbKWuPzVSq5CjG6Y
	 OzE8poHVrfacBQpkB/Bcygz7yCdnGMUQxTjVowyGaAO43eRyv6sJ32RmzEErjTZqqXHvg
	 Ph8kyBi37WVAR6oFv8Mc/sy9ocFFzpiVJnHFI0hHwkYc2ZILRU+TLCnPODY1cK1FQWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666440;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=U/q9J++6ISYB2SRvvd0nm3qsA7N4Us8r1l8oufkump0=;
	b=h6w9RezReKqT/E6MIVvwH6sh/4fb9xlLMROZNU02ibx0w7mGGpU+a/fy5id0Im7HnIP4
	 9Msx2BradUoIZq/HOJj8RtqyTsIbdNE7Kll9K/sgMsE6Avko287+s/axjpQcgQvZCNWw1
	 MNJxWnPQxCcpa7C3/TBCLo5z2jVWgfMYprpGSU4O0AkSqIFXmyPCI5R20ERLgUKSArBDr
	 LY8ThqdwOlNpL3cTqJ9DZqXgP1R23wbLOR4jfaCPGtgO2TAMZr1pfYRtohLjz609T+QQW
	 ugznuneyB6I9U7hsQ48xMUTYhkbBIJSxdsBbLtqoH7bI/7FVQsYILr/SkuSLcVbgXmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WwOnKqNr;
	arc=none smtp.remote-ip=74.125.82.227
Received: from mail-dy1-f227.google.com (mail-dy1-f227.google.com [74.125.82.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12505606A330
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 18:00:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12505606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WwOnKqNr
Received: by mail-dy1-f227.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso8014589eec.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 10:00:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666439; x=1797271239;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U/q9J++6ISYB2SRvvd0nm3qsA7N4Us8r1l8oufkump0=;
        b=sT29Y3pvPV+OL8nmxpWeoKwK4IK89R2FjiNpbqFc0plpmv0iJtWOkkzbWcrcnO94FE
         7knpDUBcawBCe+QMR3hSN+EK+8Tc7omDpzAZd73qSGEcPlqxXtK+I/A5LPZLwQcLfonx
         AU5Rob7A3rf25LrxgWaE+/YcPRgAxGY0rB9HWDGF2LgFnLPDRil5mO1EsQlWU1venGj8
         s9OVpvFKNe7agmNitqlaIuTGEKHkuVE9f9ebLevfNMRChoZLhrYpyi+VDq7mul/wb9Cc
         FhI7BYUuSUAQw+S2QFGNCKzcdhnPcudeBuTHeJdRtCs8qdfo/NMQC5FAQkohKNWVqNHf
         Gibg==
X-Gm-Message-State: AB4q+uFuhFbdMRgzYKj3mj/TKx1zqaQRZ44awhbj+TBkvFhy+H/0rxo/
	uxCqEjHZbJ8r/nys4dsP93WP7f8+j+hCvRox+3qE8+eDIwlXl3eqCECzEh6dASA5UFN+i1xj8FY
	JKVjXo2DGs/sSISCAL2WXH9nTK7KaT/WkPjgbjsdq9aeXzCEbFtNlHiOQHxyigQ4dddDpyHZ2Nf
	m4+paepUoNsT0tdxdh2t7mVp3PBABXU9suomYLGpjmGX04K59xwBr669NoXcUlAGkG8IldfnU9v
	wSGLPY1I1kbP9Cw
X-Gm-Gg: AZFdTZd6e+d3yCGqHRUnkXQFjYPtMMWyd1+WtolCE2pi4vtPfX8vZkIrvOpqPMAMfIO
	bpXM8l9uAGiLa8zVBndZJOoPZUAhkaeF3y8FXpQiegqgq5gZqP4a/ouwFEoFnuQt++TcvMReMCy
	tWqh9n/OmWrH7YXfoHciBEwKHq4s7ev8AvRQ7v7RZeZtZgGRJ5IOxmvIS3/GYO7ERrnfqYtNufb
	putrKljRHWA8w67eYxubFM6CF8xY1iKhPwbu9GxFWa6hGSStJtA4Uz0Dm/mbPYQEsrXUMuCNJNN
	sHInqeeRr8ghPv/O0O8aRw+XpIVmw87xsTQdryEAjw4fvxUf/VtStDCn/QUp5QbpV5vjP21JEh9
	Q3x81HQwJiNIt/iUVtCou/CFXcCL5orO4I3kfKpCfqVhf/7yIfirjAzEgN3hrfBDJDD+sTgW1Qo
	KzPMtkXTRfWSE7oZ1hjbPX9HJWf3+IwS4IRczzeVGJ
X-Received: by 2002:a05:7301:907:b0:387:4cfc:7ea0 with SMTP id 5a478bee46e88-38751fc90e6mr12183482eec.2.1796666438671;
        Mon, 07 Dec 2026 10:00:38 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-27.dlp.protect.broadcom.com. [144.49.247.27])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-387521d5642sm1800303eec.16.2026.12.07.10.00.37
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:00:38 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so3311293a91.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 10:00:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796666436; x=1797271236; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U/q9J++6ISYB2SRvvd0nm3qsA7N4Us8r1l8oufkump0=;
        b=WwOnKqNrpZozIBqv+QFqKVpmGjyEgW/oeEs7LAMv5DEDxVd7zWvzRsy1NqNvNgX6ps
         SNugzKtZMtbT8gBq3h1fsk3Nfy2/fSMg43GGTp20mGK7fdtA2GIle7QZohyyMe/jeKda
         dArbDLd4ICHX8DDCbCIiXmb1Gar34eAkEDc4w=
X-Received: by 2002:a17:90b:4490:b0:3ac:7556:8eed with SMTP id 98e67ed59e1d1-3b5e0626070mr9928320a91.44.1796666436323;
        Mon, 07 Dec 2026 10:00:36 -0800 (PST)
X-Received: by 2002:a17:90b:4490:b0:3ac:7556:8eed with SMTP id 98e67ed59e1d1-3b5e0626070mr9928263a91.44.1796666435427;
        Mon, 07 Dec 2026 10:00:35 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de1397c685sm6457512b3a.55.2026.12.07.10.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:00:34 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	Nicolai Buchwitz <nb@tipi-net.de>,
	Doug Berger <opendmb@gmail.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v2 1/2] net: bcmgenet: keep FCS forwarding when exiting Wake-on-LAN
Date: Mon,  7 Dec 2026 10:00:01 -0800
Message-ID: <20261207180003.1342136-2-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207180003.1342136-1-florian.fainelli@broadcom.com>
References: <20261207180003.1342136-1-florian.fainelli@broadcom.com>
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

bcmgenet_wol_power_down_cfg() forces CMD_CRC_FWD on so that the
UniMAC can match magic packets, and bcmgenet_wol_power_up_cfg()
unconditionally turns it back off and clears priv->crc_fwd_en.

That is fine as long as the driver never forwards the FCS on its own,
but a following change makes this depend on NETIF_F_RXFCS. On a
successful WoL exit bcmgenet_resume() does not re-apply the features,
so clearing the state here would silently drop the user's setting.

Derive priv->crc_fwd_en from dev->features when leaving WoL and only
clear CMD_CRC_FWD when the FCS is not wanted. Since NETIF_F_RXFCS is
not advertised yet, there is no functional change.

Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 drivers/net/ethernet/broadcom/genet/bcmgenet_wol.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/genet/bcmgenet_wol.c b/drivers/net/ethernet/broadcom/genet/bcmgenet_wol.c
index 984432952963..ff34c4df4f4a 100644
--- a/drivers/net/ethernet/broadcom/genet/bcmgenet_wol.c
+++ b/drivers/net/ethernet/broadcom/genet/bcmgenet_wol.c
@@ -223,7 +223,8 @@ int bcmgenet_wol_power_up_cfg(struct bcmgenet_priv *priv,
 	}
 
 	clk_disable_unprepare(priv->clk_wol);
-	priv->crc_fwd_en = 0;
+	/* Keep forwarding the FCS if the user asked for it */
+	priv->crc_fwd_en = !!(dev->features & NETIF_F_RXFCS);
 
 	bcmgenet_intrl2_0_writel(priv, UMAC_IRQ_WAKE_EVENT,
 				 INTRL2_CPU_MASK_SET);
@@ -248,10 +249,11 @@ int bcmgenet_wol_power_up_cfg(struct bcmgenet_priv *priv,
 	reg &= ~RBUF_ACPI_EN;
 	bcmgenet_hfb_reg_writel(priv, reg, HFB_CTRL);
 
-	/* Disable CRC Forward */
+	/* Disable CRC Forward unless NETIF_F_RXFCS needs it */
 	spin_lock_bh(&priv->reg_lock);
 	reg = bcmgenet_umac_readl(priv, UMAC_CMD);
-	reg &= ~CMD_CRC_FWD;
+	if (!priv->crc_fwd_en)
+		reg &= ~CMD_CRC_FWD;
 	bcmgenet_umac_writel(priv, reg, UMAC_CMD);
 
 	/*
-- 
2.56.1

