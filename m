Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613815;
	b=cBekzm99ncb6VRxfq5/lJKkCeeyt6Ianl9JDJ8lWC+r87uwhUG2zFP4nrOgtHncE8GAv
	 KQpQoGH+T0DpfKH/A3b9vcpPfVMpBG4NwwDJDmCN0kKskX1bBbXUZIrRMdKtIeSvoQjrB
	 q+z1oRgbx9TmYb+UF08y5wKoMWE1Itxi1z16a2qp+ZqGc3H1E4Sh01pN7GlMAM8w1/Nkd
	 qVZGZJ2ydaTNCF0CCusR7+YbCxN8bcKECHARdqIdlyAVLBrmT/yPvBkbhHR1MbFoevtf5
	 4n2XJdxDB3MfEqAv0CFH+xVcZ3fuqoisdoh/3biwIJM6rQ0T9cgncIS6Qim1amJd3fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613815;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Flowmailer-Platform:Feedback-ID;
	bh=L97PmqpkmERr9vzzbWBtEX8192j8564hQtgqmKKJp8M=;
	b=hshckm5J7beTKgYJ/UPTQBiM42hu6NruLQ21vzmfMmpr03FGMn5DfGAdn3TIdauS10pU
	 oGer11Poz4bbfXhovFZepGVS5tXsqaekx9qjuSqkFO5n2WbRDNJzhSRwUdOguj8JaLXg7
	 G7IwfMIbySEvMvA1xU6AF0xLOKvH+B7cvqLXGSkNVEbuGMqSduO08P0kurFYA7JkL0NgR
	 99w945H5Lc+Mm9v+B/k5eGNodamvbcAzppc7UIx6DRnQid4mSW2ynqjcYoBWAi71Tx3PN
	 0QttezxF5e4dKURwbBXYLVgRR5GlmtPSlNAOyJ2VR+87XZEeFdHlcxq6jR6/2JxZHJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=J0rj8rZ8;
	arc=none smtp.remote-ip=185.136.64.226
Received: from mta-64-226.siemens.flowmailer.net (mta-64-226.siemens.flowmailer.net [185.136.64.226])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B572606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 17:10:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B572606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=J0rj8rZ8
Received: by mta-64-226.siemens.flowmailer.net with ESMTPSA id 20261218171006fc6e231f5c00020787
        for <netdev@vger.kernel.org>;
        Fri, 18 Dec 2026 18:10:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=alexander.sverdlin@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=L97PmqpkmERr9vzzbWBtEX8192j8564hQtgqmKKJp8M=;
 b=J0rj8rZ82qyhkLVSvg5ZQaIOTpF3LqTo7HhM+pduUFGVfNFKrocie4OLK0OZs7d8FOf/g1
 UOa1GdoB3BKUukgsOFtZArgYGkK9q7h6efIk7nhOQdA+WKGjm5GWb7MPrjfP33ZTuoDjDN8K
 HWwISEq1WLUlUp//Iym+HPozNh3MC93jSCPoIjjB5eQFMLoe0P/FlU2Mi+4okfoN2H+WJciZ
 rbrL+U4z+OkCkq+8ErDqM+/RpokP/9CYI98ejyAhaMCWDnZHPoCgvpgiw5pwYbnHbk/vOxx9
 A3pksh1a5bQFOR0DAuJ7Bfi2M4218H/z7VzTlYSaNAyAjaEfRcJ7ak+w==;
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
	Simon Horman <horms@kernel.org>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Kevin Hao <haokexin@gmail.com>,
	Guangshuo Li <lgs201920130244@gmail.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Murali Karicheri <m-karicheri2@ti.com>,
	Grygorii Strashko <grygorii.strashko@ti.com>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	linux-omap@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH net-next v2 2/2] net: ethernet: ti: cpsw: forward unknown VLANs in promiscuous switch mode
Date: Fri, 18 Dec 2026 18:09:59 +0100
Message-ID: <20261218171001.2678600-3-alexander.sverdlin@siemens.com>
In-Reply-To: <20261218171001.2678600-1-alexander.sverdlin@siemens.com>
References: <20261218171001.2678600-1-alexander.sverdlin@siemens.com>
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

In switch mode the ALE is VLAN-aware. According to the ALE ingress process
in the AM335x TRM (SPRUH73Q, 14.3.2.7.2.1), a VLAN-aware ALE which doesn't
find the VID of a received frame uses the Unknown VLAN register
(ALE_UNKNOWNVLAN) in place of the VLAN entry: its member list,
(un)registered multicast flood and force untagged egress masks. The
register is left at its reset value 0, so the member list is empty and such
frames are dropped even if the interface is promiscuous. This is where the
"drop packet if VLAN not found" behaviour of ALE_VLAN_AWARE comes from;
a VLAN-unaware ALE uses all-ports masks instead.

This breaks DSA switches with VLAN-based tagging protocols, like LAN9303,
which encodes the source port in the VID: DSA puts the conduit into
promiscuous mode, but the ALE drops the frames coming from the switch.

dual_emac mode already bypasses the ALE in promiscuous mode. In switch mode
program the unknown VLAN member list and flood masks to all ports while
promiscuous. ALE_VLAN_AWARE stays set, so known VLANs keep their own masks,
and the unknown VLAN force untagged egress mask stays 0, so the tags are
preserved.

While promiscuous, frames of unknown VLANs are also forwarded between the
slave ports. In switch mode every VLAN the host knows is already a member
of all ports (cpsw_add_default_vlan(), cpsw_add_vlan_ale_entry()) and
promiscuous mode already floods unknown unicast, so this extends the
existing behaviour to VIDs the ALE doesn't know.

Tested on AM3352 in switch mode with a LAN9303 behind the only enabled
slave port: the frames tagged by the switch now reach the host.

Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
---
 drivers/net/ethernet/ti/cpsw.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/net/ethernet/ti/cpsw.c b/drivers/net/ethernet/ti/cpsw.c
index 898f2b747739d..3c800de791a99 100644
--- a/drivers/net/ethernet/ti/cpsw.c
+++ b/drivers/net/ethernet/ti/cpsw.c
@@ -150,11 +150,27 @@ static void cpsw_set_promiscious(struct net_device *ndev, bool enable)
 
 			/* Flood All Unicast Packets to Host port */
 			cpsw_ale_control_set(ale, 0, ALE_P0_UNI_FLOOD, 1);
+
+			/* Forward packets of VLANs unknown to the ALE */
+			cpsw_ale_control_set(ale, 0, ALE_PORT_UNKNOWN_VLAN_MEMBER,
+					     ALE_ALL_PORTS);
+			cpsw_ale_control_set(ale, 0, ALE_PORT_UNKNOWN_MCAST_FLOOD,
+					     ALE_ALL_PORTS);
+			cpsw_ale_control_set(ale, 0,
+					     ALE_PORT_UNKNOWN_REG_MCAST_FLOOD,
+					     ALE_ALL_PORTS);
 			dev_dbg(&ndev->dev, "promiscuity enabled\n");
 		} else {
 			/* Don't Flood All Unicast Packets to Host port */
 			cpsw_ale_control_set(ale, 0, ALE_P0_UNI_FLOOD, 0);
 
+			cpsw_ale_control_set(ale, 0, ALE_PORT_UNKNOWN_VLAN_MEMBER,
+					     0);
+			cpsw_ale_control_set(ale, 0, ALE_PORT_UNKNOWN_MCAST_FLOOD,
+					     0);
+			cpsw_ale_control_set(ale, 0,
+					     ALE_PORT_UNKNOWN_REG_MCAST_FLOOD, 0);
+
 			/* Enable Learn for all ports (host is port 0 and slaves are port 1 and up */
 			for (i = 0; i <= cpsw->data.slaves; i++) {
 				cpsw_ale_control_set(ale, i,
-- 
2.56.1

