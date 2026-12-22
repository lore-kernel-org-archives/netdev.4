Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966602;
	b=zuZ0rh4kazgXMkM4e1GxK/O2NxWj/KP1PXxRonKmdJeveifh0cBiBM/aLMTVKRbotwqk
	 p13ZFIbw5wBvG34SiCylVJrGgCjBSBOmv4hFFBau6EIQtbeoMxaOY5NmIT0426sUFbDtE
	 bfHxogzmKP0NJjRNNtesxfQuYBSL+ksjKdT2LZUXEc+eUmnRewOkN4zlzGcSphUTcgQWI
	 ML+yQqpTNvSDfF1MxaduD2pTT0fOgCqFiql/KzGmSWYWV0J6xOffVG7I4CnTtcYDQ+PBZ
	 IkFCVcF6niVyI2bSPdbhOL3oqJnpYjzNt9hEu26vpY3qIs+B0okqD+V1F7rNJ1lEicA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966602;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+M4TKsytnBDFjmkZx9X8JLe718AJSbl2VPKby4y4fpE=;
	b=5q2zCoxGpUieaq0ZgpRDjR5buQkM9/DJiX0NwgK1F41U7Coij5nhXugpogZnctmEMKTQ
	 4e6jMYLiwnsEIe18Y96k8wpENxdPeFg09SHNGMcHaV4Vezo2t33qzqQsUrxj0H+UNaPv2
	 f8ZsUTXCAz7xlYDIsS3eBei6kraEGeVyx/uxHhznxbZesSqZF3JkdRh65EajE+PUzyICB
	 bInAhd6fEEmnTI3hxYXVycIiNR+vVCAVEMTF8XC8gr+neiQMGtd3I73N978OacN6hMbx3
	 uC2u4V/7Cf/VodecqPS0/eUfJ2ZKraxNSU5pzNaoqHt7uiWdtTalSLtCC9fv8xAhs2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gLx0I5F6;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 949EC606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 19:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 949EC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gLx0I5F6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797966602; x=1829502602;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=+M4TKsytnBDFjmkZx9X8JLe718AJSbl2VPKby4y4fpE=;
  b=gLx0I5F626urPy3YINInSj1Q954QWhhp4O27woIIOM85HgO6lnjAHIB5
   1D45TT+r9fn6sYCLgAyGiiPUrhHWQPDXHfvNi9GYQbrBmZ+Q9/s4kHkyA
   7HpapPL18tP1lenP3xDSgiHEisRdR20WG+QnMZtlA0Tyl+0vxWvAfzl0+
   EW/4x/th+5sBiP9Vx9vsoGTz69Himfyvy+VXDXgrqIgo00MdRP6YOZPZc
   mXmwzXJtBBTm8Aq8FzHn9JoMQaceK3IBYqFGsmSaJJed256pTSAOum6hh
   i6ZeibgUsrauWTSO3MB+ECms7MLf4wf/0vqxtc+6WkQ0Gj6Mxs0RbcgAf
   A==;
X-CSE-ConnectionGUID: oWH1tSUbSJmFXeDDoaSuiQ==
X-CSE-MsgGUID: CdRJ5N4nS7CaCGsOPRSe9w==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7098716"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7098716"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 11:10:02 -0800
X-CSE-ConnectionGUID: mmUjHx2jRJaeONkpjDyVOg==
X-CSE-MsgGUID: 3FQ5Hmw8RXyUo13rgMh+NA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19000263"
Received: from anguy11-upstream.jf.intel.com ([10.166.9.133])
  by orviesa003.jf.intel.com with ESMTP; 22 Dec 2026 11:10:00 -0800
From: Tony Nguyen <anthony.l.nguyen@intel.com>
To: davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	andrew+netdev@lunn.ch,
	willemb@google.com,
	netdev@vger.kernel.org
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	dima.ruinskiy@intel.com,
	tactii@gmail.com,
	andrebrait@gmail.com,
	ivan.fedyunin@gmail.com
Subject: [PATCH net 0/6][pull request] Intel Wired LAN Driver Updates 2026-12-22 (e1000e)
Date: Tue, 22 Dec 2026 11:09:47 -0800
Message-ID: <20261222190954.3459950-1-anthony.l.nguyen@intel.com>
X-Mailer: git-send-email 2.47.1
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

Matt Vollrath fixes a receive buffer overrun that can occur with rx-all
by recalculating the buffer size during adapter configuration to ensure
buffers are large enough.

Andre Brait fixes a TSO erratum by limiting the first data descriptor to
prevent corrupted packets and Tx DMA hangs.

Dima Ruinskiy adds to the disable k1 list for a couple of Lenovo
systems with reported issues. He also introduces a Nova Lake board type
in order to remove a K1 workaround that is no longer needed for this
generation and causes performance degradation if applied.

Ivan Fedyunin adds a system to the disable k1 list.

The following are changes since commit 8092f60a2062c617212ef365fc78259a89286a02:
  net/sched: pie: clear qdelay and prob in pie_reset() and fq_pie_reset()
and are available in the git repository at:
  git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/net-queue 1GbE

Andre Brait (1):
  e1000e: work around TSO erratum that corrupts data and hangs Tx

Dima Ruinskiy (3):
  e1000e: Add additional systems to disable K1 list
  e1000e: introduce new board type for Nova Lake PCH
  e1000e: remove K1 workaround from Nova Lake

Ivan Fedyunin (1):
  e1000e: add Dell Latitude 5450 to disable K1 list

Matt Vollrath (1):
  e1000e: fix NETIF_F_RXALL buffer overrun

 drivers/net/ethernet/intel/e1000e/e1000.h   |  5 +-
 drivers/net/ethernet/intel/e1000e/hw.h      |  4 +-
 drivers/net/ethernet/intel/e1000e/ich8lan.c | 22 ++++-
 drivers/net/ethernet/intel/e1000e/netdev.c  | 93 ++++++++++++++-------
 4 files changed, 91 insertions(+), 33 deletions(-)

-- 
2.47.1

