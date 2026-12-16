Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412193;
	b=FMBjvFPZsK9McooTgBF+zAT2VXCRkanmxBmZemewSof2CtH0TSRWMkcLZqdVwHNEwrDL
	 um8YkY5tZD/X+btx91MaW1Re5pYqCPmEnyAvCHxSMY/1MoIbwZBXmLFtlOUr8DG1RPnui
	 vI7TAGmQiwxrtLwUSBwDWN+NkbpRLl5eyNG9vUpkrzlVZoxa27y2bIATnQy44m+jXKB+0
	 CWfkfCwe/N9FP3Ks/dfM4fL4AGGk7YAJ4NRJ/B6Sw1cyP0Ome8Lp5uya9lkxadPLG+wvH
	 WNhlgsnywfNGUWzT2vQXp7PNghkiinfxjhhndh3EBNpwz11b6kU3z/cGMSMRY5ZwjUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412193;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=I+G+ZDFPb4FfbpdCyFfeOwCDzp3rlKHbt4LCLi1AOSE=;
	b=mb1pz3YtqnuftDJR9ikJvRAr4hj4OFJ6sVAcDQ+GpH5D/7ZFg6DrLf5LvhTwr6sL4oGH
	 WvRjIk4qWyUWb4wfUW81eru4u+b9Ydhqtus75dUe/w3ByOx2twfeOC2rcBca+C685j9rs
	 e35uHPqKH0uoBog3IiFtXha2Rwb8jGmo5n3IKiyUKkyvFrUaOueA78QVqyp4/GAJpXDGg
	 t4SL31ApfDKFr/V1hR9vhZsqK0S5E+gO9wsRf2BmFh0MCh4XZVY5Tc1sMBCGQ/Q9Sn4vS
	 BuQIifvYPSTh9HGJccwArW6403AYtjX0Sa2jmxcP/GsYP6WDDX0py0EmgXse7g7Q3gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Amkzt2JR;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=MX+pyMks;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E9DF606A33D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 09:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E9DF606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Amkzt2JR;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=MX+pyMks
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797412191;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=I+G+ZDFPb4FfbpdCyFfeOwCDzp3rlKHbt4LCLi1AOSE=;
	b=Amkzt2JR5/r3QIJxhn87jgKeuxFWEEhOIXQOmW5CxRWl8DmiUKhWvLGcqUSHBSIBtSdtjS
	7GJbD2W13QJ/6Jc97FLMmUjSrF6cIn2YBaoOzBLSsj+TRGU8VKln7nVr5gTXZXsPdmlS0D
	deRNPlsJvBzWiDcF5sqFzZ5Ky7RpckC9GCBh13N93pZ6vtv5kmLzJoeUPBENxFH2RNPM8r
	S/f3lE+r195KsUFpBZkcgqysaaQ8e7aP9DlqHONURk1pcagfmNYlpHK6AAXWyvILP6HA4e
	c5i80nXYSM8G05wE9uyqsIhJ4/YfmTxG3X/+QHiX76bRdNyySeXHAWMKEfy0gg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797412191;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=I+G+ZDFPb4FfbpdCyFfeOwCDzp3rlKHbt4LCLi1AOSE=;
	b=MX+pyMksyC4I5dcwHsSMyMm2EQVtp507x9UkiefYn44fdnLoACdxoPp36e6AXCTwvj739n
	zXoJ3VF8NRRYZGDQ==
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
Subject: [PATCH net-next v16 7/8] hsr: Move struct hsr_ethhdr to a global header
Date: Wed, 16 Dec 2026 10:09:16 +0100
Message-ID: <20261216-hsr_ptp-v16-7-4e49015e0e14@linutronix.de>
In-Reply-To: <20261216-hsr_ptp-v16-0-4e49015e0e14@linutronix.de>
References: <20261216-hsr_ptp-v16-0-4e49015e0e14@linutronix.de>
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

