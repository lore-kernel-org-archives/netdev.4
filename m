Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789367;
	b=sEOsK7bY1v0U7nrky2iDSh4M0k82df8YeiV/xJki+nrUALz5T9qDd96UwvEg4Py9jV5h
	 SgDZMMt8TNwgw236J9HVgs31Hh1pqiCL+jlWMDbkl4K1BYd5CZ5i2ukPYByJZ7KSmPzRm
	 I56jbgOIs0CYjFSQ7/a+RODxdNNv+NtU9jZ7iu6mGrvWtE9T2OURcwx/f3WRHqenMtVhz
	 eeumaQ8PesPHag5qO/5ObGxwOCZJhNRoM0el7B9dQ7635/soaFo4hLqu83OTPmKJJiPbs
	 XZRhR7Nc36Fcl7ghghqnfhTUeDKasyH4eX7FiQHnz4ODgx1Bhi7lf5RASlG87Xbe+AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789367;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=aSeWzkqorIFiOArxlidJ6+ctSwv6IYAMGTMELqAtabk=;
	b=yXALDVMbRcppcBMfty817HsZXl4cJsT082xujZEe/D6lDWZVM4pRE/drSybrEyYomSUu
	 GFTigSHxgJR7/U1cT2pQxvJz9p7KxaE0PMavBlLPj3yJ98P4PpGrdAzThikSBJKBcNQAA
	 rcIqMa8vwd57JjxeSBLLXY1Ssx+f8dGgaskh1y8L2Z7HrOYvr5wQ+uAXu+GJ692m9CgEr
	 mxg2tXqtloHUq7Eb6t1jBEJw8qhNzByeCfyJrkuwulJR+AYMGSQ7Z8zseqAXlOL4h8MJV
	 i49cv4sIRaUu2ZQ26EgwKdMCnD9DrVHuegoQ9bk66zqkturSA5NhdNWbt6MM3O2McXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=JZPml0HO;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 981F5606A686;
	Wed,  9 Dec 2026 04:09:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 981F5606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=JZPml0HO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796789365;
	bh=Vhehtw6l8Pe6TUmD+qCUlHg5yeRXWnDxyqWhbGwKH+0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=JZPml0HOwzagz/PCOu/56zoVr/RoXSARtICsLECjgElOn4Dgwiu4rZ8b1lim6YKgw
	 UAXiBT2j20aAyU01Yt28GwDaxUFBqriPcKi6xlbxBOLkFHmAy3lmFT+PhIi7Ylsy9P
	 1JHJSGXpbXyhkroBLLgdBLaYJoZupXlxR8mEklm3Kg1OckRLCql/iuF/AWPKnWUgOm
	 gBxC4ONIJ+DWGbRv7WJHUmX/iUJqbSZ/+NVge4v7aJNdT47wq/FMAhtnJK0rS3X5Wl
	 MnQiOAwJrz0FPfovg9hpnZjGiUBhvxYgvOv7zqrlpGe2dGkz8+7cp8E1uOyemJMp3h
	 2gEGqz76ninJQ==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id CE3DA17E0FC9;
	Wed, 09 Dec 2026 05:09:24 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 09 Dec 2026 06:09:11 +0200
Subject: [PATCH net-next 10/23] net: phy: as21xxx: Drop redundant goto in
 match_phy_device()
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
Message-Id: <20261209-as21xxx-gen2-v1-10-f38c790f65bb@collabora.com>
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

The error check after the last aeon_ipc_noop() call in
as21xxx_match_phy_device() jumps to the out label, which immediately
follows it.  The goto is therefore redundant, as ret is returned
unchanged either way.

Drop it.  No functional change intended.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index 3ba123a252e6..7cf49ee54ee6 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -1252,8 +1252,6 @@ static int as21xxx_match_phy_device(struct phy_device *phydev,
 
 	/* ...and send a third NOOP cmd to wait for firmware finish loading */
 	ret = aeon_ipc_noop(phydev, priv, &ret_sts);
-	if (ret)
-		goto out;
 
 out:
 	mutex_destroy(&priv->ipc_lock);

-- 
2.56.0

