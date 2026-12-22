Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966603;
	b=EcaiMbLkQogtlriTMJ69qp1rETTmdCtzDnsONZoTDG/0w9Pfx4NH/VvF5ad2sIbrjTQR
	 GW24mIrPm4CxEabHXqT9p8/UpWnqbanG8it40Ju5DDd0EXvRyvpakLEBkyKdxiDIJQhRp
	 BrB807EVFKjp0aaWmqd0kglJLnp16eMgGLBdHoenDd1hfbI0ozYzTBgmTXLSAfvDWBDcE
	 3TxdbpgcDOtUNaYBqGwebnLX/4e+FB/6v5jDBdOIo+EIrcF12IB8rtdinEBuF+wdlLFRP
	 BogIm2K4zD2Tqrc7T9umgLs+fkJFAYB2yaHkLO4SCykTpqgxLSlSJvtNt4w3nNApEyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966603;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a9n/bX9JhYvWYvDiGciPpzSlQIUG99oPWf7dJ1Vatxk=;
	b=yAaH87Xmy2XWGLbzJwWqTuqALIU+I0p9RY66g/A5Ww8neP/7NXfGS3CfI5FYg2GJ+jUn
	 WvwVxkDB5oOd9vqvZxzJOYHrKXEKYbugS/f2MD2ucstq67U3t6uWaacvOqE3O72z0Ugak
	 fNNs/+K8f8PQEq7C35s5VuSAaSB0kiTkvzODAf3LNxHypxiVa8J2N2VrBx5oLd8Wb+51L
	 WVevoXrhCmCyNPiQBKZ/enGvXcRMiGM575XPH7TAiF7iP5Lpd7RGtQFciPqbN9dCKbfUP
	 cHQ3pZGkSfwmS+6FkDA5mlLRw9puUOOOe/chzwfIKx57xXBCgGgWAmWrJ+iSoYqrwpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NzR3cF+H;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DE61606A68C
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 19:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DE61606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NzR3cF+H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797966604; x=1829502604;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=a9n/bX9JhYvWYvDiGciPpzSlQIUG99oPWf7dJ1Vatxk=;
  b=NzR3cF+HPygWkokRjMqZjdsOj7EDulnwEAZOHakuoluhWA6aOJAFcRHb
   wAbphEHCvjIDggF7Jyl2fvDkAgikPnNP34JVsr1+8ATqVn+J43A6ERksT
   cydRlIuFMoW5I/1U1q86t5LD3bfL1YHRPHDBebCMRi5pmJpfGi0VUQ/RF
   WBoP44OMORml2w+p/yCAXE0Av4Zjuhgn1WKA8lwuu1M3XGbDciuvI9tGX
   3iThxO7MJWA2oSjEUnSFz7Rs+my+y+mxGJA6kBSWIteoLEN5TLqaLu1E/
   arrYMrU8iuuPXZ47A5OPsY0g4Y9Iyhl4+f4NXPMYthQxmFbq8RyL1oQ69
   Q==;
X-CSE-ConnectionGUID: mPfKVY/IRAej+ycUs5mWmw==
X-CSE-MsgGUID: 2IipwaXHQ8GgT+fvJ4JSEA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7098761"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7098761"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 11:10:03 -0800
X-CSE-ConnectionGUID: Xuko+uj1Qv2cNaQECGL7LA==
X-CSE-MsgGUID: Av0VNgggSLSh7Zj1aWGx2Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19000285"
Received: from anguy11-upstream.jf.intel.com ([10.166.9.133])
  by orviesa003.jf.intel.com with ESMTP; 22 Dec 2026 11:10:01 -0800
From: Tony Nguyen <anthony.l.nguyen@intel.com>
To: davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	andrew+netdev@lunn.ch,
	willemb@google.com,
	netdev@vger.kernel.org
Cc: Dima Ruinskiy <dima.ruinskiy@intel.com>,
	anthony.l.nguyen@intel.com,
	tactii@gmail.com,
	andrebrait@gmail.com,
	ivan.fedyunin@gmail.com,
	Michael Edri <michael.edri@intel.com>
Subject: [PATCH net 6/6] e1000e: remove K1 workaround from Nova Lake
Date: Tue, 22 Dec 2026 11:09:53 -0800
Message-ID: <20261222190954.3459950-7-anthony.l.nguyen@intel.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <20261222190954.3459950-1-anthony.l.nguyen@intel.com>
References: <20261222190954.3459950-1-anthony.l.nguyen@intel.com>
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

From: Dima Ruinskiy <dima.ruinskiy@intel.com>

Commit efaaf344bc29 ("e1000e: change k1 configuration on MTP and later
platforms") implemented a workaround for packet loss issues when the K1
low-power link state is enabled on the integrated LAN on several platform
generations, between Meteor Lake and Panther Lake. On Nova Lake platforms,
it is not needed, and may cause noticeable performance degradations.

Now that board_pch_nvp and e1000_pch_nvp are distinct types, add another
MAC type check in e1000_reconfigure_k1_params() so that it never applies
to MAC types before Meteor Lake or after Panther Lake.

Tested on an I219-V29 (8086:57ba), K1 enabled, 1 Gb/s link. For each test,
first line is the result without the patch, second line is with the patch.

  iperf3 TCP receive, 20 s runs:
      16-50 Mbps, 72-208 rx_crc_errors per run
      949 Mbps, 0 rx_crc_errors (5 of 5 runs)
  UDP 120 Mbps for 120 s, 2 runs:
      0.55-0.67 % lost, 1855-2651 rx_crc_errors
      0 % lost, 0 rx_crc_errors
  HTTPS download of a 4.3 GB and a 3.5 GB file:
      5.6 and 10.3 MB/s
      74 and 59 MB/s

Fixes: efaaf344bc29 ("e1000e: change k1 configuration on MTP and later platforms")
Co-developed-by: Michael Edri <michael.edri@intel.com>
Signed-off-by: Michael Edri <michael.edri@intel.com>
Signed-off-by: Dima Ruinskiy <dima.ruinskiy@intel.com>
Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
---
 drivers/net/ethernet/intel/e1000e/ich8lan.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/e1000e/ich8lan.c b/drivers/net/ethernet/intel/e1000e/ich8lan.c
index 01201a3f49f8..afbd7a1818df 100644
--- a/drivers/net/ethernet/intel/e1000e/ich8lan.c
+++ b/drivers/net/ethernet/intel/e1000e/ich8lan.c
@@ -301,7 +301,7 @@ static s32 e1000_reconfigure_k1_params(struct e1000_hw *hw)
 	u32 fextnvm12;
 	s32 ret_val;
 
-	if (hw->mac.type < e1000_pch_mtp) {
+	if (hw->mac.type < e1000_pch_mtp || hw->mac.type > e1000_pch_ptp) {
 		if (hw->adapter->flags2 & FLAG2_DISABLE_K1)
 			return e1000_configure_k1_ich8lan(hw, false);
 		return 0;
-- 
2.47.1

