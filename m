Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425257;
	b=j1T+ezeKFFNHuMVlPWLEdbOsu9edJLtD+94zgxLDMq/5OguLhhD6C8iHBQ3KeoYBWgrx
	 angDIl7mEcBJ0dcflt6mSsZ7i9K/X4a22p2qzrQnGuPYrV6gZ9wAbGTQMOJq1EVskGXR+
	 hOfbtPgPLhCfA1w/lgv6qa/gcVb+Jez49e4mQrP0WmOmGIcC0xCgbiBUNTa1aS3BgJsb/
	 kTaM9rq1jKZ0OqDQ0Qq2BDQ7BBq1jtd+CrYVs8VQEuBJaZO90enTPSlNeDsD1MN54jkeJ
	 yhKm1u4vlB8OVIFIHaIvBe8n7XuYfHvAtYtJs5ipK/nHdtwJ2xlg8wtCpyaLgC+xqnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425257;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=Djrhr1RkcCywhfp/KGK8CCjktZp1VmRzaZbVoumHDmw=;
	b=R5TiM8KBzC4Yhjn5JqJ+WPzEb5d8oi4r84AtriBX9hgDC0VPN21+SCoIK8IsuA+OFTga
	 kX8IXF8Ba9njZl0g0M+PzRTbL4+9WLgEjRfq2gBuBNBngtn4egEhtDUMQFIKLhtvKtYKl
	 IgyOfd9WvjBz3PnPVpDJyYxcuG2b3dwtF2HhqN6QT3G2P3B9dVSQVgQqDgW89eTwfAMQN
	 J31zmPHDv6Rpyh/hZ7NSaPgwbRNJf66nEtqHsp6cAI2eneq6rP7ivOSSmNXvIzfTqD+Pj
	 b7C7z9D3vU5tWOK7u3g4D2ujD3LymSuEl4bCkM4XvN/OWEMXE/xD1+zOP8NZbLpBaVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ehFpzOz5;
	arc=none smtp.remote-ip=209.85.128.226
Received: from mail-yw1-f226.google.com (mail-yw1-f226.google.com [209.85.128.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4676E606A338
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 23:00:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4676E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ehFpzOz5
Received: by mail-yw1-f226.google.com with SMTP id 00721157ae682-8b4e2ec4b42so8678917b3.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 15:00:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425256; x=1797030056;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Djrhr1RkcCywhfp/KGK8CCjktZp1VmRzaZbVoumHDmw=;
        b=xIQq2EbLFPJEIxnOkz2HbMadABbC564QZ/4FT2fNTJ9nl0FPpNap6PECKRQ19Vkw/a
         vqnrHY+zHsr/w27URfbuH7lAnH80A+na+rLQZvVCyJT9HL1PQLlJR8N7szlA1VichP1m
         cK7ietm3TcGbusNxwKF081j2ZwwsXjNqtXF6VdxFN3o976WuoWLzp14+gOO76c3kONY0
         ltFBwp+1wLeSa47ECnialDqi9uI6RLzyqZdF3rUOQ8MiJEozzQuHD5KxYAGcJwZAUl1k
         CuE6wutZaDxN9lYpptyus5ahrjbg99BpUOp1RDCuLg3luxpJjwxylvToMyNARmfLLgZi
         +euQ==
X-Gm-Message-State: AB4q+uE1gId0MiYEmLhqs98w21uELmj5Rt2wvAUlk2TfpWk3qWTtdWNO
	w3/BgxFKdr9hiZzlpVyjo5lt9EhHmyt21L3R2KulzGydz96bAIIBtxkN+OT17ryBEghbBnkqh6h
	65jO/8RgJBhuIoSEqr/SsY0DQMdfhCYm0NedMod+NgiFynZ+1MAYdxg5X5NoVB9tYTzxwQ936FN
	g6n/CjnGvERkCmiOCy1j+O92zHKLbxZcHH9hLS3Q7Ov39X0K82aPTYB1sTkILNcIjAa59soAUhn
	GVPldi7dFYaKZvA
X-Gm-Gg: AZFdTZeOWmbfYPzmhfv+9QnGS/77Tmnj4HN0XyiHVON9RyGTPvpLOUL8AZahW35ytI3
	ykiF88md9nTuTgCy8h/TkNCgsMTHNXytUF0tDT+NFDFvpQSsDv4L1eV08kM1rYzQc3o6yJVvuZs
	ZD8Mk9cHc6f+lZ/a6raFh0FgjwCeYS49Eoy3cwJbeQK+5n4GKC2NmfNqL6MxlHfEmUiW1uDWMDZ
	znRa6MndP5b+OSTU7sru09EpmldpR9Y6HPbJFoRqDupoGhxG9AQqbGPjDTZM6Msuc9x7OMGuI8y
	p7rmCX5GPLG++2mQOfudXzgPaUue3Qhti50W312JpigHaHua5IBBCQ/pn3HKGtx/hFAufMhxdNG
	HvALaf3XPPpPqwgq/+ZVsVEAv++G56r7AZWiSQOcK6f125FIMiw+4p1qGtQd8hJ01bilsI+Oos5
	nUZiN6ZzC6q3rnUiLOiHtz3XtqbbZfv9y+DeXoWuS+48Q=
X-Received: by 2002:a05:690c:6e0f:b0:8b5:6873:52c5 with SMTP id 00721157ae682-8b659dacdc1mr21198227b3.5.1796425255977;
        Fri, 04 Dec 2026 15:00:55 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 00721157ae682-8b66066074csm181877b3.43.2026.12.04.15.00.55
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 15:00:55 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-387504b29bfso4241760eec.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 15:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796425254; x=1797030054; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Djrhr1RkcCywhfp/KGK8CCjktZp1VmRzaZbVoumHDmw=;
        b=ehFpzOz53s6/XlNrn9EoI6oVMpCKsG6BzKXS/j5o81gqY51k+vJ3p2Zxdmxlp+aLet
         go1fCGm+VM6dxi+IbC5v0ILH30+X6VzIprGlNdQqg8gQwn2ufs2YcwDvRG37rpso7T9s
         Zbzt1ORPw0dxK87zUb0AeloQjq95OODJFq6a8=
X-Received: by 2002:a05:7300:4fa5:b0:384:fe97:8ccc with SMTP id 5a478bee46e88-3875216ab65mr3336565eec.29.1796425253790;
        Fri, 04 Dec 2026 15:00:53 -0800 (PST)
X-Received: by 2002:a05:7300:4fa5:b0:384:fe97:8ccc with SMTP id 5a478bee46e88-3875216ab65mr3336506eec.29.1796425252822;
        Fri, 04 Dec 2026 15:00:52 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm11719545eec.5.2026.12.04.15.00.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:00:52 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	Doug Berger <opendmb@gmail.com>,
	Nicolai Buchwitz <nb@tipi-net.de>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next 1/2] net: bcmgenet: keep FCS forwarding when exiting Wake-on-LAN
Date: Fri,  4 Dec 2026 15:00:47 -0800
Message-ID: <20261204230048.3554713-2-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204230048.3554713-1-florian.fainelli@broadcom.com>
References: <20261204230048.3554713-1-florian.fainelli@broadcom.com>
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

