Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798585234;
	b=PhAViTkhQUFNVfVPCf/0q3O+0ujU6XPpzUN2Gt3kHe4O9efTQGnvk2hgUyx7w6Q/kq2c
	 z2pvSwKOR4RLr5fWKT6m1RixVNT2wtgJ5//koRuMsFQojxvRDP3XLhHWJDHwEaCkonNSN
	 YidA7Ua+z492Vg4xdUhqLlEcvIEjSpFY6hYhtAqGK1JAS9SuFTld/iXOflyDW7DQ/8Up0
	 AKiv7G2jJpikZ6xFDup63zYAkEJuhEJlSWbuMiHTxdinzICJd6bkZNwo/hU5jbkJ2hHrI
	 /oB9zA2S6q+++bJUNkFS7Cgqtt/tsB8opfTtE80Xn+WLA9/oIrK+R3wJpiml2+usy2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798585234;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=35kS/5ioOReFIOj2U64KFJXHUjjho+2/FQD5n5n6Sto=;
	b=4xhd9HvlqoTw7OOJKtKZTnxmIbPH/8Zh07dUa3I44R31bhav7dpdQAfxskOBHA9fyjBX
	 c5khEw8xxR43RZEbPWmLKjiL5w9VgtXCHkfom2a6JogLr8cX3kl1+ObPFw8urRiLOgVdT
	 rz42Gh4q0D/HaeVUXmFqrO0Iok9yasAKE3NFTCv/w673r6cmtJRCbmlaYPQ3M7DrxD0y2
	 X6sHlQaOaYV53s1O88jRthMS/2yXXXs2CYq6LvMXXsGje1X71TbmSSoEjwudYdxTy2BI8
	 hqyLh0OjWST+vH89opsDypwiMoPoHoEsKHN8GTu3mvE7cNCIi1E5sTvndjDD5Z+Ubog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56588606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 23:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56588606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b8fd3018cbso57755327b3.3
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 15:00:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798585233; x=1799190033;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=35kS/5ioOReFIOj2U64KFJXHUjjho+2/FQD5n5n6Sto=;
        b=UmCmMRAtIuVNBLlglcC95fJ9CRrkYdw/vqXng6XY7F6VnICgb3HV9KOuV6sQkoGPde
         HtkxqzztErec33rfFBh/LQs9kUXBO9MSJdxDomjxs+rHZVgFrt0mz8CSksBhbRDP5Q7L
         sp1K/q1W21cl+PN0LFGKN+VGyl9ua1Zg9hpurK4Y08Hm0gE6+vGWM0YvtL0R/2RK9wbO
         48ysol7+9Ln3Y9dxstqIHxITKq1D4UvkGuKqp3812sBwZrUDF1MmMsDJRCDp1N4vSHd7
         p1ygCUOml8NiayK6eFjM1cR+kzVHJRRb1mKRY+bGvnPNOwPAQrtBfdbTiZBBkAwcq1hv
         tTvQ==
X-Forwarded-Encrypted: i=1; AL+hErGplcKiM04lvgKWMQf1+lQqyig9ORT9JhWicWTNN54eRNhlPqEjD8+nBKAQ5mPBiSKHhR+OjPE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhtNaijI+ZMGQMG26uRXmsJGwJkgykHYAPIV88aKmWhoDivXcU
	zYv9Q5QW/NBxAA/1PJVC6vWQZ0Wlh5yogyvJs0guLGAMbYY5bHAcnR+6
X-Gm-Gg: AZFdTZfN7ACu5JpWluIAnobauFlSZfmdk8wz7N6SJPkPLWOWTzTEPn1y6pGSG4MRh0T
	aAM61xmoSqPrwvApzXaGwh0ZHt84cI/xiaXONgDifJthMLyleHLqvowGLHb+gN5MnfWevaEvogw
	O1ytiKCsoSt2CNAAbHmqEsBfLBkP8khpPZLGGv7H0w/zxTt+B8OLSs6mFBJpZDQM1auAyc1+c9t
	BU5A5/WtlBkV47Z3a1ZDtG6rBihpPeeEQxP8nXAb4/F8V75g6SYTmvHt/yGoYs4+kg2zg5hW+mL
	OkbO6JlkFS3AEH96cF1QiR5dS4BQuan6rAZyD6y8yHPw+kEDH7FkrlUZlQ3CipQ3rdLrcPzTTjm
	ySp0zUrMICrzY0JZgc73MKLTLbiBwg1MzySn7/E7eEI9bLseBlZma871TPFZBI7is1fAx4PE4Uv
	r8m7fadBgy4WAAgl2W1ka+Of2SX9S1HZvg/9jJf371BX86LkiRAy34bqyztfKIQ7+rsbTpq1jVg
	atESIVq5AX5gSgx9Br/UYvsusExaLLwAKU26Qj49pREj0PC0nkNvDT6Qrhd5jd59RGr12FBce3t
	W6aCUs++A4DvtrTDrj9zdWBxozrzKCbliEhHYzscpR27ThMnkX8mHhCfAEU4hd5RvqqsXt354lZ
	7APgbnsKWdalfDuJegi/iXEO1sPAoDZoO2Xsr7aDdWQgSZsLy+Z2X12vxXR8QHYc2MwG0ZRm89d
	JJf2yyk26XTS8sqIVdxTwzXfdTyY4u+9g6OHWVknXkfz2r
X-Received: by 2002:a05:690c:30e:b0:8b9:139f:e474 with SMTP id 00721157ae682-8b919320a49mr77016587b3.31.1798585233240;
        Tue, 29 Dec 2026 15:00:33 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b9615e8640sm44633037b3.1.2026.12.29.15.00.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 15:00:32 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Tue, 29 Dec 2026 18:00:30 -0500
Subject: [PATCH iwl-net v2] e1000: fix RTL8201N 100 Mb/s detection on
 CE4100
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
Message-Id: <20261229-e1000-rtl8201n-100mbit-v2-1-ede5cd656454@telaak.dev>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/4WOSw6CMBCGr0Jm7ZhpQSiuvIdhwWOQKhbT1qoh3
 N2CB3D55X/O4NhqdnBMZrActNOTiSB3CbRDbS6MuosMkmQupFTIgojQ+lFJEgYj3RvtsaQDcy9
 6pfIMYvhhudfvrfgM+jWiYQ/VT3DP5sqtX2tX66Cdn+xnuxDEFvi3FgQKVDKjtCgKkVJ58jzW9
 W3fcYBqWZYvKg22PNgAAAA=
X-Change-ID: 20261228-e1000-rtl8201n-100mbit-905eef1f8864
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Jacob Keller <jacob.e.keller@intel.com>, 
 Alexander Lobakin <aleksander.lobakin@intel.com>, 
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0

e1000_config_mac_to_phy() reads the RTL8201N's BMCR into a u16 and
tests it against RTL_PHY_CTRL_SPD_100, which is 0x200000. No bit of a
16-bit register matches, so the MAC is always forced to 10 Mb/s. When
the PHY negotiates 100 Mb/s, the MAC and PHY disagree on the speed and
no frame gets through, though the link is reported up at 10 Mb/s.

The RTL8201N updates the speed and duplex bits of BMCR with the
negotiated result: it reads 0x3101 at 100 Mb/s full duplex, 0x3001 at
100 Mb/s half duplex and 0x1101 at 10 Mb/s full duplex. Test them with
BMCR_SPEED100 and BMCR_FULLDPLX from mii.h, and drop the driver's own
RTL_PHY_CTRL_* defines.

Tested on a CE4100 board with an RTL8201N: the link comes up at
100 Mb/s full duplex and passes traffic.

Fixes: 5377a4160bb6 ("e1000: Add support for the CE4100 reference platform")
Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
Changes in v2:
- Use BMCR_SPEED100 and BMCR_FULLDPLX from mii.h and drop the
  RTL_PHY_CTRL_* defines (Andrew).
- Link to v1: https://patch.msgid.link/20261228-e1000-rtl8201n-100mbit-v1-1-824037771309@telaak.dev
---
 drivers/net/ethernet/intel/e1000/e1000_hw.c | 4 ++--
 drivers/net/ethernet/intel/e1000/e1000_hw.h | 2 --
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/intel/e1000/e1000_hw.c b/drivers/net/ethernet/intel/e1000/e1000_hw.c
index 0e5de52b10670..c018d443b5a6f 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_hw.c
+++ b/drivers/net/ethernet/intel/e1000/e1000_hw.c
@@ -1927,12 +1927,12 @@ static s32 e1000_config_mac_to_phy(struct e1000_hw *hw)
 		if (ret_val)
 			return ret_val;
 
-		if (phy_data & RTL_PHY_CTRL_FD)
+		if (phy_data & BMCR_FULLDPLX)
 			ctrl |= E1000_CTRL_FD;
 		else
 			ctrl &= ~E1000_CTRL_FD;
 
-		if (phy_data & RTL_PHY_CTRL_SPD_100)
+		if (phy_data & BMCR_SPEED100)
 			ctrl |= E1000_CTRL_SPD_100;
 		else
 			ctrl |= E1000_CTRL_SPD_10;
diff --git a/drivers/net/ethernet/intel/e1000/e1000_hw.h b/drivers/net/ethernet/intel/e1000/e1000_hw.h
index 95cdd17134e5e..8d134bdd31b45 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_hw.h
+++ b/drivers/net/ethernet/intel/e1000/e1000_hw.h
@@ -2901,8 +2901,6 @@ struct e1000_host_command_info {
 
 #define RTL8211B_PHY_ID    0x001CC910
 #define RTL8201N_PHY_ID    0x8200
-#define RTL_PHY_CTRL_FD    0x0100 /* Full duplex.0=half; 1=full */
-#define RTL_PHY_CTRL_SPD_100    0x200000 /* Force 100Mb */
 
 /* Bits...
  * 15-5: page

---
base-commit: efbde24d4ad31c5bcf05e082a1fb1d932b1c35c3
change-id: 20261228-e1000-rtl8201n-100mbit-905eef1f8864

Best regards,
--  
Joseph Telaak <joseph@telaak.dev>

