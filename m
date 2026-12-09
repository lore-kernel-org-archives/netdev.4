Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789364;
	b=sZ7ytglOCMB8jtx1PFJjDzHJOj5X0w1eek1Gr99QAqopOxjqAyfYfOfIkRvvXQYfvgjL
	 nP1FUda4Eow1RFjZ+iZQHPM9ZmuF8ks7y7TpFDQjkTCRIXU2/M/fb7IaM4ZIBWtQpB3ao
	 7UYdoIuR6y2K0+L098GYuVyb/khXkGp/FOfSbKLoF9Kn+IOx8ZzLpTvJrSF8E92sh7JdJ
	 R0YLDUZLQE7YFtG95e+HgAyHgAKgegEfFsLpc7GQJ67AyKSPRZeS1UDg09RxT2M+k6gkB
	 dpKWMBeBVhMU6hFqt474lhjzS1wavyNRaYry0hXwvCEDx/zrS+nKVjfItWaWLz73HBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789364;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=on1YXHdVUq0B3ueipk7rflor+diLEMZ0kvk7XlVLd9s=;
	b=DQdY+2lJWz30knwCaDBZwPccFlAYJw+bi1sRJZ/bjdxO/G/duCdQ9pmVi7VhAq6Z8G59
	 ncVt94Kkg8jBBIbMauCH/e9Za+Zim7uYVQD+YR8xCD63AUakiJteDXUX4AzJ2eIIM5yuB
	 lxOHYSRYV2CDG5L8140EdszCyBD3jbnOyhIJs/AqBUGKqurkOkIMiwPaNZRDVmh14/6US
	 EuCCsyBKpF1tnJbM2H/nQk/QegzX9tyNlFoSuJ/USe5SANv+CawMXaBYmTWdCtwZQYaJd
	 YRRpNCr40Hnbx8pOA7N0PGhKqyuyhF3aKBzOoiCzCS35oZNZ4UiFF4wyUqme0qxzzIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="qYwtx/BZ";
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 112E5606A68B;
	Wed,  9 Dec 2026 04:09:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 112E5606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=qYwtx/BZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796789362;
	bh=rQRT+PUWVHG8pV6BaRMFwcU8hhzUWeyeU5zwpRV8WSY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=qYwtx/BZtLqzt04Ecu1mEB9ASgpPJR6apVZ3FE3mUIMNleqQyLD4CAo+WsJtvAMYo
	 XDfAInP59bc+BtCjEq7ktQ2+9rMM5wTEfs7Enx+Gg49l/ujksx/I7L97mD8xw2KlqM
	 Y6NZY1amh/9Dk9r7LXs62HqtLs/Cn6PnJqDxTxva4IlO+5lkLi600qdavXWBld+gzs
	 uviaynPETlGj8/GlbiBC+zlprkCwv5/OHRO25YlnsvUm3hXY3yPPFthGhP/APKkjgO
	 PoTpLy8DxzBZA9t7HIuQso22T6FCWVrt99GzONjecaPTilC4n8oBWgRPR2sVPASAGL
	 UD+v27Es4jofg==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 857EB17E0A07;
	Wed, 09 Dec 2026 05:09:22 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 09 Dec 2026 06:09:08 +0200
Subject: [PATCH net-next 07/23] net: phy: as21xxx: Reject odd IPC payload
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
Message-Id: <20261209-as21xxx-gen2-v1-7-f38c790f65bb@collabora.com>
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

The IPC payload is transferred through 16-bit data registers, but
aeon_ipc_send_msg() advertises data_len bytes to the firmware while
writing only data_len / 2 registers.  For an odd length the last byte is
silently dropped, and the firmware reads whatever was left in the next
register.

Reject payload lengths that are not a multiple of the register width.

This is just hardening against future misuse rather than a fix for a
reachable bug, hence no backporting required.

Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index 4b7ca5de9e33..deaca666028a 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -510,6 +510,10 @@ static int aeon_ipc_send_msg(struct phy_device *phydev,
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

