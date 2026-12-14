Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292674;
	b=z/gKhKeIB+egGGDJyiwLfxKGcIyLIqMNLmJ1Z4zSMYKzkLwPlGBTC9U82iCH1dZXrNeo
	 gbLa4EXFjkwGP/tABCEfjp/UrbwTmBHlMxYOpNqBjqosf0j4XQ5DAg2JAeRjFbJm8F46A
	 IbPPLHIQ0mNvIxvu2VONXyxkJX8AbrXuE0f/s3m9eAtQ9Bn2oAKSzy5EC5r/lHc1sDH6E
	 jC4kKpLLHOs/H66bsTCv4fT3VzKCswNcPlnoRG0PZQW4dzSwQwf/FmHFckL+nNcF9BzYB
	 nbbl6CHiEj2ISziW9yCAAPJkcH7n76aGCxbTOo6rDEmNpwncrzkGJ9mVra1zqT+XSSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292674;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=VxzSvy0zVFbj8kAp9I9Gw70kssLBURXKrQR3SIG5sU4=;
	b=NhBiq5bpL0Ursrue5daXvEev+ePmXG2Xl+uoiRxVace5evlU8bZdNXJ8oAXnHdcQ4ybt
	 mGJLcqTMzgM+3eqY8m4IlhXrlAmKugXF1FGOvzQ31Kva8P1ZqooeOWnL1HeRhgWkSyORl
	 +gCkvcA6DlND9NQ3kRYpMEk3fnrCNaYXBDWFxULnzV00qyPtM3JPw7Ji7W0bIqljFsZQf
	 2DG/afOimwkQsUZY/ACCDyVk9urvFhMHB2mRlbzBmDR6VQPh+T3g31RJDEuZmQhn37QrA
	 +JYK9cvtqeoFFSvZPfqPu5NhY21PcWDIPh3e982gvvg4Z4ne1KaJvjfsY5gFaSVsDEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=INhNnQ5L;
	arc=none smtp.remote-ip=209.85.210.225
Received: from mail-pf1-f225.google.com (mail-pf1-f225.google.com [209.85.210.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8377606A324
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 23:57:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8377606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=INhNnQ5L
Received: by mail-pf1-f225.google.com with SMTP id d2e1a72fcca58-8e07f81c279so116403b3a.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 15:57:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292673; x=1797897473;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VxzSvy0zVFbj8kAp9I9Gw70kssLBURXKrQR3SIG5sU4=;
        b=Eo+ZY5nNLiqiLja7LW06K79XpXkMN/iSoVotn9g9Az+B4QebSS+czuerh9AjpB6kzd
         JJozHyU8scMpPoCjhsA/UqoXEID1S06BjgcsE+8Q7Sw/B9NyoMoFtnD4EtpcVa/6AEhS
         T51FogrLUT/PcfWLD+QAN87kXBrd6ul1xP+WsdHzlL3LNW23iECWWYWV9ddt8xnWe2K8
         xFHtjtGwy1+Yiyw8txbIpDm44CXlOCGiEfYAl0ole27Xc3myjUVXIuqeMl3X4CYM2oxR
         kwv5uFhEmuPt92Yx1mBjRzdK2s7o02xaFqwo0j79sOgXmGOC3cZbKk4WfXdniGIHfQZZ
         KoYA==
X-Gm-Message-State: AB4q+uGJ7478iiEoe5nfViRkSD6SzMXimWnO3vYTZTKGxpoLSa71PHpi
	DeKRzmV3iy1HpptAs2XAvre9dOqQ1QG5uyuMcNQoxzf6SkjjJOlk2P6QS2C1RHPOujcpTADWjLd
	zhLzlM7zXb3+8rzzuhAf+Qzyu2uKiTatSDXln7xSXkhRVT5GVFvgN7tnidXrh37Bt4LbwGi0M4a
	35fASGa2cpSQ7SwiujG4NsId3Gi7niOOnB7PVlbOwFKe4unrprxM7X/AmSbJtKIC9xrhoNuysW1
	UwMM6tp0h4N84Hg
X-Gm-Gg: AZFdTZcjoNxPtwJFoaTHnDsDaJc+bkyrCqQHk4NsVzaGCY1hkYr7x+MVqT8aNyCc+3v
	1p90ul3niChXVhl+5tCNv3Y5aPbXtxLdxDpTIzwMU1UkskGooQgk04mWAKAtQjGMlStOekg41GZ
	Q97ENcg6eEh146j8/NwRJALZUxveYTmC5EubyQmd+xWusT+nB2YDzJFM1cNaGiD3X56hnAWG6is
	uAt4lWJFUCt8mwEqRPncPV6G53GmQASPNsLswbzYKLCDXqTdVcS1vpjgRe1UiGTsmWA87OwRTnm
	dwz9qKiwtyECZyCPOo/56ZxHua8trliZR60UfOpO3yS8TPMOIvm/aHMYt08PAKpQdMcdnR/L0kA
	fMjDCtwlO3zjqtwHOIJV/MVAsyE/CgKpNBLZQ6ojlVFPd8FqsPwASvHjrtD7HDHA2xNbfybkFae
	pfW7anfgGWqb0A5R+2tPtlDReeXTJ26Fju7jZIWeAe
X-Received: by 2002:a17:90b:5404:b0:3b3:9ce9:f747 with SMTP id 98e67ed59e1d1-3b8e9fe1615mr5488065a91.19.1797292673008;
        Mon, 14 Dec 2026 15:57:53 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b934a18e4esm32019a91.2.2026.12.14.15.57.52
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 15:57:53 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38355b03cb8so117728eec.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 15:57:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797292671; x=1797897471; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VxzSvy0zVFbj8kAp9I9Gw70kssLBURXKrQR3SIG5sU4=;
        b=INhNnQ5LrIMWpcwIgj3eKyQOb4UZGIO9f+a4habnBwMwn6s6HspngRlJfYG7X1+zLA
         ek2cRTTbwap4HbVV/4T0bEdNXNDygfEBzfy8Q+LhPpn8qj0BCKWWY35iVops6/7kxdVP
         vwz2jRREdUuFTyI6WHq2MujFv0l2pRizib/ik=
X-Received: by 2002:a05:7300:6da1:b0:375:ed63:5f12 with SMTP id 5a478bee46e88-389fc9655d0mr9576549eec.22.1797292671001;
        Mon, 14 Dec 2026 15:57:51 -0800 (PST)
X-Received: by 2002:a05:7300:6da1:b0:375:ed63:5f12 with SMTP id 5a478bee46e88-389fc9655d0mr9576482eec.22.1797292670100;
        Mon, 14 Dec 2026 15:57:50 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f9dcesm365332eec.12.2026.12.14.15.57.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:57:49 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Michael Walle <michael@walle.cc>,
	Jonathan Lemon <jonathan.lemon@gmail.com>
Subject: [PATCH net-next v4 3/7] net: phy: broadcom: Propagate shadow register read errors
Date: Mon, 14 Dec 2026 15:56:38 -0800
Message-ID: <20261214235642.3644989-4-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214235642.3644989-1-florian.fainelli@broadcom.com>
References: <20261214235642.3644989-1-florian.fainelli@broadcom.com>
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

bcm_phy_read_shadow() masks the result of phy_read() with
MII_BCM54XX_SHD_DATA() without checking it first, so an MDIO error
such as -EIO is turned into a plausible register value (0x3fb) and the
"< 0" checks in the callers can never trigger. Check both the select
write and the read, and return the error to the caller.

Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 drivers/net/phy/bcm-phy-lib.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/net/phy/bcm-phy-lib.c b/drivers/net/phy/bcm-phy-lib.c
index 4daafe246794..a8f01e3b465d 100644
--- a/drivers/net/phy/bcm-phy-lib.c
+++ b/drivers/net/phy/bcm-phy-lib.c
@@ -241,8 +241,17 @@ EXPORT_SYMBOL_GPL(bcm_phy_handle_interrupt);
 
 int bcm_phy_read_shadow(struct phy_device *phydev, u16 shadow)
 {
-	phy_write(phydev, MII_BCM54XX_SHD, MII_BCM54XX_SHD_VAL(shadow));
-	return MII_BCM54XX_SHD_DATA(phy_read(phydev, MII_BCM54XX_SHD));
+	int ret;
+
+	ret = phy_write(phydev, MII_BCM54XX_SHD, MII_BCM54XX_SHD_VAL(shadow));
+	if (ret < 0)
+		return ret;
+
+	ret = phy_read(phydev, MII_BCM54XX_SHD);
+	if (ret < 0)
+		return ret;
+
+	return MII_BCM54XX_SHD_DATA(ret);
 }
 EXPORT_SYMBOL_GPL(bcm_phy_read_shadow);
 
-- 
2.56.1

