Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942227;
	b=LGnKLCvEJxU+hscFmkSmSlyWk5IA1qwY8V46Gk5rqV2hYl+9TAJtcWe+93vaHhRs4nfl
	 lKiSkCTeyeVtSujSSD6VSr9sROTQFVRmjQsQpp9jgYEeKh5f1TXfFhFNB5icILbknO7un
	 spwTSPFxb7H8S7rz77WKAzzeFJT+sNGaebGqBoF45Z5kbz/vTn0+390tIxnc9posjL4Sz
	 lw7avbQXI8+PjetDfPsve50w4+/We6dLBs/71lAGgF+89RZME0Ag7yIcW7doKZJ17sc42
	 FHOjQloz+9o2wYTVhwPkM1m2n5nSOV56VqW4+wloLnWmaSRaH3y/wy6mn57ewEcZgyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942227;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LXZI9gkxgahscqIk8d6oHAO2zMSh/uLM3gJvj1R6OrI=;
	b=jwYJqHZDHMNTFw8LkQ4LA9fpIdltmthH04eaf/SVFbNIJA9jWFn1yKuM9BMUqgxAtI1a
	 IwMjHXX+6eUY2mzmt4FrNzdw+F5j9q/qMU83X8ZWlL3E5zsM34x5EbFZ9/fnZYQw7QKEw
	 p2HltbEoo9pAM0qOZoXAtac3Vg1IopbWPO+mM5vSE26MW4x4gt3OwRH4EqoxLTu1iDNM2
	 dq/t4LOi/oqiF8BvIhLCA8DXIP2Zd7PM/yHxV1Pd+E3Cmqs7vp7+4HmZf4B2Is7zmymW0
	 /nsVhoYSpv4FHVtMOboKD1gUFvQFk8Mwp1QjMSJmi7nsQP6E+z2LMVyS/ZPs7ve+IDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cyhmhQMx;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B87B5606A32F
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 22:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B87B5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cyhmhQMx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796942227; x=1828478227;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=LXZI9gkxgahscqIk8d6oHAO2zMSh/uLM3gJvj1R6OrI=;
  b=cyhmhQMxDtPjShQYygQZybqeoh5hqdJ6A9mcy4N57FEQb6YDO0nFEiP1
   2ciasfh+QexjgyaZbIL/Dd0AdJPyhXiiDyVDzheS9t8bWPiFv4JszMdbJ
   8hKOdHp9OabcOVP2IQU3I42XR3dPUM4U8YTNVonZRjrnDGjQYIL3mQarp
   AfvtuaMm+4Y3FkIB5XqS1jKtyEgxaRQ898LP/IkQYedIY0fJTuOC2Gnmg
   Bpq/gqugIxPwsEIWIQ8e0zpswUIGqqIIlVQZ862PToAJpOuLrXqa+Ihil
   bq2XmgtUORAWXFVOaWkvJoZ1EsAQeqKK+ZjkVZoyb8g7KpRIOaxA9vvCP
   w==;
X-CSE-ConnectionGUID: H8NnqgbhT7ODZQLNiTwrWg==
X-CSE-MsgGUID: aHB/J82GQ7amT0OsTZkN8w==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5945661"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5945661"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 14:37:06 -0800
X-CSE-ConnectionGUID: ESRho4YZSh2c7JYj1ylCTQ==
X-CSE-MsgGUID: xYvVJ5l2Tq26dKTkHtLGxA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15817237"
Received: from anguy11-upstream.jf.intel.com ([10.166.9.133])
  by fmviesa007.fm.intel.com with ESMTP; 10 Dec 2026 14:37:05 -0800
From: Tony Nguyen <anthony.l.nguyen@intel.com>
To: davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	andrew+netdev@lunn.ch,
	willemb@google.com,
	netdev@vger.kernel.org
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	przemyslaw.kitszel@intel.com,
	jacob.e.keller@intel.com,
	emil.s.tantilov@intel.com,
	dima.ruinskiy@intel.com,
	aleksander.lobakin@intel.com,
	maciej.fijalkowski@intel.com,
	poros@redhat.com,
	adrian.pielech@intel.com
Subject: [PATCH net 4/6] MAINTAINERS: add entries for supported drivers
Date: Thu, 10 Dec 2026 14:36:49 -0800
Message-ID: <20261210223652.891049-5-anthony.l.nguyen@intel.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <20261210223652.891049-1-anthony.l.nguyen@intel.com>
References: <20261210223652.891049-1-anthony.l.nguyen@intel.com>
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

i40e, ice, and idpf are participating in the netdev CI. Split these
entries off and mark them as supported to reflect that.

Additionally, add Emil as a Reviewer: for idpf.

Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
---
 MAINTAINERS | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 47a13170991d..bd939b563ba2 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -13418,6 +13418,31 @@ F:	drivers/net/ethernet/intel/
 F:	drivers/net/ethernet/intel/*/
 F:	include/linux/net/intel/
 
+INTEL ETHERNET I40E DRIVER
+M:	Tony Nguyen <anthony.l.nguyen@intel.com>
+M:	Przemek Kitszel <przemyslaw.kitszel@intel.com>
+M:	Jacob Keller <jacob.e.keller@intel.com>
+L:	intel-wired-lan@lists.osuosl.org (moderated for non-subscribers)
+S:	Supported
+F:	drivers/net/ethernet/intel/i40e/
+
+INTEL ETHERNET ICE DRIVER
+M:	Tony Nguyen <anthony.l.nguyen@intel.com>
+M:	Przemek Kitszel <przemyslaw.kitszel@intel.com>
+M:	Jacob Keller <jacob.e.keller@intel.com>
+L:	intel-wired-lan@lists.osuosl.org (moderated for non-subscribers)
+S:	Supported
+F:	drivers/net/ethernet/intel/ice/
+
+INTEL ETHERNET IDPF DRIVER
+M:	Tony Nguyen <anthony.l.nguyen@intel.com>
+M:	Przemek Kitszel <przemyslaw.kitszel@intel.com>
+M:	Jacob Keller <jacob.e.keller@intel.com>
+R:	Emil Tantilov <emil.s.tantilov@intel.com>
+L:	intel-wired-lan@lists.osuosl.org (moderated for non-subscribers)
+S:	Supported
+F:	drivers/net/ethernet/intel/idpf/
+
 INTEL ETHERNET PROTOCOL DRIVER FOR RDMA
 M:	Tatyana Nikolova <tatyana.e.nikolova@intel.com>
 M:	Jacob Moroni <jmoroni@google.com>
-- 
2.47.1

