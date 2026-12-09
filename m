Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789363;
	b=5mGW/X1RXGmJ4AilH8EVzGFKCDoK8fiOgc46wbE7RkNICmfGraRlKamL3eCJe/Q9km/n
	 SAPIa6A+ud9VHMRkZ+GYZJA0kzHcJJYXMa/k9YQL4V40aPJ+8z9SQDOr7+lIdfDv89pKK
	 LFisDU1bgEOoBxICf6Ji49c3tr76xMFMBphu+1xcpamqtptUkZ2ixQ2eNi6IjYcZmMCUm
	 HZtQX85meb7K1cw2qPABbva0BANRwGIt70Nrt8Ad+ZLelsMOGOjY1MwfqACv6kbaTyJ5L
	 pWZD13Jc9JHfIUCGSlLhIgzKRPCe2tFDEXtJDSWuQ+nE9X3yVKSfOSERIJ3WjuglT6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789363;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=KC0m4PJ+LoEsFGgVUr/8AlT2KvhH2F1pMbLoVIH0wcw=;
	b=BrCXUJTYfDSsFRSwMk70qt7ezj2P5OSSwVoVcN540jlKJxZ8qA5BSVSlul4WrvDTD4P2
	 URUVYE7hOs5YEqkEjhmC2xZdopd3dLQylB7Py2f5TSsgve5xq5KhxXiQjjtWNV4bPddEg
	 /+saZiO6jyfPrhaQtz97JVzcbdh2pZ3U12GaAmCEz1qmBWULf7+kpAlrrPN96qi+1ENsa
	 AfeUYbLtIqQbiuhiZgX7AUtHGhUwjQoIWOVnipSXD/1bBQ99PJuuW8uOQBDTqenQ5ZqQ5
	 YRNQyqh5SAXmMNWX1s0/0JTx+DJO+uoXEyjGohu2r3C9TYe3gmotuBTajMdZ7qmOSiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="bI7tP2/N";
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B476606A685;
	Wed,  9 Dec 2026 04:09:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B476606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=bI7tP2/N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796789361;
	bh=mtdYybWkxWP1GCGLlr1++ovIc4lrPR11FaGiqe2wxF4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=bI7tP2/N/U6FmeoTXMOX1GFl3CtJVNCsRW79lShZzu4S3GMyM6j2uRxl8f2pBHclb
	 r5/3q/J3bniXdnyp+IfWR06AoobR5WAOj7DFUkqcka/HHxxGLxHF74wyr1PdyFLDgc
	 F9iSrPGGJFuysJ+S2nwiX9LpFDigoHBFGTgZihMU5TMXufpyro5I+y7MZHE2PDCcV+
	 qH1Ds8e1zSBHx20K3pOP5UvR1icPnz9TgBY8jA44uwg7C9yyT+03TKH6UTa7AFIi5l
	 /wMgtTNhScq0rVD6rRBSf2wck/sMQv/lyFEOZ+JD5s9P3dwS/GhOjFF3ko9Jn8lI5E
	 8Am0hXJvlhGRw==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id BDA1F17E3B04;
	Wed, 09 Dec 2026 05:09:21 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 09 Dec 2026 06:09:07 +0200
Subject: [PATCH net-next 06/23] net: phy: as21xxx: Handle IPC payload write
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
Message-Id: <20261209-as21xxx-gen2-v1-6-f38c790f65bb@collabora.com>
References: <20261209-as21xxx-gen2-v1-0-f38c790f65bb@collabora.com>
In-Reply-To: <20261209-as21xxx-gen2-v1-0-f38c790f65bb@collabora.com>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Christian Marangi <ansuelsmth@gmail.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: kernel@collabora.com, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org
X-Mailer: b4 0.15.2

aeon_ipc_send_msg() ignores the return value of phy_write_mmd() when
filling the IPC data registers.  On an MDIO failure the command is still
issued, and the firmware acts on stale or partial data left in the
registers.

Check the result of each write and abort the transfer on error,
propagating the error code to the caller.  This is a hardening change
only, so backporting is not required.

Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index 88683cb432f4..4b7ca5de9e33 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -512,9 +512,12 @@ static int aeon_ipc_send_msg(struct phy_device *phydev,
 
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

