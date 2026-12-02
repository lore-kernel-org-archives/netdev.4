Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205524;
	b=dsmbt4ihwPd9XBJmziTopzLZP0BUEOJ5RLTELJKc6qS54znj+OpFqKhQHz89oxs45Lo8
	 ygbO2Ji7QUx04sw158FhtTpFkmAFvkeOSnJZSxbjGifqwVLhWESWIk8Ruj6/LNzgRt97A
	 gzLTen+Jy/HaUCKyeVFgHOKQGeIC/gYPxfIxNbVCvVwiXWz4p4Svn1L7GjCzzGXmLRUV+
	 KsLkhwlw6Mf6/rnzHnsUnmXONo9Ar+Mhf0kHQfjqM3jXITI0gqUSDJ9NA55g1S9y22EKV
	 KNdnRZM2IeuFMuuE1j30I14gQNdwiNriYCVTUCGFse6/DykB/+8L7Opayd60L4sCuDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=S9nFijlCPR0S4rTZQ9glqz2XmLU7ac9xX26Lc3g3jKU=;
	b=Pw6++hFRjYse35l8zkL4HvzKsH0EiMKTUAKlc6pZgCcCKFRy9SohaIJIV4MYsLzMzqVH
	 ZDpWdr7r6OoueMaBMD36Ws6UARcQHZlfvgHOPTnHnP2qC8Thy36lZ6O2zpN8SSL4TqEQq
	 4EJ8nX31+Y8YLvV0tmYs6pL6Ic1oILSXsuaIBo2Ua+96sxWbheuPKpdQE5gQSBYZyb6Ax
	 IfWFJiBjyg9zzDjigTHQ8eUFmOu2+LxV8Ik2N74FHwoEk1hT2RF8JUeQSHjCuyPwQmVdY
	 AG82yy56Lx6JTjmjcd9f+PTN6ql+qJEIc6RrRh3HW9QXaVT7EopZ8Hsl1TO+ixdRzrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FT5FQqdT;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83EA4606A31A
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 09:58:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83EA4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FT5FQqdT
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so2255053666b.2
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 01:58:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796205523; x=1796810323; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=S9nFijlCPR0S4rTZQ9glqz2XmLU7ac9xX26Lc3g3jKU=;
        b=FT5FQqdT54X2x5ltwUGKnTzv8ddKHPgKrxV25U9//L7NnRQVoRib3OCcjRBs6XY4dQ
         GkshjgjWMNpqabeyaQ5zDJ/iMkT+m21kUoYf2yah3PXxEa50EPGJPnPM8DUxQgCzvfvK
         l5AevlwCdZT47dd3+Vvg2+zKMGEIUiPY2bzTVPsdpxh9XYu3nZrrvBwf7dHt0WSpNVg1
         8jlOs+qERiLEB0rHdNUVHygMACq0jhpDUJK+h/Px2+XRRvEzL0SCpH0tRjdnNwhnNhbZ
         y5OKfVgJr+cjqSVE9iZbPqSexqqK1PnXrbyU7iNqd7cPBvrlenjpM81bkiXuJtZMPghF
         sRfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205523; x=1796810323;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S9nFijlCPR0S4rTZQ9glqz2XmLU7ac9xX26Lc3g3jKU=;
        b=vrEPqdsPVAmmBH4HdcXLCG/DAog6xZk7yfcuIRGd0TOBcieJ+E1T6Le+uXml6aiogJ
         FUfGxMKOLyx1DFZAHJB00p+Vy800yg3Sa97Sx2GZdE4/ToqPKcEzpOISAUJiQrBiZ+Yc
         kRZESQu9ftLmydAo3wW1eUCBQHUQsRFtrQqyp8m2E9sVxpGF/JR+jisYDF9vIcVITPNs
         Y35olTvMkd5eAT0Dnkn3n/2VPGOvni3Bgxy/AGb2vBxqfTF9bjD+27WUzk8axKUbzDL7
         hjySqhkHM9Zzz/F3c4YumU0PET0AyWoyboYWRLIKCx7ibrTdx6ZU76+tV9jRA8pzmO8U
         RlJg==
X-Gm-Message-State: APuU4Z8MxnxKru/Gq6RHRT62R0Xessqr7u6+CbD3HynGYijDSb4rCfig
	K7St5Ji/lBeR68EdaVMQAK/5nYDPRl1DT2J5BTZ9UFt57xoq4Q2L7ncDBWhJx557
X-Gm-Gg: AZFdTZfAW+MKsjWqIfZIJEsvjaJzzrvNOKcnt7SvpyZ3M/Pz2S40Qkg7cG/kzU9hiBj
	P19V/F9a6mng1QIil83k1RxczK+XEu/80iqTDOO6UTxZ/Fhxf1Z17nfRKG9uf62hPdhb8UOP/ac
	wJv9d8dOuEjwP/xOsHZMc23Mg4etFXl4XfyL4x22SCvApkA32FrSdg4FBYEn7+gQweMoT8jmCKC
	N4bAkdnhSaZUtpaYgJZej7U8j8T0daEOu3IzI+aI2c0GwTbpWWlU0Qe0pVDOQAbFfdxKMWjRfdt
	Hmh1ADyO+XAecgBUOo0WAqvnqSO776ZWpruSwojEQTSQudUPEVbxtlQ9qjufERRMN387jKl4Nsa
	KZMfB2TrGZveB2/R+BhvtLnbQqFYN34hNeBBf9n495DEkJSJjsCiJhyxn/VmKHsjvtQbqWke4nN
	piVYDRANA2MwBuPq8GbEsvonxNhO5rnmuSBT7Q9S8cb2kx98jF6XE1W0Au+Wdwcx6+PVyYbn7uC
	YEcEAB/oKUjjT/8locw0fY9ltgSNiWBkpxy5G1ucehME2qyMLBKo4bRKo6Jd2ExBMdKmEx9fXOR
	lveC6T/ORlK0JFtFdsnukwI0Pfo1K+DABDnAdk73
X-Received: by 2002:a17:906:6718:b0:c16:4e5:944a with SMTP id a640c23a62f3a-c513ab0845cmr2239506366b.21.1796205522919;
        Wed, 02 Dec 2026 01:58:42 -0800 (PST)
Received: from kordpc.lan ([2a13:e746:396c:c600::8f9])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1322295966b.35.2026.12.02.01.58.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:58:42 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	Florian Fainelli <f.fainelli@gmail.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net] net: dsa: bcm_sf2: don't warn when BCM4908 port 7 is not used
Date: Wed,  2 Dec 2026 10:58:35 +0100
Message-ID: <20261202095743.157195-1-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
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

bcm_sf2_crossbar_setup() connects port 7 of the BCM4908 switch to the
internal GPHY4 or to the RGMII pins, depending on the port's mode, and
warns "Invalid port mode" otherwise. A device tree that does not use
port 7, such as bcm94908.dts, leaves that mode at PHY_INTERFACE_MODE_NA,
so bcm_sf2_crossbar_setup() hits the WARN on every call, from
bcm_sf2_sw_probe() and from bcm_sf2_sw_resume(), although nothing is
wrong.

Return before setting up the port 7 route when port 7 has no mode. The
function did not write the register in that case before either, so
only the warning goes away. A port 7 node without a valid phy-mode is
treated the same way. A port 7 with a mode that the crossbar code does
not handle still warns.

Fixes: a9349f08ec6c ("net: dsa: bcm_sf2: setup BCM4908 internal crossbar")
Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
Tested on a TP-Link Archer AX6000 v1 with OpenWrt and Linux 6.18.55,
whose bcm_sf2_crossbar_setup() is the one in net, and a device tree
without port 7. Without this patch the boot log has the warning twice,
once in each of the two calls of bcm_sf2_sw_probe(); with it there is
none. In both cases the four LAN ports registered, and TCP between the
router and a host on lan1, the only port with a link, ran at 941 Mbit/s
in both directions. Resume was not tested.

 drivers/net/dsa/bcm_sf2.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/dsa/bcm_sf2.c b/drivers/net/dsa/bcm_sf2.c
index cbaa5de9b107..f30cedb9ec73 100644
--- a/drivers/net/dsa/bcm_sf2.c
+++ b/drivers/net/dsa/bcm_sf2.c
@@ -518,6 +518,10 @@ static void bcm_sf2_crossbar_setup(struct bcm_sf2_priv *priv)
 	reg = reg_readl(priv, REG_CROSSBAR);
 	switch (priv->type) {
 	case BCM4908_DEVICE_ID:
+		/* Nothing to route when the device tree does not use port 7 */
+		if (priv->port_sts[7].mode == PHY_INTERFACE_MODE_NA)
+			return;
+
 		shift = CROSSBAR_BCM4908_INT_P7 * priv->num_crossbar_ext_bits;
 		reg &= ~(mask << shift);
 		if (0) /* FIXME */

base-commit: 0d39bf81267861742b80d5f1c52e8a63e9ca0ca1
-- 
2.56.1

