Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798623918;
	b=aUvyilAqTb2eWOGCPuEt5HByDMtmTVSmU73vCbzPJJ5IWyTd1YT86ibb4srT6tqipBmA
	 1iQznKM/M3H6I0+ZzxPfXY4I7/C0lfTpBa3qpJsxcAH23u1OTg1nodMo7hrTdyt69NLA1
	 woG1hx8kVIDjd6XTXJqE34mujk9uf71mCoLTfEra2UfYEH/Wi18e02eLfekREdkMnpUQY
	 FDAVODvOn7/dunPPAbXNDzXZrqYm4/e0I50cXx6U50ufrWcNpWxeD3x6dY+0X0gB3oiCt
	 I4vstL0C3SiWd1qId5l6YSHRuic5NAX+bhlNdTimuu2w/wZCwOtiq87fWAYhsnil83g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798623918;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=gQeL5QXYGSklz5IWKhj3Crh3xfEU4LkU6ETAKaPcWHU=;
	b=tbLq1C+qQiMaM0kXk9Zz3pZ/Jz3v2qBFdG4XktYLA/KWXalBsvCy8eJh+DLSQayjcjDv
	 DnWV2jgEsvAizJxQottu9PdA6kdKNEgS+r0OCb/QKtqF/04SbdveatcOY+pkSyIgY6f5f
	 c+Dt8NvCK0iBeXTCOIKWY074dqLnak3HCDBXZyiZTD+mxBavH0mQyTsAN2+dqpPScEDub
	 6dbKz0NxFct0fUl8Q/JlL9+CnPcX2FOWGuIYx0aD8KFPIXUh41iaB6DTLQ7Adxlcktj35
	 Grkk3qEv6UnM1qFJxYIZeQpOVgCYgFYAPvOLrKVRIjigpKqAJj9AvLh7WBzf7/wUDLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="cOY/aUO9";
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D687606A685
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 09:45:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D687606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cOY/aUO9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798623918; x=1830159918;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=gQeL5QXYGSklz5IWKhj3Crh3xfEU4LkU6ETAKaPcWHU=;
  b=cOY/aUO9yBiAV4SULtoK8ToIAzLa/wYMuOSuhTeSeKP3/BApHv3JjyPT
   BZRd5g7sDZ1LL0zgl2QLLcZSTcH0PtGxnKGlL0J+fvb6jeLK6HChsX5ra
   5z7fy9JuAT3KojUvg6qYs5u0BcvPY4UePJdRE7UEkwk+iqszaT2Y/K84F
   csIEjiiHI1nTNeMV/bK3Gh79U/HGGA+b8p0a9sDshbvFD0poUibna3hYM
   G7GC2P02uytugzQumrSaz9Jd0YMYpHHIC6aGhwX9RbEKvAdzMyUD+LyqO
   k1oDFs+airXpktk9UjDTDIG5FJm4Nlz2e13CMnMwKs+BE5buJ4WPf3n31
   g==;
X-CSE-ConnectionGUID: NBJWk9H/TjeOGcHOBgr7JQ==
X-CSE-MsgGUID: RXf+uEZXSwyJPJdMQOjA2A==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7465482"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7465482"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 01:45:17 -0800
X-CSE-ConnectionGUID: H2cv0M5bQEWdiIqqM7Ds3w==
X-CSE-MsgGUID: sBT0aZZuR/SIJSXZeZAKUQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="21358293"
Received: from unknown (HELO intel.com) ([10.49.105.59])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 01:45:15 -0800
From: sandeep.penigalapati@intel.com
To: intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org,
	anthony.l.nguyen@intel.com,
	Sandeep Penigalapati <sandeep.penigalapati@intel.com>
Subject: [PATCH iwl-next] ice: add PPPoE to the default RSS hash configuration
Date: Wed, 30 Dec 2026 09:45:01 +0000
Message-Id: <20261230094501.17919-1-sandeep.penigalapati@intel.com>
X-Mailer: git-send-email 2.34.1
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

From: Sandeep Penigalapati <sandeep.penigalapati@intel.com>

The ice PF driver programs a fixed set of RSS hash profiles at probe
time through default_rss_cfgs[], but PPPoE is not one of them. As a
result PPPoE-encapsulated traffic (EtherType 0x8864) is hashed to a
single Rx queue and does not spread across the queue set, which limits
multi-core scaling for PPPoE/BRAS style access workloads.

All of the required building blocks are already present in the driver
(the PPPoE segment header, the PPPoE session-id field extraction,
ICE_PROT_PPPOE and the PPPoE ptype bitmaps); only the default
configuration entries were missing.

Add seven PPPoE hash configurations: PPPoE session id, PPPoE/IPv4,
PPPoE/IPv4/UDP, PPPoE/IPv4/TCP, PPPoE/IPv6, PPPoE/IPv6/UDP and
PPPoE/IPv6/TCP.

Signed-off-by: Sandeep Penigalapati <sandeep.penigalapati@intel.com>
---
 drivers/net/ethernet/intel/ice/ice_lib.c | 27 ++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_lib.c b/drivers/net/ethernet/intel/ice/ice_lib.c
index 2bdaca9f5..def226bb5 100644
--- a/drivers/net/ethernet/intel/ice/ice_lib.c
+++ b/drivers/net/ethernet/intel/ice/ice_lib.c
@@ -1774,6 +1774,33 @@ static const struct ice_rss_hash_cfg default_rss_cfgs[] = {
 	/* configure RSS for IPSEC ESP SPI with input set MAC_IPV4_SPI */
 	{ICE_FLOW_SEG_HDR_ESP,
 		ICE_FLOW_HASH_ESP_SPI, ICE_RSS_OUTER_HEADERS, false},
+	/* configure RSS for PPPoE with input set PPPoE Session ID */
+	{ICE_FLOW_SEG_HDR_PPPOE,
+		ICE_FLOW_HASH_PPPOE_SESS_ID, ICE_RSS_OUTER_HEADERS, false},
+	/* configure RSS for PPPoE IPv4 with input set IPv4 src/dst */
+	{ICE_FLOW_SEG_HDR_PPPOE | ICE_FLOW_SEG_HDR_IPV4 |
+		ICE_FLOW_SEG_HDR_IPV_OTHER,
+		ICE_FLOW_HASH_IPV4, ICE_RSS_OUTER_HEADERS, false},
+	/* configure RSS for PPPoE IPv4/UDP with input set IPv4, UDP src/dst */
+	{ICE_FLOW_SEG_HDR_PPPOE | ICE_FLOW_SEG_HDR_UDP |
+		ICE_FLOW_SEG_HDR_IPV4 | ICE_FLOW_SEG_HDR_IPV_OTHER,
+		ICE_HASH_UDP_IPV4, ICE_RSS_OUTER_HEADERS, false},
+	/* configure RSS for PPPoE IPv4/TCP with input set IPv4, TCP src/dst */
+	{ICE_FLOW_SEG_HDR_PPPOE | ICE_FLOW_SEG_HDR_TCP |
+		ICE_FLOW_SEG_HDR_IPV4 | ICE_FLOW_SEG_HDR_IPV_OTHER,
+		ICE_HASH_TCP_IPV4, ICE_RSS_OUTER_HEADERS, false},
+	/* configure RSS for PPPoE IPv6 with input set IPv6 src/dst */
+	{ICE_FLOW_SEG_HDR_PPPOE | ICE_FLOW_SEG_HDR_IPV6 |
+		ICE_FLOW_SEG_HDR_IPV_OTHER,
+		ICE_FLOW_HASH_IPV6, ICE_RSS_OUTER_HEADERS, false},
+	/* configure RSS for PPPoE IPv6/UDP with input set IPv6, UDP src/dst */
+	{ICE_FLOW_SEG_HDR_PPPOE | ICE_FLOW_SEG_HDR_UDP |
+		ICE_FLOW_SEG_HDR_IPV6 | ICE_FLOW_SEG_HDR_IPV_OTHER,
+		ICE_HASH_UDP_IPV6, ICE_RSS_OUTER_HEADERS, false},
+	/* configure RSS for PPPoE IPv6/TCP with input set IPv6, TCP src/dst */
+	{ICE_FLOW_SEG_HDR_PPPOE | ICE_FLOW_SEG_HDR_TCP |
+		ICE_FLOW_SEG_HDR_IPV6 | ICE_FLOW_SEG_HDR_IPV_OTHER,
+		ICE_HASH_TCP_IPV6, ICE_RSS_OUTER_HEADERS, false},
 	/* configure RSS for gtpc6 with input set IPv6 src/dst */
 	{ICE_FLOW_SEG_HDR_GTPC | ICE_FLOW_SEG_HDR_IPV6,
 		ICE_FLOW_HASH_IPV6, ICE_RSS_OUTER_HEADERS, false},
-- 
2.34.1

