Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.77.101.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548309;
	b=akL95As6XFRbymLkoBDP99bIbVvk3yIXWIhRHztCC2WUUa8A1XWaztKr8ctogBOz1MgZ
	 faUlAa1c/wuigkHJ7AcCiMyGFUbo3p1NNPdULcFhHKGMAYBfFrpg66eK9bBxjoNvg8vo0
	 kDILA0TAR1338Tj0jh0X8wz2/+x5/JtcmoeHgoCBvL7CwvUWDdWDKFTgEVrRgoL7gEvEn
	 8LALiaxyxxraqK0zWMHCY2RdXSsOCK9oOf4SSqlHG8IRfmaBrRtcsKIedpE2k3zm5CYwJ
	 CoLjrw2IvTmxwaieuyjhaHPpXDU+9yfTz1YKNMZas/L+Ljrv47rqlfdgsj9dOyMc+Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548309;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-WP-DKIM-Status:X-WP-MailID:X-WP-AV:X-WP-SPAM;
	bh=CdJIoo/5lxoJUazbTTupDDO7Vi292lSf8VcOxC51dS4=;
	b=C8q0QKNz5CXJ8cI7XZNXe7ivB77xzRYM1e9+5WQjwGj/h4rSkXmdCE4WedVczVsKCeuA
	 Vm+8Y6m8MPh1+L7vz4D3w3QKFhprHLcOvtyZq1zioLFY+Ytjl264nrXJ0/sWTM6JTUtBU
	 dEKz++iK8vLKAt0W+vKt5yq/tTTEdBnO3R9/IuyJYWNAwLiq7cSitRJAwgQrhxQsBqMPl
	 2y0XtpwrfFw+JcoWcAkkPF5Rduw5YQchK/VdULwWUP09dDQcc4qEhKcoPL1kzUWYmTEKD
	 vbbzE8cutGILXKZbBJjYxPy4l8My/PGsWsyC+Kvy5uuG9iE/USgZPsHR4iWMzMGwBlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wp.pl;
	spf=pass smtp.mailfrom=wp.pl;
	dkim=pass header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=Beqg9pBM;
	arc=none smtp.remote-ip=212.77.101.12
Received: from mx4.wp.pl (mx4.wp.pl [212.77.101.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C5B6606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 12:45:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C5B6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wp.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wp.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=Beqg9pBM
Received: (wp-smtpd smtp.wp.pl 21509 invoked from network); 29 Dec 2026 13:44:58 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wp.pl; s=s20261130;
          t=1798548298; bh=CdJIoo/5lxoJUazbTTupDDO7Vi292lSf8VcOxC51dS4=;
          h=From:To:Cc:Subject;
          b=Beqg9pBMVl+HB4botQdeWqTyVgG7JWyRS2503yx2ZMrhpo+V7fmbXoKujIeuZbJ+z
           Ssl/vGpZFpR0/hepThp5XQ4qrlYxThv/yzdiIp/13K78sJ8HMqJKRznlMUr7ovYnSv
           aZ72KvgU93QEFntKZii8Y+kUZ544tbEP6AUePBIs8UrnNBnheot0Tv0B4+KrkNJH72
           5WohT8EUeZX8R0en4EBKx9q8clGmoWAWJKsmPB9nufanzxkqIjjCXnlEvjyu9GlgwV
           +oLN0oihhyr1eKhq89vfXKTsVF78DT/UsrVz23K2x5zWhBgZD5SnueL0brJp4aUxAR
           ck/rkF6Rkaozw==
Received: from abajkowski.lan (83.5.234.122.ipv4.supernova.orange.pl [83.5.234.122])
          (envelope-sender <olek2@wp.pl>)
          by smtp.wp.pl (WP-SMTPD) with TLS_AES_256_GCM_SHA384 encrypted SMTP; 29 Dec 2026 13:44:58 +0100
From: Aleksander Jan Bajkowski <olek2@wp.pl>
To: ansuelsmth@gmail.com,
	andrew@lunn.ch,
	olteanv@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	xiaofeis@codeaurora.org,
	netdev@vger.kernel.org
Cc: Aleksander Jan Bajkowski <olek2@wp.pl>
Subject: [PATCH net] net: dsa: qca8k: check for NULL phy in port_enable
Date: Tue, 29 Dec 2026 13:44:29 +0100
Message-ID: <20261229124436.1389523-1-olek2@wp.pl>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-WP-DKIM-Status: good (id: wp.pl)                                                      
X-WP-MailID: fb0478981f077ad3713a732448bf7517
X-WP-AV: skaner antywirusowy Poczty Wirtualnej Polski
X-WP-SPAM: NO 0000000 [AVNw]                               

When a user port has no attached PHY (for example an SFP cage), dev->phydev
is NULL when dsa_user_open() calls dsa_port_enable_rt(). Calling
phy_support_asym_pause(NULL) unconditionally in qca8k_port_enable() causes
a NULL pointer dereference in phy_copy_pause_bits().

Check that phy is non-NULL before calling phy_support_asym_pause().

Fixes: abb48f801396 ("net: dsa: qca8k: enable port flow control")
Signed-off-by: Aleksander Jan Bajkowski <olek2@wp.pl>
---
 drivers/net/dsa/qca/qca8k-common.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/dsa/qca/qca8k-common.c b/drivers/net/dsa/qca/qca8k-common.c
index 87e623ce43c1..81baa9be06a5 100644
--- a/drivers/net/dsa/qca/qca8k-common.c
+++ b/drivers/net/dsa/qca/qca8k-common.c
@@ -746,7 +746,7 @@ int qca8k_port_enable(struct dsa_switch *ds, int port,
 	qca8k_port_set_status(priv, port, 1);
 	priv->port_enabled_map |= BIT(port);
 
-	if (dsa_is_user_port(ds, port))
+	if (dsa_is_user_port(ds, port) && phy)
 		phy_support_asym_pause(phy);
 
 	return 0;
-- 
2.55.0

