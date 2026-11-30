Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796000144;
	b=tNypsW3KwbT6sX/IROVdwiBArN7pjIMZnNhsZXq9e+xc/86AJL4mwv8oYpsZvOLAsEI5
	 3HGPLXFU0MU7wuGy2eRXT7Iwg/xxIq+cPniZeCwFttmNK0rUd+V1iyw7n810AJ+5HwnG3
	 HN1LbnDnkxwlkPp1jO2G+QryQl0sULvuQIzrpVEVrWuuFNQEF+T10cI80L+K7xo3Iy2NY
	 U5rGVamjxQo7fZoUd0G8CqA9DvLV+h/6zrNjhP3sPEDpPgP/RlySs1MU3mCp+Ish/WbKo
	 c16mkDBmasX1E70rAzRcEE7GzsPwCKc18o/3ObVSyFCpK0MoZ2U6rINgfXBh29AdhDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796000144;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=qtV+duuSIrfCLwB/IXqMtIOMgSeq9VJe7Ly87IzGboQ=;
	b=tcLymJTpLCN18r+2o/qBXRoawdxjcYUlgpPscbf7fhHe6RHs5/2yCBexJUKednPiogwH
	 JKoAYwrzgVwc1c+9wF/qHDM3Ciaon/o2O+LohIDK4OvcL+UY3wkkFwe08szRLll4aV1wa
	 XtaGYlwvJv4gRRsqLRLsCk5yK8EpAkhUW/Knh4YfK6x9Kts+S2VTPPsO2qap95B/h5Q5k
	 wT8xVOGGEslbrEN5iT9WMI83BvHDMCL5lsHVmfdw0AEaVZVNhVhaOMyWiyQxdE211dZBp
	 pHmVbUxZcav9ZKN5uueP9rJOUJy7nanO4cMhCDvYdZ/qAOSk/Uro9g3jtVuGBUcZT8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=iQXP+wtG;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81B2C606A330
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 00:55:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81B2C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=iQXP+wtG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796000138;
	bh=ahQHvYev7q0WfCMfbBY9/y4lzjvP3DlNp6K9uDe2Zd8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=iQXP+wtG735Lpep2tB0uT8xRM/TrUR8EzhX2cxfv+ZOWVHTPW0UxRfF5/2zKM0fQl
	 tOcFpHWrRLdwK8q5Ld/JM+19YgmyHaT7iGBsCe0ZEKBzAldc447DehVYAtTJX60ybU
	 R5y1xqnGDfrS06/+W6wnILEiucq5k1MPvQl/W/ehNJwUlZFz3ANOxth8Cdll1KTvHX
	 L+FjtAdBI1Y5Uyci0f9gsoBvWhI9AnjBmJdALAu5zEklYfURc4aEDJ+Jv+s9Pvjz9n
	 yIYoY/eEdfj0c+WsxYoUCTy/Kuuhq00FwwyJgebcI4DEphyVIGBVvPISNw3u8BfAce
	 p1eXIRW0miwDA==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id F16C917E1311;
	Mon, 30 Nov 2026 01:55:37 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Mon, 30 Nov 2026 02:55:14 +0200
Subject: [PATCH net 07/14] net: phy: as21xxx: Write IPC payload under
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
Message-Id: <20261130-as21xxx-fixes-v1-7-1bd2eae6ccbc@collabora.com>
References: <20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com>
In-Reply-To: <20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com>
To: Christian Marangi <ansuelsmth@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: kernel@collabora.com, netdev@vger.kernel.org
X-Mailer: b4 0.15.2

aeon_ipc_send_msg() writes the message payload to the shared
VEND1_IPC_DATA registers before taking ipc_lock.  Two concurrent
senders may interleave, so that one overwrites the payload of the
other before the corresponding command is issued.  The firmware would
then execute a command with the wrong arguments.

Take ipc_lock before writing the payload, so that filling the data
registers and issuing the command happen atomically with respect to
other IPC users.  The argument checks remain outside the lock.

Fixes: 830877d89edc ("net: phy: Add support for Aeonsemi AS21xxx PHYs")
Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index 592b4b7a7869..4e10b0920a3c 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -473,6 +473,8 @@ static int aeon_ipc_send_msg(struct phy_device *phydev,
 	if (data_len > AEON_IPC_DATA_MAX)
 		return -EINVAL;
 
+	mutex_lock(&priv->ipc_lock);
+
 	for (i = 0; i < data_len / sizeof(u16); i++)
 		phy_write_mmd(phydev, MDIO_MMD_VEND1, VEND1_IPC_DATA(i),
 			      data[i]);
@@ -480,8 +482,6 @@ static int aeon_ipc_send_msg(struct phy_device *phydev,
 	cmd = FIELD_PREP(AEON_IPC_CMD_SIZE, data_len) |
 	      FIELD_PREP(AEON_IPC_CMD_OPCODE, opcode);
 
-	mutex_lock(&priv->ipc_lock);
-
 	ret = aeon_ipc_send_cmd(phydev, priv, cmd, &ret_sts);
 	if (ret) {
 		phydev_err(phydev, "failed to send ipc msg for %x: %d\n",

-- 
2.56.0

