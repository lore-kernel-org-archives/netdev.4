Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038622;
	b=QVy2ID16gTPcvR/lBFA5/ZIWaEm1DXnMDjP6PLWz9gosSJcopKTJE+OYtJmnMS4k1vgu
	 y9j7YoVc8gNryhIj2D7uP+4Bf6KHt5KkQ+USTw+Ybg798UXxaWGVmlFe1JpL18x50wZz0
	 +Y9K3PhB+AU03ciuCE5gqFQ1t+SCgarhs8m6fOHz/uCtuoO17TRnzCuHxPRGhFfOmRlGC
	 PcdF8NRcJtJwo1zP3GOESJIw0GlnIyUXuw0F+iar+AslUHqgq8t55YSb9pG8beVeAEtcO
	 qEyHh+p+GGYCVyV4Rdce/TFAKudfQesxi2z1q1bU8h/5Q/kBWA7cqsN+YDaTJJFiIug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038622;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i9afZHuSW+a1g2xjOPjwICMCVBRqfc/1wA92fqfSSj0=;
	b=dxY+YJNDdblgXTOBBxnkEa02W82rF0K3id0rSKCOSgikuG+C4tcqJoXmugZWtrQznMOa
	 Ers940hbZMis2g2Fg8rql1k2b+pDkyrcu6a3nwetfn5rd/oLYROxwVUxIJeGeA8c9InOr
	 r0KefTnySBmnj967Bd47CIvj1B1JBY7hk+xwCBW6UWur2/8lfKeO8NCfngutFEavegNLT
	 b48gORSFMDeMmkFq7BFZatcmQDX0alpmkep4/kOOziT8DJXUtR2Zzj8ccyGPnoCfbCLxZ
	 +IdGa9t4acS2Vwh68RtJ5IbCL2LGFbNF6sa7QymqTD3zJSQp/fFmYTq7+gnrEIWHiDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YG859byy;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81CDB606A320
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:37:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81CDB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YG859byy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796038623; x=1827574623;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=i9afZHuSW+a1g2xjOPjwICMCVBRqfc/1wA92fqfSSj0=;
  b=YG859byyFSvAs12t0guf9Vu1cvZVzfX8se41zPyDPmRGBxft1c8nc09O
   3ZPCqL0tgCTerzx3usxP4u9le0lqPGoTGcepYwAwVZvZuUMweOTs3SzAo
   R9gtghnStxf+JSxJxCysb7eq13KyMmYesDf2zc3n94kNcsXgZmNcsrp8J
   qpdHzxBS+ZRC4nBGoRuY+B+UIzj3aj/dV0zzJvpeWiZjjBXytL6ABM85P
   +CovPceflyw4oaLmxnLx3zqwcNeY7V1LUEEZktpO1mN2ZAhchxl4i/GdD
   +Gv2SiHSPrVQW7n+JIfvpweRoEBBJO/p3HhdsrJDiODFtfYuq6lWfFe9u
   A==;
X-CSE-ConnectionGUID: kcBFHtiyQp+soqImgMQfuQ==
X-CSE-MsgGUID: 72lJb1ojQfmJiX0o4frtSw==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4769623"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4769623"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 03:37:01 -0800
X-CSE-ConnectionGUID: ZrJWQmaERY658qcrJtBQ4Q==
X-CSE-MsgGUID: tudQcWhZSRKygIPa6/BD+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="14671904"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa011.fm.intel.com with ESMTP; 30 Nov 2026 03:36:58 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 9F20780; Mon, 30 Nov 2026 12:36:57 +0100 (CET)
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: netdev@vger.kernel.org
Cc: Yehezkel Bernat <YehezkelShB@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Mika Westerberg <westeri@kernel.org>
Subject: [PATCH v3 1/4] net: thunderbolt: Fix race condition when the link is torn down
Date: Mon, 30 Nov 2026 12:36:54 +0100
Message-ID: <20261130113657.3440005-2-mika.westerberg@linux.intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261130113657.3440005-1-mika.westerberg@linux.intel.com>
References: <20261130113657.3440005-1-mika.westerberg@linux.intel.com>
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

From: "Mika Westerberg (Intel)" <westeri@kernel.org>

When the link is torn down tbnet_tear_down() cancels connected_work
before taking connection_lock, but a ThunderboltIP login from the peer
can queue it again right after. That connected_work can run concurrently
with the teardown and restart the rings after they were stopped and the
buffers released.

Fix this by disabling login_work and connected_work for the duration of
the teardown, and release the data path resources only when the carrier
is on, which tbnet_connected_work() sets once they all are set up.

Fixes: e69b6c02b4c3 ("net: Add support for networking over Thunderbolt cable")
Cc: stable@vger.kernel.org
Signed-off-by: Mika Westerberg (Intel) <westeri@kernel.org>
---
 drivers/net/thunderbolt/main.c | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/drivers/net/thunderbolt/main.c b/drivers/net/thunderbolt/main.c
index cf51b9c39f4e..ede105cdc3a3 100644
--- a/drivers/net/thunderbolt/main.c
+++ b/drivers/net/thunderbolt/main.c
@@ -368,15 +368,22 @@ static void tbnet_free_buffers(struct tbnet_ring *ring)
 
 static void tbnet_tear_down(struct tbnet *net, bool send_logout)
 {
-	netif_carrier_off(net->dev);
-	netif_stop_queue(net->dev);
+	bool connected;
+	int ret;
 
-	stop_login(net);
+	disable_delayed_work_sync(&net->login_work);
+	disable_work_sync(&net->connected_work);
 
 	mutex_lock(&net->connection_lock);
 
+	connected = netif_carrier_ok(net->dev) && net->login_sent &&
+		    net->login_received;
+
+	netif_carrier_off(net->dev);
+	netif_stop_queue(net->dev);
+
 	if (net->login_sent && net->login_received) {
-		int ret, retries = TBNET_LOGOUT_RETRIES;
+		int retries = TBNET_LOGOUT_RETRIES;
 
 		while (send_logout && retries-- > 0) {
 			netdev_dbg(net->dev, "sending logout request %u\n",
@@ -385,7 +392,9 @@ static void tbnet_tear_down(struct tbnet *net, bool send_logout)
 			if (ret != -ETIMEDOUT)
 				break;
 		}
+	}
 
+	if (connected) {
 		/* Tear the paths down before stopping the rings.  This mirrors
 		 * tbnet_connected_work(), which enables the paths last so the
 		 * Rx ring is primed before packets can arrive.  Stopping a
@@ -419,6 +428,9 @@ static void tbnet_tear_down(struct tbnet *net, bool send_logout)
 
 	netdev_dbg(net->dev, "network traffic stopped\n");
 
+	enable_work(&net->connected_work);
+	enable_delayed_work(&net->login_work);
+
 	mutex_unlock(&net->connection_lock);
 }
 
@@ -645,7 +657,8 @@ static void tbnet_connected_work(struct work_struct *work)
 		return;
 
 	mutex_lock(&net->connection_lock);
-	connected = net->login_sent && net->login_received;
+	connected = net->login_sent && net->login_received &&
+		   netif_running(net->dev) && netif_device_present(net->dev);
 	mutex_unlock(&net->connection_lock);
 
 	if (!connected)
-- 
2.50.1

