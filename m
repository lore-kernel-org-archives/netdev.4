Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789363;
	b=f+CiEBbpCiEn5SH1FUYz6tZppwc65RCHaBgOQ5mr6G0HbjFW5OSMYy6xMVpEiMBr8U6q
	 I92wM2GHtm9tJCmwLUkx0f6tV6HGZujguCjdQRr0UNU7uwnQI+4ZN3q5TBwksoVIIUOCP
	 HPw237v71LXmjsfav2wxJvzXf/b3zlSkUq14kErCJOw3VvPaj7fWmC35PO93DCrdUefl3
	 gARgNry5Ws9yn3itjdVOkjyQvVx72GOdmQQzA5I+mBaLEDJYexSxOkN3v2kpDNlcOM7dG
	 sa3L1mINt+Szh3RStIjekdV5Pih7zc3XCJ7v2tgaeKcyG8fbrWMvEPgZ+xfRqSIp9tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789363;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=i84lRFVCj0O5jzOgLBikUd2PsMkYKn5miOGEI2i/IZY=;
	b=rLo4Jce5BS1iMviHe35gPvNMyMqGmXxNkR1ZVtUQQQaIYZgFUn1+76rmYxrT3p0Nl9zS
	 20QJZpzgZL+TI9XvmzaUubcDb5RQPZH+HN/DK0RtkDaV8k3/iUxvDh4ESSal6QfruTG6a
	 I6azBpYpqRDftAxK9V/37C3PE5sQGt2gae4ZW2K88qlDcArLUz+EVzxDA6qBCbzQUV4gG
	 X74HyM6i4Aamc2Wlc4zzn72s3B/QBvtqUVmcbZJPN9X4MRqQ9xVEwoABZTHLdSv0XpRUM
	 duk4N6S+OId7VaTe3rT1BhtDvkD+x51j87+b/qDpz0pPDDd9Wb9r68fIDuJQ9ElSSwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=o8L5vhHy;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A222F606A33C;
	Wed,  9 Dec 2026 04:09:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A222F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=o8L5vhHy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796789361;
	bh=CMY63TSc4Ki781pn9jgMS1etZbFkLq3VqdAf39E6Nxg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=o8L5vhHypihpwLQJmosqzByWzk2iS9+BIfHU+0wx1Hlpb75LkPSiEw9MDMh3ynO6D
	 oBCcbeDNTSvgzDkOEfHJ6zgjiObUCzJYUgUbMVnNqPhRG+BU2Qq/v5uSA9hsu70GJN
	 4DBT4rWzROdrFKayQazeRt9Rn7PQX3DtNuhkx1ujwFXDWisGsDG/32eShxeVS4yXSs
	 Ca1/SCJnuZF+7u84/uTyd/O83w/iLeB8bOOCSufnhPvmbhVoMpH+Wx+RM3VVri+nwV
	 9WwBWgaclEgsPYpqL7ImMcmPnSkhqPgErh4GRYvzNZQ4Q4bNk+OW12shjyT7cz76K4
	 sd3FQIiQuvxUw==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id F2DDA17E3955;
	Wed, 09 Dec 2026 05:09:20 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 09 Dec 2026 06:09:06 +0200
Subject: [PATCH net-next 05/23] net: phy: as21xxx: Write IPC payload under
 ipc_lock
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
Message-Id: <20261209-as21xxx-gen2-v1-5-f38c790f65bb@collabora.com>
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

aeon_ipc_send_msg() writes the message payload to the shared
VEND1_IPC_DATA registers before taking ipc_lock.  Two concurrent senders
may interleave, so that one overwrites the payload of the other before
the corresponding command is issued.  The firmware would then execute a
command with the wrong arguments.

Take ipc_lock before writing the payload, so that filling the data
registers and issuing the command happen atomically with respect to
other IPC users.  The argument checks remain outside the lock.

All current IPC users either run at probe time or are serialized by
phydev->lock, so this is a hardening change only and backporting is not
required.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index 7b5f7712e186..88683cb432f4 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -510,6 +510,8 @@ static int aeon_ipc_send_msg(struct phy_device *phydev,
 	if (data_len > AEON_IPC_DATA_MAX)
 		return -EINVAL;
 
+	mutex_lock(&priv->ipc_lock);
+
 	for (i = 0; i < data_len / sizeof(u16); i++)
 		phy_write_mmd(phydev, MDIO_MMD_VEND1, VEND1_IPC_DATA(i),
 			      data[i]);
@@ -517,8 +519,6 @@ static int aeon_ipc_send_msg(struct phy_device *phydev,
 	cmd = FIELD_PREP(AEON_IPC_CMD_SIZE, data_len) |
 	      FIELD_PREP(AEON_IPC_CMD_OPCODE, opcode);
 
-	mutex_lock(&priv->ipc_lock);
-
 	ret = aeon_ipc_send_cmd(phydev, priv, cmd, &ret_sts);
 	if (ret) {
 		phydev_err(phydev, "failed to send ipc msg for %x: %d\n",

-- 
2.56.0

