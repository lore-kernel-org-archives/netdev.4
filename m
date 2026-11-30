Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796000144;
	b=wPxhK0cN5SMEDl0CnyYXeKtQy0xW+IGLRncsis0IKUSc5rqrm1OQvwDo61P3LA3tdDLN
	 5lPJaVw5FITb8Wig+xkxJGwe/dCvCixfKtAcZ4jwJcw1onZazzhHSMPokQHu9eHsX/KPV
	 OkyHH9RP8SsDuYSsusxBp9eDWacjUfMN2DKwtVinG4yFcH1jKWEAMT2PnYGsyj2fp2P1a
	 zm7NRxXdUFOC4KZldH4fBZL1vyiM3qx9M9XQK2ilHoK1Hi3RJDGPVLkoqBAZ9ZpL1qb/2
	 fQHoXzMQk6RT2lA49Khez1TKfDWMvGyph5lgWXF4XnD6t/lGjJxCiTy+atfkFlLgMtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796000144;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=DJZ1GQyItJ+SmPSZTVWEDZZmzC25A0x+FjtKrJk6p3o=;
	b=34FLtu1mMvtKzoVTAWggb7Iv18C+uQAbwcEr7tyyAYV4Ztw2VQ3E1owXCZj7MSmPSvhJ
	 6/C8bFG2h+a/OYMKxcC1WnI51mdnoeF7Cq+H6KHhM2a2CdZKoWitPBO9ChaoG5nc41aIo
	 vJ03Nj7XS6mnQaGUaSG/MTucr2CU/HDRdEOWUSVTdE2/dYCCZXQ1SQ5LQr8vs22BWqtCo
	 Ynf9bunyxGLdGb7dgnbGYvUYZTjTwTMjBtL26QX9VW0N6ktVS2Te35estMAYTRqmRuiFA
	 JYQ4+WXi8+uw7j6sH33WF9k4BGqu/o3nKIBxHsvxEAqVkalxgDOwpD1FLvu4PPNmz7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=LfpOw0fw;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84DE5606A685
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 00:55:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84DE5606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=LfpOw0fw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796000139;
	bh=8Rf0ACpX/1hWIdFrlsBMF01yhhJCrQFzJ2UAJa56CWU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=LfpOw0fwOoIlRNLrmtnTYG1SZ04nBWA+Jg0sKWjXa7BAGmA22fx4u0ZYfH6jNbi2B
	 3YjxCemOdldWOsaa2htXfILVv2L79TbUxhXEcA62DeZdl32Jf//tdDtgofWRoAO6+D
	 LW+SdgXBr/zDKO1qXYcxBSxQBZlrb2t8uOxUBlvIzgwXlB3MoL790ocYZcPzpKs/Rn
	 AtSNvCWdK3rGtzTVYMlL3YmJasop4Owhc43CoGP2DIqQCRJBYUg42sP/ELwsYsjAzr
	 JzVo+ng9I0Lxl96EGCbn1EZG8CASruQw5Asy/OS+w32rEsOuLBAtg8MjQiN0JXS30g
	 zKzh/UXglunww==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 8971C17E154C;
	Mon, 30 Nov 2026 01:55:39 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Mon, 30 Nov 2026 02:55:16 +0200
Subject: [PATCH net 09/14] net: phy: as21xxx: Reject odd IPC payload
 lengths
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
Message-Id: <20261130-as21xxx-fixes-v1-9-1bd2eae6ccbc@collabora.com>
References: <20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com>
In-Reply-To: <20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com>
To: Christian Marangi <ansuelsmth@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: kernel@collabora.com, netdev@vger.kernel.org
X-Mailer: b4 0.15.2

The IPC payload is transferred through 16-bit data registers, but
aeon_ipc_send_msg() advertises data_len bytes to the firmware while
writing only data_len / 2 registers.  For an odd length the last byte is
silently dropped, and the firmware reads whatever was left in the next
register.

Reject payload lengths that are not a multiple of the register width.

Fixes: 830877d89edc ("net: phy: Add support for Aeonsemi AS21xxx PHYs")
Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index 14c22cb80db7..90b6f528f76d 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -473,6 +473,10 @@ static int aeon_ipc_send_msg(struct phy_device *phydev,
 	if (data_len > AEON_IPC_DATA_MAX)
 		return -EINVAL;
 
+	/* Data is transferred in 16-bit words, so the length must be even. */
+	if (data_len % sizeof(u16))
+		return -EINVAL;
+
 	mutex_lock(&priv->ipc_lock);
 
 	for (i = 0; i < data_len / sizeof(u16); i++) {

-- 
2.56.0

