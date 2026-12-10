Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902058;
	b=rL9NSkmqHTeoie9PkvRgUfbZ8629t/9kDMvF/j63Cbb+ZKsh57aMxgL4RLx17TiozNGw
	 4rt5fH78uj0/3PwbdISqbVrydJJe0fq8Lbrv9awPUmzFa9eZVLOuWvJn4V+GA5/hWNWlI
	 k9LSjfsz2q5aNVjfPDi6JiHQzOE+CrTrI9t/xUNZO/xNZLLlndVQuLnSQF7+6UWvUhY3B
	 e/nutbgeYW3R+YG1G7ZSpEcyk7dSaeLY5lE5JziPjd32VQCMQI+te4vB4CFtoI0UwoB2V
	 YUV2nXhxTvJRauZwcfHLrGmp7Ay71ZOL2QV5OKhHX/ewoo8YHTL5XTFmAspC4Y9Wzog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902058;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=I+G+ZDFPb4FfbpdCyFfeOwCDzp3rlKHbt4LCLi1AOSE=;
	b=OMYkD1AB8T6MpEQB9knKP3jW8pEWGxKfYEP9nV307QrVFHWqb6+vrQTkyRKmbNZeiQlT
	 uDery1GouJDrqXuPkXZBT0NxQKNFpmRhUTnYM8C2zallxTFaiZYnQ3a3bHOZyuml5IMXV
	 KgULxy4q5f8N/v5JNmjtTXpkXZPttOxwE04WqhO6sAMOSco4CfW1u7E2kmlG27XriZlHO
	 o5muJFTDOa2R6JCwHWkz/chU18ecC9nzK1KOMV8GLb3g88UYGG6ya0ksTFwGiBevdKJz+
	 wbfflNqsAjxsz9rdrdg2qniRca92KUs+eFjwAtLD3PTmMhdC6uROpapClsPUL5cXE+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=uMK8uKGQ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Gq7ztHcY;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B32C1606A686
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 11:27:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B32C1606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=uMK8uKGQ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Gq7ztHcY
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796902053;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=I+G+ZDFPb4FfbpdCyFfeOwCDzp3rlKHbt4LCLi1AOSE=;
	b=uMK8uKGQ9M3Vxcl7+u2QO+ATQrQPBLY1sG3aIUr8bh3dRum9m4zXk+fsnbicd6ikzvm2dj
	MX4LfIBtxZEjar1AW6a7xIfcm3LYwTytu6Ti3oYldszFEFrCKSFvG88C8oLOVFK9E7X83j
	rbEOtUc8QGoIgmD2rdrLWKppZ2nz7PsdEMdMa3a0+4w4TEYWT1eSM3FgG5+fd9e00BTLOd
	2TeAN/O5vRgAEHsQouUg3MwT4KCXdafx7ASwVuISEaENKOZL8qhKdO/usviglwlmzLr/9R
	LzVjmCuxoAzN9Gfuj3On7curmxaW04RgaQGpYKFojYQo0xNj+caSdIhv914uSg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796902053;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=I+G+ZDFPb4FfbpdCyFfeOwCDzp3rlKHbt4LCLi1AOSE=;
	b=Gq7ztHcYQlVIBtwHHWEB5XhECVxZqRJD3+/YkLq3bjMwdj7Qgf1hQ3K7i+hBBlvi/I/qTK
	0u78x1qz11tx0jAw==
To: netdev@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	"(JC), Jayachandran" <j-rameshbabu@ti.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Danish Anwar <danishanwar@ti.com>,
	Daolin Qiu <d-qiu@ti.com>,
	"David S. Miller" <davem@davemloft.net>,
	Felix Maurer <fmaurer@redhat.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Neelima Muralidharan <neelima@ti.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Praneeth Bajjuri <praneeth@ti.com>,
	Pratheesh Gangadhar TK <pratheesh@ti.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Eric Dumazet <edumazet@kernel.org>
Subject: [PATCH net-next v15 7/8] hsr: Move struct hsr_ethhdr to a global header
Date: Thu, 10 Dec 2026 12:27:23 +0100
Message-ID: <20261210-hsr_ptp-v15-7-a18a18130a52@linutronix.de>
In-Reply-To: <20261210-hsr_ptp-v15-0-a18a18130a52@linutronix.de>
References: <20261210-hsr_ptp-v15-0-a18a18130a52@linutronix.de>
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
Content-Transfer-Encoding: quoted-printable

In the offloading case the network driver needs to inspect the HSR
header to find out if the encapsulated type is a PTP packet where it
needs to suppress offloading of the packet.

Move the header so it can be included by the driver.

Reviewed-by: Daniel Machon <daniel.machon@microchip.com>
Signed-off-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
---
 include/linux/if_hsr.h | 6 ++++++
 net/hsr/hsr_main.h     | 5 -----
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/include/linux/if_hsr.h b/include/linux/if_hsr.h
index f4cf2dd36d193..d0773a60c4fd0 100644
--- a/include/linux/if_hsr.h
+++ b/include/linux/if_hsr.h
@@ -3,6 +3,7 @@
 #define _LINUX_IF_HSR_H_
=20
 #include <linux/types.h>
+#include <linux/if_ether.h>
=20
 struct net_device;
=20
@@ -38,6 +39,11 @@ struct hsr_tag {
=20
 #define HSR_HLEN	6
=20
+struct hsr_ethhdr {
+	struct ethhdr	ethhdr;
+	struct hsr_tag	hsr_tag;
+} __packed;
+
 #if IS_ENABLED(CONFIG_HSR)
 extern bool is_hsr_master(struct net_device *dev);
 extern int hsr_get_version(struct net_device *dev, enum hsr_version *ver);
diff --git a/net/hsr/hsr_main.h b/net/hsr/hsr_main.h
index 53e95bae0ee27..36eb82774000c 100644
--- a/net/hsr/hsr_main.h
+++ b/net/hsr/hsr_main.h
@@ -72,11 +72,6 @@ static inline void set_hsr_tag_LSDU_size(struct hsr_tag =
*ht, u16 LSDU_size)
 				       0xF000) | (LSDU_size & 0x0FFF));
 }
=20
-struct hsr_ethhdr {
-	struct ethhdr	ethhdr;
-	struct hsr_tag	hsr_tag;
-} __packed;
-
 struct hsr_vlan_ethhdr {
 	struct vlan_ethhdr vlanhdr;
 	struct hsr_tag	hsr_tag;

--=20
2.55.0

