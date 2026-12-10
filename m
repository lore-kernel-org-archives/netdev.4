Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942227;
	b=sJOqvIVg7wd7mWrn0NSgA8Eh8n4wnGQOAhWFj1WFhrYhI+bhsfpVzsW0p1wXbqCfkOGu
	 hDYv5sAj/bLdLMCjy7XjfV8ALGoobkmP157M/wZoI9+M+RIIoQcsw/UjCSeG07l7HfG6f
	 a1s+PoZ0KcD2eU/TmNC4kRWNPE/txxV1RogvB82TdhMOYCBi76xlTw8llHhJUNQWQXX/r
	 +2Me3aWnk8eBpTj/Cq4kd5F4F6y6/CyKGr+GTvbjbba3Jik5Lc5f6BuOPwZbyZsFZqPuO
	 I9oKPu2xRnZiKOv9EU5CDcbQxZKjYKzQKbISVMhTTgtt9hOolH1aE4LTL7gi1Qy6yKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942227;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xr0GkGo+uVPF7ftcTciKfhCtjK7jxp3OEWUMZa49vJI=;
	b=5QYHUuaVIf0qj20J4IIWcePllXAmU05CoTpA2kJJ/iJ3rDznleLJlP14Yb9HWf6wU/XS
	 MfVgP+Plx9uet69DT8KTlFiqzwK9Ifmsw7eSphR8cuxs/mxRcPIk8z64TWyCEw0F66XK6
	 dzaW9M9OYAQXlftXunm8RChnwDbHyeHcGfQiATMuq38jeIgHJR3+Z9dIVGOO39If4zS4O
	 nHY3W2vc5Y93fZsN3/RfVZt2aGAq17aLBtij1bT0y0A4Ci7H8pF2OnmKb6UW7DZcZ5PRv
	 gqoIWLJOOcL/w6tMNAkNMPv4b+GE94DvAXFtg1ChNiv1sLNKv/E3jM4I17y7AFXsWtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LVQjb8KQ;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56227606A33E
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 22:37:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56227606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LVQjb8KQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796942227; x=1828478227;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=xr0GkGo+uVPF7ftcTciKfhCtjK7jxp3OEWUMZa49vJI=;
  b=LVQjb8KQATXS0k8rCPoVXV0JMDu4uevnlR3QsJIsbXvMoc/Pm6X4MyxF
   xwygm4SJp7r4RA6s93UnNCvt8sHPyR378WlOgJNWvwyyHfRtQHzeq+N/W
   3pTxfylG/20znUUtpMKGN7ysMx0bGwfCOyThPsrZ8PIsIu8PgkTyek4NV
   YK/r60wAtfy/JXNFq8W9CJhdv/w3/U1lzsxbuVoVzbEB5K6AkE7gQLY//
   Lf42d5n5v1Yp/bifJt+mhgXQA8KFgVuw3DgxYL0GXRxO9naT0wrKPrVSX
   AItbC3GXkqU8gMMTkIGSwu0C87NgwBzayfBh6PpYWxHwd0h7yriKLvGyh
   Q==;
X-CSE-ConnectionGUID: bOOuS3drT8CpXskl5AkxEQ==
X-CSE-MsgGUID: h3+0o7qaQ3+TqeQA1PfkHQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5945675"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5945675"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 14:37:06 -0800
X-CSE-ConnectionGUID: sHGlauBgScij+hLZC7DnBA==
X-CSE-MsgGUID: k/gf8NYCRJ2nl8ocVIL6uA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15817243"
Received: from anguy11-upstream.jf.intel.com ([10.166.9.133])
  by fmviesa007.fm.intel.com with ESMTP; 10 Dec 2026 14:37:06 -0800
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
	poros@redhat.com
Subject: [PATCH net 6/6] MAINTAINERS: add legacy drivers entry
Date: Thu, 10 Dec 2026 14:36:51 -0800
Message-ID: <20261210223652.891049-7-anthony.l.nguyen@intel.com>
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

These drivers are not under active development at Intel, and most
patches are treewide changes and static analysis/AI fixes. Mark
these drivers as 'Odd Fixes'.

Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
---
 MAINTAINERS | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index dfe02bea4c38..932235a24452 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -13453,6 +13453,16 @@ L:	intel-wired-lan@lists.osuosl.org (moderated for non-subscribers)
 S:	Supported
 F:	drivers/net/ethernet/intel/idpf/
 
+INTEL ETHERNET LEGACY DRIVERS
+M:	Tony Nguyen <anthony.l.nguyen@intel.com>
+M:	Przemek Kitszel <przemyslaw.kitszel@intel.com>
+M:	Jacob Keller <jacob.e.keller@intel.com>
+L:	intel-wired-lan@lists.osuosl.org (moderated for non-subscribers)
+S:	Odd Fixes
+F:	drivers/net/ethernet/intel/e100.c
+F:	drivers/net/ethernet/intel/e1000/
+F:	drivers/net/ethernet/intel/fm10k/
+
 INTEL ETHERNET PROTOCOL DRIVER FOR RDMA
 M:	Tatyana Nikolova <tatyana.e.nikolova@intel.com>
 M:	Jacob Moroni <jmoroni@google.com>
-- 
2.47.1

