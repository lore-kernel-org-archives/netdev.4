Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786601;
	b=Sm5jfvXxA+aqZ4rwBQeY0/opfpzPXfUmLusM6PvCCJMacDSw0cV+6TzdRAFHlO/o3eHB
	 dpZ4gjxWvMaAL6rnFUS7z5Yes3jzPpXJtApAXtTw3AqaKSeS+e3V8ustsdFIoCnyFYPHS
	 PW+9JfzJuKTF71NHNlRCZXPW1VQVtJVbXLHpryPSrJ0LCOo4uceO8yyq3PvFMUJMCCvC7
	 2a7rHxbeMrPWDoUE8A3peOxZ8WHO62fbSQ3gzKrZ6Ap4rOGEtq7cTP+fKmh5LA+WfA71/
	 chO9OByzvUIsN2IEoRCsJ5Cs0oo8wnN0XS/JNqglJFY7X98SNKZpf8nylx27kpkmitw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786601;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=sRjCIzFuRfILos/0/rxSQBG+uppiuNjs/GP1NDVvoRA=;
	b=BqLjEUVpgCEc0cS9do3+rRrOqwastQoWpeX9xI5jh8A/aEF2RPvnwnHiQMVgRmdgnZe8
	 C0AUzvzINvdDo78tNZY051Kmz2Q0MuAqIVwD9l32wqn5R7RElTkLrkGUgRqWL36CZJP1l
	 7LqcetmD76q8yAgVzco5O5q6lUkBz34WOE5xb9E2qya6T0O8DcZta9zAMbL8+QeutNg3v
	 djzJe4jXMQ2I0cFsrjHEvTqsE1nuByCKE84fnvbLpStGcPJORK8Mr0Zkmw/Dehj9bRyr6
	 j+HnDsnOEzDirkUSsWYo1tp4XVwtfBQZDoZlxP4pGkw01hnV+Do67Y2SCy48H9TeWJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=drjhVC9i;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43088606A320
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43088606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=drjhVC9i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796786599;
	bh=92SWFnsLWiZmpT93zqoQ3iFc0zrvA/gYAir4UBuKJqo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=drjhVC9iQGrgvdjZ58tPCjtLfh6PDnaVKFjprK2nv/dF8k10ECDgJAzq/s3qOTFp4
	 KRkkI5BTwpu5jyLP1Colv4ENe1W2ajX9DcvV5WDiioQTVgLB5czv4qCds2FNDUFTDu
	 zu3u6TvvQX33nbz6SFTMNXxEG/TX88VV7zgS39jve6zL9em6btkOv2zH5yWZN/G10H
	 WmJ4wIT4deCLjkpWlmjVZ3ESYu5rZ+cqarJHMaHJH54CxfLu8dMQ6AychJPyt5Y6+G
	 UPWMqWWmXhaubpyvuT9Bwk9ZQ7Ay/tVXgYWI29pVxt9JN9xQ+Zh1ds6smcpj0OdDQH
	 ATShE91t/J/yg==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 7EBCE17E39D9;
	Wed, 09 Dec 2026 04:23:19 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 09 Dec 2026 05:22:47 +0200
Subject: [PATCH net v2 01/11] net: phy: as21xxx: handle stale link status
 during autoneg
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
Message-Id: <20261209-as21xxx-fixes-v2-1-a867366a7806@collabora.com>
References: <20261209-as21xxx-fixes-v2-0-a867366a7806@collabora.com>
In-Reply-To: <20261209-as21xxx-fixes-v2-0-a867366a7806@collabora.com>
To: Christian Marangi <ansuelsmth@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: kernel@collabora.com, netdev@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>
X-Mailer: b4 0.15.2

From: Christian Marangi <ansuelsmth@gmail.com>

When autonegotiation is restarted, MDIO_STAT1_ANEGCOMPLETE may be
cleared before MDIO_STAT1_LSTATUS. In this case, the link status bit
may still indicate link up even though autonegotiation has not
completed.

Force the link down when autonegotiation is enabled but has not
completed, preventing as21xxx_read_status() from reporting a link up
with an unknown or stale speed.

Fixes: 830877d89edc ("net: phy: Add support for Aeonsemi AS21xxx PHYs")
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index dbe6be963389..3db455314b67 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -657,6 +657,13 @@ static int as21xxx_read_link(struct phy_device *phydev, int *bmcr)
 		return status;
 
 	phydev->link = !!(status & MDIO_STAT1_LSTATUS);
+	phydev->autoneg_complete = !!(status & MDIO_AN_STAT1_COMPLETE);
+
+	/* Consider the case that autoneg was started and "aneg complete"
+	 * bit has been reset, but "link up" bit not yet.
+	 */
+	if (phydev->autoneg == AUTONEG_ENABLE && !phydev->autoneg_complete)
+		phydev->link = 0;
 
 	return 0;
 }

-- 
2.56.0

