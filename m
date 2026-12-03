Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796259053;
	b=hKeiLb2BBKkHWDA4oK+VuwkO6pM50IZqAfMayamncpsVfP9yXXWi3PLkVkoSNTcR7BbW
	 t2qulChVDOn1MMOLP5Q8by0KY2RE0XV5Rh9V8wUPxsX+VDXf8xIaCcq80eZdRjDRPXSTK
	 LnshPPvERUGkXUYE5KjT9h9/fYzADFe2w95H2K78dT2kXJGkvjMK9oZbEhVRf0urdDhZp
	 o+Ge/iGta+9IWOYe9wqB4vTxVZ4zAqym1fLd4X7h4XIlZyyFS3JecZ2wpK5dekN9yxAWb
	 criADr6HUO6AOJkGU9g6XzoqtNyyKiTOZv4Ww4AwEyCsh3VnSjofi9chlgZpxPcV+zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796259053;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c8BDdRJQWYU5+D731o5MI3JYN5tX3g5VQFHwVIhqCTk=;
	b=NpmxnHmOiqRILzEujQLuVFEugzagi55lZ6xdi82mC2MkdIMG2R54uoaDcruAM7DudyWZ
	 SDT6t8Q6RYaZY/QME0g56E4om32kYJi0enreiLSIlXa7VOyv1MkdU/WQ16YnucI8iqExj
	 uU0LtMUbr9XnIFKDoosG574PUIY5yZUAC1SHxIxnu+r2Rx4ulZwieGXE+RXJiCibsJPx/
	 RpecnFyrBbRP41w42BkVkcQcjOodvwveicvTj13lrMc/f66EgWMTc8XNRxjQu1Ar4JJSg
	 V5BtcltLpxuxZLVy93i+gP4qrMQeapiXlnUgYWCBREqS7Vw90aFRBWgzeSCeyFuKH8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h0pnextr;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF58C606A681
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 00:50:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF58C606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h0pnextr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796259053; x=1827795053;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=c8BDdRJQWYU5+D731o5MI3JYN5tX3g5VQFHwVIhqCTk=;
  b=h0pnextrGe/8InmDFKNaLidvLwJvFBMFTuGQ4YrwkI7JJB0iU9Jr9TJd
   vBCjAtKuelSD6joC+9fO2ifgl28Qps9Cl68T8IQvfW5CaZEnhQxtLv1Bq
   pa8o2zR1yIkYEPsMqw7Ap00TtswIEBLprxLviyGYjmJvrSXuK7EQMN2vw
   BtmhbvzOJB6tBMQNMuTXhVXrfExAX3dcEEIvPrMZbrSpTz4R7tcg/f2Uw
   JMpA+vVFlRsd0Zm2aAto5/2HxLSnUWD//wDr6C0UgBHzWzhdKy1Nl58ol
   oe69Sh52hJ9vKPs8RH+BQVdyfTLB+ildw4bw8UkL0DwdP9jQI1/iAMxko
   w==;
X-CSE-ConnectionGUID: ndwr8IOWRjWPKbg8S/FD8A==
X-CSE-MsgGUID: Qzs3R7JUSjmxjwoQD/5gtg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5206743"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5206743"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 16:50:52 -0800
X-CSE-ConnectionGUID: 9Gld4bYGTQiiE5FaLkhjsw==
X-CSE-MsgGUID: NbbQEzikSp2Bq6Z7HhfaCg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="14191994"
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
Subject: [PATCH net-next 3/4] igb: read SFP module EEPROM through igb_read_sfp_data_byte
Date: Wed,  2 Dec 2026 16:50:38 -0800
Message-ID: <20261203005042.348952-4-anthony.l.nguyen@intel.com>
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

igb_get_module_info() and igb_get_module_eeprom() use
igb_read_phy_reg_i2c(), which accesses the external PHY register space.
On designs with an external SGMII PHY this returns PHY register contents
instead of the SFP module EEPROM requested by ethtool -m.

Use igb_read_sfp_data_byte() for module EEPROM reads. The legacy
ethtool module EEPROM offset space maps directly to the I210 I2CCMD
module address space: offsets 0x000-0x0ff address the SFP base EEPROM
and offsets 0x100-0x1ff address the diagnostics EEPROM.

Signed-off-by: Pawel Dembicki <paweldembicki@gmail.com>
Tested-by: Rinitha S <sx.rinitha@intel.com> (A Contingent worker at Intel)
Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
---
 drivers/net/ethernet/intel/igb/igb_ethtool.c | 39 ++++++--------------
 1 file changed, 12 insertions(+), 27 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb_ethtool.c b/drivers/net/ethernet/intel/igb/igb_ethtool.c
index ccc7302dc7bd..12d449bb062e 100644
--- a/drivers/net/ethernet/intel/igb/igb_ethtool.c
+++ b/drivers/net/ethernet/intel/igb/igb_ethtool.c
@@ -3208,7 +3208,7 @@ static int igb_get_module_info(struct net_device *netdev,
 	struct igb_adapter *adapter = netdev_priv(netdev);
 	struct e1000_hw *hw = &adapter->hw;
 	u32 status = 0;
-	u16 sff8472_rev, addr_mode;
+	u8 sff8472_rev, addr_mode;
 	bool page_swap = false;
 
 	if ((hw->phy.media_type == e1000_media_type_copper) ||
@@ -3216,22 +3216,26 @@ static int igb_get_module_info(struct net_device *netdev,
 		return -EOPNOTSUPP;
 
 	/* Check whether we support SFF-8472 or not */
-	status = igb_read_phy_reg_i2c(hw, IGB_SFF_8472_COMP, &sff8472_rev);
+	status = igb_read_sfp_data_byte(hw,
+					E1000_I2CCMD_SFP_DATA_ADDR(IGB_SFF_8472_COMP),
+					&sff8472_rev);
 	if (status)
 		return -EIO;
 
 	/* addressing mode is not supported */
-	status = igb_read_phy_reg_i2c(hw, IGB_SFF_8472_SWAP, &addr_mode);
+	status = igb_read_sfp_data_byte(hw,
+					E1000_I2CCMD_SFP_DATA_ADDR(IGB_SFF_8472_SWAP),
+					&addr_mode);
 	if (status)
 		return -EIO;
 
 	/* addressing mode is not supported */
-	if ((addr_mode & 0xFF) & IGB_SFF_ADDRESSING_MODE) {
+	if (addr_mode & IGB_SFF_ADDRESSING_MODE) {
 		hw_dbg("Address change required to access page 0xA2, but not supported. Please report the module type to the driver maintainers.\n");
 		page_swap = true;
 	}
 
-	if ((sff8472_rev & 0xFF) == IGB_SFF_8472_UNSUP || page_swap) {
+	if (sff8472_rev == IGB_SFF_8472_UNSUP || page_swap) {
 		/* We have an SFP, but it does not support SFF-8472 */
 		modinfo->type = ETH_MODULE_SFF_8079;
 		modinfo->eeprom_len = ETH_MODULE_SFF_8079_LEN;
@@ -3250,36 +3254,17 @@ static int igb_get_module_eeprom(struct net_device *netdev,
 	struct igb_adapter *adapter = netdev_priv(netdev);
 	struct e1000_hw *hw = &adapter->hw;
 	u32 status = 0;
-	u16 *dataword;
-	u16 first_word, last_word;
 	int i = 0;
 
 	if (ee->len == 0)
 		return -EINVAL;
 
-	first_word = ee->offset >> 1;
-	last_word = (ee->offset + ee->len - 1) >> 1;
-
-	dataword = kmalloc_objs(u16, last_word - first_word + 1);
-	if (!dataword)
-		return -ENOMEM;
-
-	/* Read EEPROM block, SFF-8079/SFF-8472, word at a time */
-	for (i = 0; i < last_word - first_word + 1; i++) {
-		status = igb_read_phy_reg_i2c(hw, (first_word + i) * 2,
-					      &dataword[i]);
-		if (status) {
-			/* Error occurred while reading module */
-			kfree(dataword);
+	for (i = 0; i < ee->len; i++) {
+		status = igb_read_sfp_data_byte(hw, ee->offset + i, &data[i]);
+		if (status)
 			return -EIO;
-		}
-
-		be16_to_cpus(&dataword[i]);
 	}
 
-	memcpy(data, (u8 *)dataword + (ee->offset & 1), ee->len);
-	kfree(dataword);
-
 	return 0;
 }
 
-- 
2.47.1

