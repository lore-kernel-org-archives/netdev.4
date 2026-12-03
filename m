Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796257380;
	b=iqP9LACJRDTcNQ9+9ea8XX2jIlXWgftbKKreFylohalLRpHASg0FasmnvLSoED4XIjea
	 OGOOEgM27fps9JR9Ol12ZKQQ/VH7qUfrYdo31gmps+1mMg6pCTd8AuKsCtgW8VGjp0TPr
	 2yXv3I/czvCR1SENCHh+y+u0v8LW5o5X3uQqpM9is5p960Qph8uRr7rZWT6VjzeXGnBvU
	 VP2QBim9lNL18ittw197UWPq8LcUrbrqrzH7QhGyXNvkb8r+IABsgaTUupkGiZb3E1ABH
	 iSiUvK5yRZ2UjLL4yb1l4awHItoj1LiWsJuczbNrF8xhUhGaPOECh0JPZ3g5S//cTog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796257380;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MWP2w3qHP4l6Ba9W4raEg2nNszxOkA9Fo87I1HHknrw=;
	b=cDETicbVCD9C7beYLm1YcKdWiQ9M3SLDKTfbgy2t17ZJgBgyAPsbvSND8uu7SVxPQHjy
	 g3WGW5ssgipMRTF9Mia2cRDSi9wujCJZ0ajsb4/vaA9MWnxYp/Tfwty2HiRVQibjZMCsk
	 1HO/Gp1G186Lo5HlsnKtwU1+X//Whl/ZM9CMzCDj6meAkZTNHZymPqaUulp1YUzPUXaPA
	 HnXQ+L7xoxyj4f6UZxwdFHeEtA+rGa5yrZWcTMDbw9+Fha3NDRQ8QKNbTNkLq0dovC+g0
	 vYwMObyLVNTJMQ7X97T3pMMT7mfgn6Ghp2ufdL36Y4qKVcVyt60INPOIuf75mvbP4yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CCcrAWS0;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA31606A335
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 00:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CA31606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CCcrAWS0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796257380; x=1827793380;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=MWP2w3qHP4l6Ba9W4raEg2nNszxOkA9Fo87I1HHknrw=;
  b=CCcrAWS0MyRdiT+vjk89uVHOwA0X/U2vG2iqkS2ZPWs0V3AtZtiYqChB
   wWztuRuBSHldGMZH2RGieIrHece7BrNC190VUX4p5NdpVt9EqAi+rak3q
   qaarXFot/HQLpwH5028eBNqviTFelk7vRGttin1q1vLb3Kr8E4rXssGSD
   haleLBROXOKfCtGgRmrHCSEjzL8isiGQ2mWSFK1SAohAJzL8lRjNXVgRo
   djwJNKldUIF40251waPh+sFVvUy7Gu2O6FOnVzN4I6RTMbfoAdFFZ9Haf
   P+dswU2hohCM6HNMPYCg22UewlsagIpDDhc15hjbxoSc7W3Ntnw6xjx7A
   g==;
X-CSE-ConnectionGUID: 1NtTWf27SPKDwMQmLxTA2A==
X-CSE-MsgGUID: hTiIJvprQw6A57Pf14kK7g==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5110482"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5110482"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 16:22:58 -0800
X-CSE-ConnectionGUID: 1TvwVxSRTgiBPFPh063k9g==
X-CSE-MsgGUID: 21SXhZavQgKWICiimlSTrg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13481388"
Received: from anguy11-upstream.jf.intel.com ([10.166.9.133])
  by orviesa005.jf.intel.com with ESMTP; 02 Dec 2026 16:22:58 -0800
From: Tony Nguyen <anthony.l.nguyen@intel.com>
To: davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	andrew+netdev@lunn.ch,
	willemb@google.com,
	netdev@vger.kernel.org
Cc: Dave Ertman <david.m.ertman@intel.com>,
	anthony.l.nguyen@intel.com,
	arkadiusz.kubalewski@intel.com,
	poros@redhat.com,
	marcin.szycik@intel.com,
	przemyslaw.kitszel@intel.com,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Simon Horman <horms@kernel.org>,
	Alexander Nowlin <alexander.nowlin@intel.com>
Subject: [PATCH net-next 3/4] ice: translate FW to SW for max num TCs encoding
Date: Wed,  2 Dec 2026 16:22:45 -0800
Message-ID: <20261203002248.348492-4-anthony.l.nguyen@intel.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <20261203002248.348492-1-anthony.l.nguyen@intel.com>
References: <20261203002248.348492-1-anthony.l.nguyen@intel.com>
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

From: Dave Ertman <david.m.ertman@intel.com>

The FW uses a 3-bit field in a TLV to represent the maximum number of
Traffic Classes supported per interface. Since the maximum value is 8,
and at least one TC must be supported, the encoding uses bit values of
000 to represent 8 TCs.

The driver currently does not translate this value and reports 0 max TCs
instead of 8. Add a translation when interfacing with the FW to use 0x0
as the value for 8 max TCs. This value is used for reporting only;
configuration uses the hardware capabilities so no configuration issues
are seen due to this.

Signed-off-by: Dave Ertman <david.m.ertman@intel.com>
Signed-off-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Reviewed-by: Simon Horman <horms@kernel.org>
Tested-by: Alexander Nowlin <alexander.nowlin@intel.com>
Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
---
 drivers/net/ethernet/intel/ice/ice_dcb.c | 2 ++
 drivers/net/ethernet/intel/ice/ice_dcb.h | 3 +++
 2 files changed, 5 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_dcb.c b/drivers/net/ethernet/intel/ice/ice_dcb.c
index abea84f14658..a6e988ab9f61 100644
--- a/drivers/net/ethernet/intel/ice/ice_dcb.c
+++ b/drivers/net/ethernet/intel/ice/ice_dcb.c
@@ -221,6 +221,8 @@ ice_parse_ieee_etscfg_tlv(struct ice_lldp_org_tlv *tlv,
 	etscfg->willing = FIELD_GET(ICE_IEEE_ETS_WILLING_M, buf[0]);
 	etscfg->cbs = FIELD_GET(ICE_IEEE_ETS_CBS_M, buf[0]);
 	etscfg->maxtcs = FIELD_GET(ICE_IEEE_ETS_MAXTC_M, buf[0]);
+	if (etscfg->maxtcs == ICE_DCB_MAXTC_ENCODE)
+		etscfg->maxtcs = ICE_DCB_MAXTC;
 
 	/* Begin parsing at Priority Assignment Table (offset 1 in buf) */
 	ice_parse_ieee_ets_common_tlv(&buf[1], etscfg);
diff --git a/drivers/net/ethernet/intel/ice/ice_dcb.h b/drivers/net/ethernet/intel/ice/ice_dcb.h
index be34650a77d5..c8b642ace797 100644
--- a/drivers/net/ethernet/intel/ice/ice_dcb.h
+++ b/drivers/net/ethernet/intel/ice/ice_dcb.h
@@ -101,6 +101,9 @@
 #define ICE_DSCP_TC_BW_TLV_LEN		25
 #define ICE_DSCP_PFC_TLV_LEN		6
 
+#define ICE_DCB_MAXTC			8
+#define ICE_DCB_MAXTC_ENCODE		0x0
+
 /* IEEE 802.1AB LLDP Organization specific TLV */
 struct ice_lldp_org_tlv {
 	__be16 typelen;
-- 
2.47.1

