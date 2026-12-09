Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786602;
	b=OeAY42CRDZURJVpiLbYIwyc3p/wshmz0zRVKYbG7IZn8ZP9Ov90neFtLJVi09WfxEV9u
	 1DjdI274HHoXK11a4d8DcM0KnnBYljoSGWvs7hG7C4sxw540UiliyXr8G66HA0gE3kUfq
	 uMA84o+K725JaU73FoLasOrCZrouegeYioMnvXT5MRCXVQi3aL3gG5hD1wX9Q90dZRcT8
	 R78YjpFu9wu89a1XshtQG4PLRx+nTI3pabm8a/ELNiCEh8ZAiljchdEuCg+BEH+MNLSno
	 /ldJpZeFnaIB2629cmKwDPbi0K5PvSICUKZimm98j4k/RJuWEyoKYbE0Ds9uztZ9Ceg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786602;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=v+QlDXsGBzoKdex2MmC9ob8/M2jk7/Fw1VRz7L3h0Ew=;
	b=gAKPqhYqk4m7/6V6/sjS8ekHYAbPviRgSBeajn1Xb8XEBOOEQZl6MWTa6P9D5bf2K/Ss
	 T5fszvg0/cEo5wGHTNC426USAOUqV2t7mEJq3oIlvdAmnTyL4xLWSa15nuzxpIwd2HMMY
	 IrpUKRZcQEEPSWoAo/IRcR+kN5JYwBR8VU/2f8oFv4dCcUoW3ZQEQJkdxfiMDIubxkr6h
	 pv0PotXq5TAOElL7pXbjs+NOc6lpJBKduoQgQ8pnLIEbH4PxhlRnQFyA58gAPPmjzCDU4
	 xeV/I1VBQ5XETIPjHzFnhkpZ5HmQLUlhBCXoJtI4O4eSvLwAgJql+X37RM+uTGb9uTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=HbjGnyfv;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBD27606A336
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBD27606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=HbjGnyfv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796786600;
	bh=ZFhq9h1q1Cv/ye9I80bjIYBE3Ez7F3bAI3DJBTcQHiE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=HbjGnyfvGErDF2NvGzSFiQIigoCR4mnpX6daprogQYiiCHWiWXdHHtD47O2F5TrR3
	 LiavMnWiD1H0dD0AlK9MqUmW/m/eo5D6E4VgZ1g/lGq6G7nyqpMrNDxOSVDQAa4D29
	 8SqonbREdy2vOFrxqnVof+PVltBZ6De+bAQDlJ9QynguyY9OXMoeYI3Swzu5qFalke
	 OgAVvWD74ecuhv0h7SxhfO8txi5wlpyfZvoUrVktm0MrFcscQ9MTFiL2N3gI+4TVnn
	 fUCwhFLeT1WyABzeWbPCHYGT+ls/U35izf4xroCkpy+ZJaC85Nnq5TuA1Bywj3BLZr
	 sTXonqAmAAIVg==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 4DE1117E3A97;
	Wed, 09 Dec 2026 04:23:20 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 09 Dec 2026 05:22:48 +0200
Subject: [PATCH net v2 02/11] net: phy: as21xxx: handle odd firmware on
 loading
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
Message-Id: <20261209-as21xxx-fixes-v2-2-a867366a7806@collabora.com>
References: <20261209-as21xxx-fixes-v2-0-a867366a7806@collabora.com>
In-Reply-To: <20261209-as21xxx-fixes-v2-0-a867366a7806@collabora.com>
To: Christian Marangi <ansuelsmth@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: kernel@collabora.com, netdev@vger.kernel.org
X-Mailer: b4 0.15.2

From: Christian Marangi <ansuelsmth@gmail.com>

Even if firmware for AS21xxx should be always u16 aligned, we can't assume
this will be the same forever. Better address this by simply validate the
index before reading out of bound from the data buffer.

A zero padded buffer will be passed to the AS21xxx mailbox in such case.

Fixes: 830877d89edc ("net: phy: Add support for Aeonsemi AS21xxx PHYs")
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index 3db455314b67..5fb06cd765cf 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -323,9 +323,11 @@ static int aeon_firmware_boot(struct phy_device *phydev, const u8 *data,
 		return -EINVAL;
 	}
 
-	/* Firmware is always aligned to u16 */
+	/* Firmware should be u16 aligned, zero-pad a trailing odd byte */
 	for (i = 0; i < size; i += 2) {
-		val = data[i + 1] << 8 | data[i];
+		val = data[i];
+		if (i + 1 < size)
+			val |= data[i + 1] << 8;
 
 		ret = phy_write_mmd(phydev, MDIO_MMD_VEND1,
 				    VEND1_GLB_REG_MDIO_INDIRECT_LOAD, val);

-- 
2.56.0

