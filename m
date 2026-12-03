Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.65.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285121;
	b=xicbcnxmS158HaY2Q3r3qXOLqewJqc1RVE47ZniVDxo7T56SFjsA56SeAqYCGYoNsWso
	 tRlgogKXRNDkgrmGREl3DkwKf3vTjE7wN6qTEY0jak+5e4PaG1yRS1GK6KfpW2JoM/wCc
	 1KoXt9HkxuJQIzGd1/OJlezXledSl6EPfyDr+FOC/ipHOEeAX1UwC21C7g0tfZZ+17Bfb
	 7k26wyfv1ZyX+QIcyMbJtRwLiltAuJiQvuCmatAIQwqG/peQdNQU9cGc4fWn0j6RGf6hA
	 l9fHJd59gli2u5mlxmoCkOb+P2I3+VRhkkkcmT0WKoEP9Ca8i+3yRCReDRhcWO5SgjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285121;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Flowmailer-Platform:Feedback-ID;
	bh=RjWpVDxfHe9Opr2vui4JpC2POXVBRW5iT+TU2mB1mzc=;
	b=1fEWBCrToabZdeba38zlWJTrqbEDB0A32iqDr4yuJYI3gpF/GRsKNM5U2JrbcFVTkEnz
	 vyGlRGYWdxQuk4uOmwMD93qWA0x8wvNLrztr4Eq/IiArMr/i7s7n6+FNV+206RsReRR94
	 OmOAk1n0R3LGmydX7P437dPdG6+F9jW1WstzE6hzmm6zGvPYwk38+AsZbD9HvWvtVYuGe
	 vjR3cOWm1gUMoV/lDcr9GhAfP86FhQIidxVnZnxx1MlBkEXtBN1ckVRHv2PGWTOeyOgqB
	 ciG5wIqKOWmTUrYfhhkw0U7GA2w0nO+GEkgIBSLrsLtytm6crZPQIssk0eQalENQT3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=CuwROPGS;
	arc=none smtp.remote-ip=185.136.65.227
Received: from mta-65-227.siemens.flowmailer.net (mta-65-227.siemens.flowmailer.net [185.136.65.227])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE367606A683
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 08:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE367606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=CuwROPGS
Received: by mta-65-227.siemens.flowmailer.net with ESMTPSA id 2026120308051858f4050faf000207d4
        for <netdev@vger.kernel.org>;
        Thu, 03 Dec 2026 09:05:18 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=alexander.sverdlin@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=RjWpVDxfHe9Opr2vui4JpC2POXVBRW5iT+TU2mB1mzc=;
 b=CuwROPGSF+k+1Z/VyfkEhATO3VlPBuRfAjZclV6nuj15NybrHa/dWE7o89rp8zP+7UciHd
 BuOP5opqbZPbNjGeiGyFpLbgdTXWdTcrBozCMhkkWHB8VXY1rBIB0QWqTJ35JtRoaCHScA30
 uHTnMxsmKbwnRFhN5HtJRecC3TryiYdlVZ/FgJPIN5WjvPj+FXARAAzsNNY7xSI6LJ2iOihB
 We3XQgtp6zRcyWIcW4rWWCZpRbQHH8Dzq1X+KjikLcmiI7+uzK+bBZ1gd4khODKVN6rFbiYP
 eUB7mNQ3I/SGbnDHPUDA31JEy459i2LT0+I/iGrce7LaJlAcayjG3nVw==;
From: "A. Sverdlin" <alexander.sverdlin@siemens.com>
To: netdev@vger.kernel.org
Cc: Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	Siddharth Vadapalli <s-vadapalli@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Kevin Hao <haokexin@gmail.com>,
	Guangshuo Li <lgs201920130244@gmail.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Murali Karicheri <m-karicheri2@ti.com>,
	Grygorii Strashko <grygorii.strashko@ti.com>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	linux-omap@vger.kernel.org,
	Lukas Stockmann <lukas.stockmann@siemens.com>
Subject: [PATCH net-next 3/3] net: ethernet: ti: cpsw: don't untag frames on DSA conduit
Date: Thu,  3 Dec 2026 09:05:11 +0100
Message-ID: <20261203080514.577407-4-alexander.sverdlin@siemens.com>
In-Reply-To: <20261203080514.577407-1-alexander.sverdlin@siemens.com>
References: <20261203080514.577407-1-alexander.sverdlin@siemens.com>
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
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-456497:519-21489:flowmailer

From: Alexander Sverdlin <alexander.sverdlin@siemens.com>

cpsw_rx_vlan_encap() strips the VLAN tag of received frames and passes it
as hwaccel tag, unless the host port is in the force untagged egress mask
of the VLAN. In the latter case the tag is lost. In dual-MAC mode this is
the case for the port VLANs, which default to VID 1 and 2 if not
configured in DT.

DSA tagging protocols which carry information in the VLAN tag, like
LAN9303, which encodes the source port in the VID, then interpret the
payload as the tag. Frames from LAN9303 port 1 are dropped with "Dropping
packet due to invalid source port".

Hand the frames to DSA as received if the netdev is a DSA conduit.

Fixes: 4b41d3436796 ("net: ethernet: ti: cpsw: allow untagged traffic on host port")
Tested-by: Lukas Stockmann <lukas.stockmann@siemens.com>
Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
---
 drivers/net/ethernet/ti/cpsw_priv.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/ethernet/ti/cpsw_priv.c b/drivers/net/ethernet/ti/cpsw_priv.c
index 0580a7885d339..60f9db93ba735 100644
--- a/drivers/net/ethernet/ti/cpsw_priv.c
+++ b/drivers/net/ethernet/ti/cpsw_priv.c
@@ -18,6 +18,7 @@
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/skbuff.h>
+#include <net/dsa.h>
 #include <net/page_pool/helpers.h>
 #include <net/pkt_cls.h>
 #include <net/pkt_sched.h>
@@ -248,6 +249,10 @@ void cpsw_rx_vlan_encap(struct sk_buff *skb)
 	/* Remove VLAN header encapsulation word */
 	skb_pull(skb, CPSW_RX_VLAN_ENCAP_HDR_SIZE);
 
+	/* VLAN tag may carry DSA tagging information, keep it intact */
+	if (netdev_uses_dsa(skb->dev))
+		return;
+
 	pkt_type = (rx_vlan_encap_hdr >>
 		    CPSW_RX_VLAN_ENCAP_HDR_PKT_TYPE_SHIFT) &
 		    CPSW_RX_VLAN_ENCAP_HDR_PKT_TYPE_MSK;
-- 
2.56.1

