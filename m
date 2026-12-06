Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.38.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575206;
	b=bSCQol0FBL87SiNwMOvZe6uKxxT3XgSvpHzQvfLmrWVlm9WitZRHV0Rsvv4RX+YOv5Px
	 l8Nz+DH6UPEICSww8KHlrNgnUO21S+IBPvJjifBQFXlo7OQRZiGY4z/Mj4Y1FU3k/NlT+
	 QNgYjiNYc9ZqpjSze7btf0E2NkamJXIUReur5db0KWhQxNWdwN8eNTMzLhVMeItmllkwf
	 8BmVWsckLQjbP8ZvEFDbXBRIpSd809FFXIFJe13kzRvJLbJJHQLot/H0tngOC2bafWBZY
	 jqQ2Qb7WI82iEoJjgm7FmbPJPz9L9yI++zYjWI3+4TllnsFH5JLt5lpZY5/HCcIIKVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575206;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u716z6L0QPmvjGK2V1BWDqIw0EvlUQFQZ/zVJrh0pxo=;
	b=mamPtNCoYL3nDlxe7mO7Or1TIiqhu2zGu5EnaImo7+2x0xuCeENL1rKe6q7xLAw5RPpC
	 nZvCRtxtpvIyzqKdCTTI56R2wTYtg+Wt4AE3J2hGC2sFmks9ywxrXAVn9ch2gpfeEE4U4
	 hQTlTll0oaXxE3gJ8fLWJpIn/am0Y5xFlt1sx1wVBDyNk0nbXBNtQbqQgNzxbtpYbHAS1
	 v/ac/Q8clu9A66CUl0TFS8JVhoQJ1lOxEy7hGR7qC677JkTIcRll0lg7eC8Xwe1XGRpFT
	 hvKa1dHuF0bZuNIiApr+ugMgIUOArY/mFbwnz4A2oMuzzl60vdsqTcP/ABJaMRpbCbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=simonwunderlich.de;
	spf=pass smtp.mailfrom=simonwunderlich.de;
	dkim=pass header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=jMCbc+gB;
	arc=none smtp.remote-ip=23.88.38.48
Received: from mail.simonwunderlich.de (mail.simonwunderlich.de [23.88.38.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 86D6C606A322
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 16:40:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86D6C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=simonwunderlich.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=simonwunderlich.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=jMCbc+gB
Received: from kero.packetmixer.de (p200300fa272FFf8092f7dfc00a5AA0Eb.dip0.t-ipconnect.de [IPv6:2003:fa:272f:ff80:92f7:dfc0:a5a:a0eb])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.simonwunderlich.de (Postfix) with UTF8SMTPSA id 367F2FA114;
	Sun, 06 Dec 2026 17:39:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=simonwunderlich.de;
	s=09092022; t=1796575197;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=u716z6L0QPmvjGK2V1BWDqIw0EvlUQFQZ/zVJrh0pxo=;
	b=jMCbc+gBrcn84QCWCnlP2w9ONVIV4Xn8Glv4R0yYbfF7cEpW2P4NSQ6SVj5y+Qy4wsHErU
	+RVMzHzSW5zDaBDmxOPWEyz26WH+Ua6zb5Zi0xXffHG7uZxjxBArxcmoy2hv1I7lHEyR9t
	XZ4b8lmOJI3qUK6DJMS3hHV9jOslWM6aD0bVWKJ+S2876/tVrE87j9XXFZdrVFCz8AMqQW
	n9lF4kCGNKTJ0DbKWIoU5z2Oq2D4wyW9C7nlniTL2n/ga4e32l7k2k8DkbsKUn8Aeo5GBu
	p5BwP5k3zylQE7y8XKC3nx4wMdV3hermoh7692WRZYYwpJHpGVMexOe4SQPJXw==
From: Simon Wunderlich <sw@simonwunderlich.de>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	b.a.t.m.a.n@lists.open-mesh.org,
	Sven Eckelmann <sven@narfation.org>,
	Simon Wunderlich <sw@simonwunderlich.de>
Subject: [PATCH net-next 02/15] batman-adv: remove unused debug log setup declarations
Date: Sun,  6 Dec 2026 17:39:41 +0100
Message-ID: <20261206163954.1957972-3-sw@simonwunderlich.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206163954.1957972-1-sw@simonwunderlich.de>
References: <20261206163954.1957972-1-sw@simonwunderlich.de>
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

From: Sven Eckelmann <sven@narfation.org>

The commit aff6f5a68b92 ("batman-adv: Drop deprecated debugfs support")
removed batadv_debug_log_setup() and batadv_debug_log_cleanup(). Their
declarations and the inline stubs for !CONFIG_BATMAN_ADV_DEBUG were kept
in log.h. Nothing uses them anymore. Remove them.

Signed-off-by: Sven Eckelmann <sven@narfation.org>
Signed-off-by: Simon Wunderlich <sw@simonwunderlich.de>
---
 net/batman-adv/log.h | 18 ------------------
 1 file changed, 18 deletions(-)

diff --git a/net/batman-adv/log.h b/net/batman-adv/log.h
index 9f3aed826dea..03a48d9ef889 100644
--- a/net/batman-adv/log.h
+++ b/net/batman-adv/log.h
@@ -14,24 +14,6 @@
 #include <linux/compiler.h>
 #include <linux/printk.h>
 
-#ifdef CONFIG_BATMAN_ADV_DEBUG
-
-int batadv_debug_log_setup(struct batadv_priv *bat_priv);
-void batadv_debug_log_cleanup(struct batadv_priv *bat_priv);
-
-#else
-
-static inline int batadv_debug_log_setup(struct batadv_priv *bat_priv)
-{
-	return 0;
-}
-
-static inline void batadv_debug_log_cleanup(struct batadv_priv *bat_priv)
-{
-}
-
-#endif
-
 /**
  * enum batadv_dbg_level - available log levels
  */
-- 
2.47.3

