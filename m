Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796000144;
	b=vrgqCF8dnOEPnkpSSDRJrWuUKFD6knL3whY3EAh6X5ZS0YUBgZOBwqfqXFkjgW+ubDB0
	 sKzyMMCFFzp9eQxRxli+YXbXiAj8H424H8WlNCCPtWH5D8So6oWbcob03P6CKeOxII9RL
	 9/FWT0eLwuyIJqf626ytBTuush+bFfJKE5HoHCuLPBYd+5G5L04BSqsci9Jz+3hgX+5cE
	 tMJhDB1ot9nKk26FU40Io2Or5JMsSiy/BnAgl0YabqilBFKwwQxbpWtoeV0E1q4rUI+Td
	 scNwpSPn7dOqQJJVXQ+Wh592FRjTDadLzdP/Xk3rNV+zi+R6PZBKMmTHqPndZUyMoOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796000144;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=kdwcAUISpvPoHjRJHPvCB1/ieTCWYCN/CqUN+Ssa+w8=;
	b=l+aL7SYQ77uy2cUlNSCDrqHvoo+6YMKNHiqUHRKE2MsbZBp2+JgZE3W7pADojz4k6B5d
	 gN/yua89DiuyGHtcwc4ZX0FjE4at8uXV7rgDnHVusTy6WcBfu+0hxeDnx3IQ4+rGTDvA7
	 HLNMSZ1Y/WlZJcekveDGBVqyrE9vUfGIYI1GcGj/7N+vX1ndGZ3rn5URYSLeJ6YLITE5o
	 T8D2y3ZJjProM6OaY5hokErpRTL2/8H4e0/hVW4tVXq2aeJDI/2yjIHxwjEL5ekuoYeR2
	 02NtshMa9s8aIIR1OdHs+dTXWRkvaUuwsS7CFlUqaHiJLwCAd8CxLnYvKb5x+4blQ9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=fhqHxtPf;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83975606A334
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 00:55:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83975606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=fhqHxtPf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796000138;
	bh=E2HqcabfnDNYOqJ+mMCtvGpD7wjj1Np47lE/XMN5eQQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=fhqHxtPfVeuJJovNjVlTPxKt6Jo07mE2ASo++zX08uFfxmvJd98vuD3asgT7m5dgo
	 vtdUKAaasng8J1QygyhpmqMCk0kdnTR9py4vilkz8axkjgrbdcz+TvwpUx7cfi7HfE
	 RGEed9s6LJt5jY53XLjzXkJ25k77RevNrpiVOXP65goJOp8U6HUsgDHOgtOzAzXSys
	 gEvzUEzXrnQ1vXzLcaihXTqmoh8n/mAlHeIPu9nKkJddczKnzJrNsqY4zW9W3+jq5n
	 fDuNuXQI3Kr+YSF4ig9a4xFn8y3lm55u3oC/oLbdoITk/sECGDFbyMmAaXhnlEBC43
	 XWb2vsXso93sA==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id BEA7717E14F9;
	Mon, 30 Nov 2026 01:55:38 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Mon, 30 Nov 2026 02:55:15 +0200
Subject: [PATCH net 08/14] net: phy: as21xxx: Handle IPC payload write
 errors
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
Message-Id: <20261130-as21xxx-fixes-v1-8-1bd2eae6ccbc@collabora.com>
References: <20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com>
In-Reply-To: <20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com>
To: Christian Marangi <ansuelsmth@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: kernel@collabora.com, netdev@vger.kernel.org
X-Mailer: b4 0.15.2

aeon_ipc_send_msg() ignores the return value of phy_write_mmd() when
filling the IPC data registers.  On an MDIO failure the command is still
issued, and the firmware acts on stale or partial data left in the
registers.

Check the result of each write and abort the transfer on error,
propagating the error code to the caller.

Fixes: 830877d89edc ("net: phy: Add support for Aeonsemi AS21xxx PHYs")
Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index 4e10b0920a3c..14c22cb80db7 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -475,9 +475,12 @@ static int aeon_ipc_send_msg(struct phy_device *phydev,
 
 	mutex_lock(&priv->ipc_lock);
 
-	for (i = 0; i < data_len / sizeof(u16); i++)
-		phy_write_mmd(phydev, MDIO_MMD_VEND1, VEND1_IPC_DATA(i),
-			      data[i]);
+	for (i = 0; i < data_len / sizeof(u16); i++) {
+		ret = phy_write_mmd(phydev, MDIO_MMD_VEND1, VEND1_IPC_DATA(i),
+				    data[i]);
+		if (ret < 0)
+			goto out;
+	}
 
 	cmd = FIELD_PREP(AEON_IPC_CMD_SIZE, data_len) |
 	      FIELD_PREP(AEON_IPC_CMD_OPCODE, opcode);

-- 
2.56.0

