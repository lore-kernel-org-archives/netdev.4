Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796000144;
	b=HSiF2LT99EOxkbybz24dfe+fQR1Nw9+U9kxsdZA2YSG+7yzJmwO5HJIiSPFe3Xnp7uDo
	 QPOhcX00o+BTSBYZ7+8cYoEHR+/d78J54iniKyYUc4EUtHg7zUNNJB+5XK6Jp+TOpNCdB
	 H/ECTuhcC2/ceTmFFubgWLWPT4WVJEnVr83wSQT6yELy4rZnpfw4KLFdIZMgTkJ8n2aEd
	 uAbOXwEnGV17IJVY1caevrTnZvBqOLXzEQI1HN0DpT/tuQRyAIL78J70E8O8be0JUDRZN
	 WPZhxVq36kILa6Wf6boy9O2DuzQtE4Nz87NxPj2WEZvCVoZW7JFCYCXUs0B/ZkWKbsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796000144;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=VU67gtFzRRsx4SbUthen0GVpMUOcGKQqH7TQBYxEDLc=;
	b=cMIQsfUJPe2XMQWqRhM1FtWm7x1zjloCpBJPIcH6aObbH4rHOXPZ3Yp97DTufBtoiNts
	 +0Y2jWtRC6zbqHVFGwUWULgxOM8CCdpZzoR464j+hSwm9FsPGcUt+RWDZGUMW8EdwXb4I
	 UuWMZpfcSuIesmNy2uwgSULroGCbfy/qgYc3vE9TsSlpnvCh49BsAvTTCiuWJXUcbY0KR
	 Nr1JCj3rYA2gYoGuVqqz7Lf+xsDWDJsd+zSa/HLlFoj8dRIk5I9TFkotXXlC7WeB5BeeR
	 B3tmyjtFWwVqEu/AjNsoxGcdoURn+fJvnNdoxmHJGzFEor0HEkH8/8pjHnvWq+hqNUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=gm4bXFiW;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 393DE606A683
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 00:55:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 393DE606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=gm4bXFiW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796000137;
	bh=49O5IHIk9Bzw3NPhAVU/IR0/o6rCOGbNv+aUv/5oktY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=gm4bXFiWYfdi1v59WdiqpRqKBaEEuW5egv5vhGfv6iW84m5NgS/CotVsTuiqsleez
	 5ObOrbSdub+uBobOQ9aPcBr/G9D3alux2A81AJr/I85Wheazr4D30Np6BXjtGgZ9Tx
	 wq/R+vczFEttbtUHQAAM6ZydnSL+ULDFEFm+EPBQPJqhmgi84J6U0XEnGFKW4+qNt1
	 joMoNlxWnMxlAt1P4l8fW2LrWvjF++AoXcRPXn25/L+/zwmjUtfnkKNnqqa++Rob/v
	 ZlTwQC1pS5Y512OHSCw7qm5muRMPLUFHJm2yjqfai40R500zbtQp+zafRq0VuNiEvi
	 hjw+WsWfD6aXg==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 3180717E01C2;
	Mon, 30 Nov 2026 01:55:37 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Mon, 30 Nov 2026 02:55:13 +0200
Subject: [PATCH net 06/14] net: phy: as21xxx: Do not write the IPC reply to
 a NULL buffer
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
Message-Id: <20261130-as21xxx-fixes-v1-6-1bd2eae6ccbc@collabora.com>
References: <20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com>
In-Reply-To: <20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com>
To: Christian Marangi <ansuelsmth@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: kernel@collabora.com, netdev@vger.kernel.org
X-Mailer: b4 0.15.2

aeon_ipc_send_msg() intends to skip reading the IPC reply when the
caller passes no buffer for it, but the check tests the input buffer
(data) rather than the output buffer (ret_data).  A caller supplying
a payload but a NULL ret_data would have the reply written through a
NULL pointer.

Check ret_data before copying the reply.  While at it, validate the
input buffer at function entry, rejecting a NULL data pointer with a
non-zero data_len.

Fixes: 830877d89edc ("net: phy: Add support for Aeonsemi AS21xxx PHYs")
Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index 8d46fdfc279a..592b4b7a7869 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -464,6 +464,9 @@ static int aeon_ipc_send_msg(struct phy_device *phydev,
 	int ret;
 	int i;
 
+	if (data_len && !data)
+		return -EINVAL;
+
 	/* IPC have a max of 8 register to transfer data,
 	 * make sure we never exceed this.
 	 */
@@ -486,14 +489,14 @@ static int aeon_ipc_send_msg(struct phy_device *phydev,
 		goto out;
 	}
 
-	if (!data)
-		goto out;
-
 	if ((ret_sts & AEON_IPC_STS_STATUS) == AEON_IPC_STS_STATUS_ERROR) {
 		ret = -EINVAL;
 		goto out;
 	}
 
+	if (!ret_data)
+		goto out;
+
 	/* Prevent IPC from stack smashing the kernel.
 	 * We can't trust IPC to return a good value and we always
 	 * preallocate space for 16 Bytes.

-- 
2.56.0

