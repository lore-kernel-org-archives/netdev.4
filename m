Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798249882;
	b=1peMMNrc90gCtUfrI46gIahU/NLM5ms5JZnhDrMpcceiSGck4dtYUCdJt3xcQX0lzhwN
	 IRDz4FnOgD7gKxmmFcYpI2OHflpxzVHcBF8baczq/MwDjXMl7NKEWyJ/O5AQbMrCFDQAr
	 Vab4RjKRxuY071N3sKYlGJotAwxxb65eNiX8dnwuUmX37Pk33XkWI0fCJewMlZGkZlXJg
	 qj8osqTCZ83uox3BvWCmUak1AYkAjbAE97SkmG0nybNnlt3lWl1vHM0G1zQaS+hnvJxrC
	 pk8fLTB3O4ilPAW2xMnqyPaz0UcmHopBWIrcxKUSpbPIz+kvWPP6Sna42lOD2vTLvLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798249882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=afCZRV26crGGO4we7ASNI4Z/5cCnQw7ESvyp7B4oxTA=;
	b=0e7gcnniEzl89nv62AJxU8e1sNk5sNggGthEgyUg4jm4m36PGDi2vXonUi85Mmhi3Hrt
	 fB2zLXpVTZek22qNl79W1VwchEDsrTk4MQY9w9KbvELaCVJmsqpNqAWh40/TxoFvbQpfz
	 17T1IMQZllP1Bo7sDF7mqNmVl3yZViLYZCw+KOeXKPi4Zy9SpJXVczz5250a8fHBPKhqn
	 WU9jSxwkVVEIfcho19aS97/rB9dPp6S8LkgfmXsUmXGGEmLSqmsHdmzLOykfzsI2asRxt
	 6uZ/5JomBiP67Pb96o/QXV561CKqk5YzRuE76CWyX21Ff2u6MPciJg5wVodazqaezOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PNQUu1Uw;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10DD7606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 01:51:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10DD7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PNQUu1Uw
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-3678f64d078so4915481eec.1
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 17:51:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798249881; x=1798854681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=afCZRV26crGGO4we7ASNI4Z/5cCnQw7ESvyp7B4oxTA=;
        b=PNQUu1UwVmg+ADpcNNcgySGOJdoxhmQ0mb8cmgjND29Of0WLhFBMHweTwLGfDK8mv5
         IZM9+nj+jz5I55b8ALJljxzhErNb8yTdLTaUHMKc9j2WDGRlHN+hcs6pPQAL7EqEtGx1
         xZyIprYJHhoMndO2FWRVBek+bHorDDruGu1X1kqbU1KzSioUgffDwvi7KcGmrUVLmPSe
         733vPm76pw5MctgHWKmVjhMDKHJwFQIf0++TXhJvuJw/id7myuKSKlLpKX5GeGv5e57J
         a3wN5YbRX3+UHSWEsGJ8tEMCs9fZC2OK5llCaFvi3Km0YLmlKz0+EZge8UUrcdKKs3b4
         P0Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798249881; x=1798854681;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=afCZRV26crGGO4we7ASNI4Z/5cCnQw7ESvyp7B4oxTA=;
        b=MzeyUhk9n8/n6i/3X9uTIylHO1W1hQV9WYuYYZsPrzz8XDb2NJjz6YAPVZjwxklZwG
         FG4UljDWKnC85D0F/3X29wqeAkYKWwKveNxpn9rFhrLz4CINE0boVc/XXDJuJEg6kiNA
         cu/ITho12MUJpNLPro4IR+hEyxAhS6TWKz/LenNuNRv40kIYl6WdqW1sIUCJmxHvPtAE
         zBm7hECwhOGRq7I4/sCuSwkTXkekx71fc9a94l8IopTofaLLi5yP3AjW4kAdPQxHiqOy
         Yo2tuTlRt8M5XVNXaiV6yD0sgMoMppNgxBywVjwhdU5AzA6kSeha3xzXl9B1A2gkNa31
         Eh5w==
X-Gm-Message-State: AB4q+uH5dSHNPRSnp/hlrn/EsH/Eb4oq9GiVaP+ktQc/ohUsADhOoXCh
	dXYAIUslXmoX5TrqKYxhX2I9xsWHDOD7LeLCm/HgOsVYynSLsm5asJfkAHQZweL80Hw=
X-Gm-Gg: AZFdTZe59Yr5LrfhN9oWnAUtbXo3UeD9AGOPSpBAE6qUC4ujGi0TA8Sf9W+wa09WjCi
	ta/MJjUL4Z2IGSIWmI6uvhlJg5oC8KuSH7AHk3v/hZEUprefBn0k1cdNGWhTT+5gSMRaNb4oTrO
	R53A7mPqloHIugcXu57qnAzU3oa80Kz7NnIWM7ks4tQdHxXBb+h183+npztaCKsdpPqUirLAFUB
	PBR05rcukPibEwpASyMYSk6nt4cGaq6KlUhPIUOBlqTwsGMV5tA7oaYoswAhCcCPI/XlA0Otwlk
	nM6c463rTx4gMGiEutp2UaAGTKuHvp9RPgOmk2YZwdQptehtZzy+ZEhh/ARaPixL8Sk8gv/qxqP
	TD8Ci1wl4P3Zx2yJ5CetcoNepZvTDnRmRzX7xdqhWX1fmk0nsxj76RYP4Ybo5rrdwIcWxA3B9IK
	C7enqsUV1xpqsGtQUQ3DqyFD2i3Rq1n/7YeBLHkj8ACOM7PGtGUf1AXLNT8EtP/y1sDm18ROsLx
	pUIIqko/n6cK/slN/9mXkCYlyZB7yfrOu13z9dp+Sipa1MUTT42FCBn6rNFfsjfm/Nlhx6WrPoe
	jB0xM3A7wuKofM8S8Qsok9dJDF7+OQPD7sNq5KVT7Zrc93e5L63lLgQ8TSABQUWdPh7NRbwhXO+
	s
X-Received: by 2002:a05:7300:dc11:b0:387:4cfc:7ea0 with SMTP id 5a478bee46e88-38b181e75efmr16987176eec.2.1798249880698;
        Fri, 25 Dec 2026 17:51:20 -0800 (PST)
Received: from server.lan ([103.213.4.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm24112674eec.12.2026.12.25.17.51.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 17:51:20 -0800 (PST)
From: Coia Prant <coiaprant@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew@lunn.ch,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	heiko@sntech.de,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	florian.bezdeka@siemens.com,
	Coia Prant <coiaprant@gmail.com>
Subject: [PATCH net 1/3] Revert "net: pcs: xpcs: add ANRESTART support for SGMII link recovery"
Date: Sat, 26 Dec 2026 09:51:08 +0800
Message-ID: <20261226015110.3693417-1-coiaprant@gmail.com>
X-Mailer: git-send-email 2.47.3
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

This reverts commit e42329945d1613c2b41da9642b855f4612d8ea46.

The ANRESTART workaround was added to paper over the symptom of the
XPCS CSR clock (PCLK_XPCS) being runtime-PM gated: with the clock off,
the SGMII in-band AN result was not latched and the link would not
come up, so forcing an ANRESTART on every link-down happened to make
it work on RK3568.  The real root cause has since been fixed by keeping
PCLK_XPCS enabled unconditionally, and the workaround is no longer
needed for the platform it was written for.

It has now been reported to break link detection on Intel mGbE
(dwmac-intel) with an SGMII PHY behind the XPCS.  On such a system:

  intel-eth-pci 0000:00:1e.4 eno3: configuring for inband/sgmii link mode

with the cable plugged in at boot, the interface never comes up.  The
PHY reports link, but the XPCS does not, so phylink keeps the link
down.  Unplugging and replugging the cable brings the link up.  v7.3
works fine, and reverting e42329945d16 on top of v7.4 fixes it.

Two parts of the commit cause this:

 1. xpcs_config_aneg_c37_sgmii() now clears DW_VR_MII_AN_INTR_STS and
    sets BMCR_ANRESTART when phylink_start() configures the PCS.  If
    the PHY's copper link was already up (e.g. from firmware), the
    result of the last SGMII AN previously stayed in that register and
    the XPCS reported link up.  Clearing it, and the PHY not sending a
    new SGMII config word unless its copper link changes, leaves the
    XPCS reporting link down until the cable is replugged.

 2. xpcs_get_state_c37_sgmii() restarts AN on every poll that sees link
    down with ANCMPLT latched.  phylink_resolve() calls pcs_get_state()
    twice in a row when link is down, and a link-up result can land
    between the read and the clear, so it can be cleared before it is
    ever seen.

Revert the commit now that the RK3568 clock issue is fixed at the root.
The ANRESTART behaviour is actively harmful to other XPCS users and
should not be applied unconditionally.

Fixes: e42329945d16 ("net: pcs: xpcs: add ANRESTART support for SGMII link recovery")
Reported-by: Florian Bezdeka <florian.bezdeka@siemens.com>
Link: https://lore.kernel.org/all/DNRC2FBY4452.2BZXRJMCL6CTI@siemens.com/
Signed-off-by: Coia Prant <coiaprant@gmail.com>
---
 drivers/net/pcs/pcs-xpcs.c | 35 ++++++-----------------------------
 1 file changed, 6 insertions(+), 29 deletions(-)

diff --git a/drivers/net/pcs/pcs-xpcs.c b/drivers/net/pcs/pcs-xpcs.c
index dfdbde37538d..a1f7817b571a 100644
--- a/drivers/net/pcs/pcs-xpcs.c
+++ b/drivers/net/pcs/pcs-xpcs.c
@@ -765,9 +765,7 @@ static int xpcs_config_aneg_c37_sgmii(struct dw_xpcs *xpcs,
 	 *    DW xPCS used with DW EQoS MAC is always MAC side SGMII.
 	 * 4) VR_MII_DIG_CTRL1 Bit(9) [MAC_AUTO_SW] = 1b (Automatic
 	 *    speed/duplex mode change by HW after SGMII AN complete)
-	 * 5) VR_MII_AN_INTR_STS = 0x0 (Clear CL37 AN complete status)
-	 * 6) VR_MII_MMD_CTRL Bit(12) [AN_ENABLE] = 1b (Enable SGMII AN)
-	 *    VR_MII_MMD_CTRL Bit(9) [AN_RESTART] = 1b (Restart SGMII AN)
+	 * 5) VR_MII_MMD_CTRL Bit(12) [AN_ENABLE] = 1b (Enable SGMII AN)
 	 *
 	 * Note that VR_MII_MMD_CTRL is MII_BMCR.
 	 *
@@ -775,14 +773,7 @@ static int xpcs_config_aneg_c37_sgmii(struct dw_xpcs *xpcs,
 	 *	 SR_MII_AN_ADV. MAC side SGMII receives AN Tx Config from
 	 *	 PHY about the link state change after C28 AN is completed
 	 *	 between PHY and Link Partner. There is also no need to
-	 *	 trigger AN restart for MAC-side SGMII on most devices.
-	 *
-	 * Note: While the DesignWare databook states that AN restart is
-	 *	 not needed for MAC side SGMII, some implementations (e.g.
-	 *	 Rockchip RK3568) exhibit a timing quirk when integrated with
-	 *	 phylink and do not restart AN automatically when the link
-	 *	 comes back up. An explicit AN restart is required on those
-	 *	 parts to recover the link after a disconnect.
+	 *	 trigger AN restart for MAC-side SGMII.
 	 */
 	mdio_ctrl = xpcs_read(xpcs, MDIO_MMD_VEND2, MII_BMCR);
 	if (mdio_ctrl < 0)
@@ -829,14 +820,9 @@ static int xpcs_config_aneg_c37_sgmii(struct dw_xpcs *xpcs,
 	if (ret < 0)
 		return ret;
 
-	/* Clear CL37 AN complete status */
-	ret = xpcs_write(xpcs, MDIO_MMD_VEND2, DW_VR_MII_AN_INTR_STS, 0);
-	if (ret < 0)
-		return ret;
-
 	if (neg_mode == PHYLINK_PCS_NEG_INBAND_ENABLED)
 		ret = xpcs_write(xpcs, MDIO_MMD_VEND2, MII_BMCR,
-				 mdio_ctrl | BMCR_ANENABLE | BMCR_ANRESTART);
+				 mdio_ctrl | BMCR_ANENABLE);
 
 	return ret;
 }
@@ -1111,18 +1097,9 @@ static int xpcs_get_state_c37_sgmii(struct dw_xpcs *xpcs,
 		return 0;
 	}
 
-	if (state->an_complete) {
-		/* Clear AN complete status or interrupt */
-		ret = xpcs_write(xpcs, MDIO_MMD_VEND2, DW_VR_MII_AN_INTR_STS, 0);
-		if (ret < 0)
-			return ret;
-
-		/* Initiate the next round of AN */
-		ret = xpcs_modify(xpcs, MDIO_MMD_VEND2, MII_BMCR, BMCR_ANRESTART,
-				  BMCR_ANRESTART);
-		if (ret < 0)
-			return ret;
-	}
+	/* Clear AN complete status or interrupt */
+	if (state->an_complete)
+		xpcs_write(xpcs, MDIO_MMD_VEND2, DW_VR_MII_AN_INTR_STS, 0);
 
 	return 0;
 }
-- 
2.47.3

