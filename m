Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796259053;
	b=w4c482bY+sGu2y1VWj1jENfjyctqNuNEcrZ0eWUU5dYFf8yzOtk+9m0axSe7/dAftCc3
	 ZfFmhS0VhHw+cezLmLQRZ9+p3XcmcnrLckKk7khAc7iarml6pwGtQJam9WFonG+UVhSaq
	 BVNX9UEg3la3F7/uOF9xe+JKyHptAeyRaLY0jIG2px6ouaX3heOMvDVPWgg/kcF0PKX8H
	 xU5pS7Peo8mIrW13e2rMLmT5qYXcnBv8tDECh/ZyYhMk/EHkDNd5dwvfNMqFPS2NW44WR
	 Es4868ZstwILax6C5OvwDOiCMlTWnan6M/Ts+rPrACMPS/kRi/HsyvI0Aifa8Ighl5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796259053;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yGMy8obdAjh85qVX5MVRn2fwf2tceULJJewQ15p8cb0=;
	b=iERsJG0FKBZjlg1X+jNvG0nbt/QzyAZulIFJMIhJJb/kch9l2JHllB+qKV1XYL+E7YAL
	 0TP2ybzdKMCr0zAIkcJz8kM8CiDZ74LH5ac8CLyItsZT0M71y3KoI+7midIjoVRfJnK9H
	 G8V2HxjouA6awCfcslwVJ7W+2n6jZwk88urcTDiXmW8x5FXzdt3lIQEI1v6DwKpgXdueC
	 lAo4zY9DcPWDf9aUrybFy1Hoj50TSSy5gCv0lcQoNTjoh+uK4/kik23AliblCoQdF9vBY
	 WoUqgAgXZP/Oxx4iH17n3sUaVy6wXfNP+8WYY605Gk3nPQI8oUVbwa1371RR48d85NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XDlXpezi;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91053606A338
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 00:50:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91053606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XDlXpezi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796259053; x=1827795053;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=yGMy8obdAjh85qVX5MVRn2fwf2tceULJJewQ15p8cb0=;
  b=XDlXpezikEQGOHEiCQUvD6+WTqkT8DXqmJK2PIPjo/foMQgIXg9b6mI0
   JlQ/oPmJrhrUrXaL9hSc0zRsjVqBz4ErQVAou2mNlg1fRwsGMWPAzUVZN
   GOQdngOK3hW0h8FPvNDSWHBOralaeonTrt0QPyKbJdsYYS0YYheuuHLOQ
   745c5eBCc+3WcpK8tZL6sTr54ivdudeIiZIq6WAdHkvzj9VZ2pgv43KFi
   fk7VSojAKppe5f0fL0C3DUyihd9z6ahNEYMmwqNyDh5AzqZDw1WBaDeeo
   ZGzBFf371ivIrXr553woJ3WfwGGYqwfh2wo0e9FWNKj7sJPxOuTBBT5zS
   Q==;
X-CSE-ConnectionGUID: dBoBR0WCTU6UM3fbg2xxvg==
X-CSE-MsgGUID: w6bF7+uTSMCXsUbQVyU3/Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5206736"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5206736"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 16:50:51 -0800
X-CSE-ConnectionGUID: nZjs3LYETVGA/vNDWdiD6w==
X-CSE-MsgGUID: TRpvPpJnSGiqlCkUqaRyFA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="14191990"
Received: from anguy11-upstream.jf.intel.com ([10.166.9.133])
  by fmviesa001.fm.intel.com with ESMTP; 02 Dec 2026 16:50:51 -0800
From: Tony Nguyen <anthony.l.nguyen@intel.com>
To: davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	andrew+netdev@lunn.ch,
	willemb@google.com,
	netdev@vger.kernel.org
Cc: Pawel Dembicki <paweldembicki@gmail.com>,
	anthony.l.nguyen@intel.com,
	dima.ruinskiy@intel.com,
	pavankumaryalagada@gmail.com,
	Rinitha S <sx.rinitha@intel.com>
Subject: [PATCH net-next 2/4] igb: detect M88E1112 100BASE-FX SGMII mode
Date: Wed,  2 Dec 2026 16:50:37 -0800
Message-ID: <20261203005042.348952-3-anthony.l.nguyen@intel.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <20261203005042.348952-1-anthony.l.nguyen@intel.com>
References: <20261203005042.348952-1-anthony.l.nguyen@intel.com>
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

From: Pawel Dembicki <paweldembicki@gmail.com>

The M88E1112 can be strapped or EEPROM-configured to bridge SGMII
to 100BASE-FX. In this mode the driver still needs the SGMII PHY
register access path to identify the external PHY, but the MAC link
setup must follow the SERDES media path rather than copper setup.

Decode the M88E1112 MAC Control 1 mode field and switch the I210
media type and physical interface setup callback when the PHY reports
100BASE-FX mode.

The driver only observes the Marvell mode. It does not program the
88E1112 registers or its EEPROM. The board must configure it
through firmware or straps before probe.

Signed-off-by: Pawel Dembicki <paweldembicki@gmail.com>
Tested-by: Rinitha S <sx.rinitha@intel.com> (A Contingent worker at Intel)
Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
---
 drivers/net/ethernet/intel/igb/e1000_82575.c   | 12 +++++++++++-
 drivers/net/ethernet/intel/igb/e1000_defines.h |  1 +
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/igb/e1000_82575.c b/drivers/net/ethernet/intel/igb/e1000_82575.c
index 44a85ad749a4..72c42d9d6f47 100644
--- a/drivers/net/ethernet/intel/igb/e1000_82575.c
+++ b/drivers/net/ethernet/intel/igb/e1000_82575.c
@@ -264,9 +264,19 @@ static s32 igb_init_phy_params_82575(struct e1000_hw *hw)
 			data = FIELD_GET(E1000_M88E1112_MAC_CTRL_1_MODE_MASK,
 					 data);
 			if (data == E1000_M88E1112_AUTO_COPPER_SGMII ||
-			    data == E1000_M88E1112_AUTO_COPPER_BASEX)
+			    data == E1000_M88E1112_AUTO_COPPER_BASEX) {
 				hw->mac.ops.check_for_link =
 						igb_check_for_link_media_swap;
+			} else if (data == E1000_M88E1112_100BASE_FX) {
+				/* The driver only detects this strap/EEPROM
+				 * mode. 88E1112 register and EEPROM setup must
+				 * be done outside igb before probe/reset.
+				 */
+				hw->phy.media_type =
+					e1000_media_type_internal_serdes;
+				hw->mac.ops.setup_physical_interface =
+					igb_setup_serdes_link_82575;
+			}
 		}
 		if (phy->id == M88E1512_E_PHY_ID) {
 			ret_val = igb_initialize_M88E1512_phy(hw);
diff --git a/drivers/net/ethernet/intel/igb/e1000_defines.h b/drivers/net/ethernet/intel/igb/e1000_defines.h
index 7e6f9aa2d57b..25104328eae6 100644
--- a/drivers/net/ethernet/intel/igb/e1000_defines.h
+++ b/drivers/net/ethernet/intel/igb/e1000_defines.h
@@ -615,6 +615,7 @@
 
 #define E1000_MEDIA_PORT_COPPER			1
 #define E1000_MEDIA_PORT_OTHER			2
+#define E1000_M88E1112_100BASE_FX		0x0
 #define E1000_M88E1112_AUTO_COPPER_SGMII	0x2
 #define E1000_M88E1112_AUTO_COPPER_BASEX	0x3
 #define E1000_M88E1112_STATUS_LINK		0x0004 /* Interface Link Bit */
-- 
2.47.1

