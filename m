Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798093898;
	b=puWQywUEkHGYZnbXBC+IDAXd+L1cn0sR/8ZtqRE3DgaEFivSaNTckdIusVKuX0m8IgMp
	 PeDXFzmP5poD3LrmSiC0LaWU1ouqPLfhjY/fsAlAinD/bUvoOhhYUoHhIsLUL5ZUo5Cw4
	 OjvHO3S3NipuWvUrwBFM07SJqEQ5PeQbNYHbeo+bTQgy3ubE3SaRpwih/DDQX3NiQM23S
	 EZUCromWe71f+9/eHRSyNN9uXYvClYpGMtvkig8U6z2yJayTv0rRRL/9JE9FV8GRRQ7zS
	 V2Jljxd87z4GcO5Kl1xfGpmYVFoS3WCSzzBJXGphW9vFiskMc9xL76HJC6E+5/Wdhtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798093898;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=cgPNWZq4mbP8tHpjnJjTsit1jZftoSMJFZPWsG2WXbQ=;
	b=HWbtO/WBjq8ConbnqOnIW7WkFC3gZIL1fULmzn2BDaBdjQeaDbJJ3Pf6W0NES9vlRmZS
	 ukQN3p/9ncWZ4fNpSGI4Mz9Rf2xx6rDnFgWOkpcRBWLKlH8WJ0NsRtzGNjtA0sOoClDdN
	 DO4JrwGN59plJqkFRsOHbLcxtTf3ooSsq2vPPbT4gqfPHrEByzinCzb3Ru70NgqtpNh2a
	 s1asNLd95jBAu2NDTbcWsyWJHbbtj2NGl7xv3VKq1/nsAWQQmdnT0SdtjUk818HJTTByC
	 dF2+noIIjR1Ym/QPcWOIr2iVhIAFYq9lviX8P3t8dZfnpNbd8U28NC8SxbW1hxAr/aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nXOs7eFJ;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CC8C606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 06:31:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CC8C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nXOs7eFJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798093897; x=1829629897;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=cgPNWZq4mbP8tHpjnJjTsit1jZftoSMJFZPWsG2WXbQ=;
  b=nXOs7eFJ80+Jh579B/KHhgAOEy3fbGCH1F8HNRFtO0LFnpEPLjGZdjCp
   jUnFWpVeAOyl66ry57OFs9x4T2RqJfcFnTfCwLjLAXrdFL9XR/nCdi4y0
   JlzTiLVynkfJPwNr1rcWSfqmCKWG7CA0jbQFgBrplIw9/hIGIkYw3vBnX
   MneDBXM+xgVMDFWVD1Mys9Qr4yTk3XSM32sm837B4fO/YinazmgVohBW9
   eJ3jjxLh2bIalokm9yFFwMvH68MnXEFZFTH7NUEE8Xd9xKDfeT/cP5ekO
   pFASVgmYHlLpA440b/xdKwLByIfvJLGeLew7r8wxDkn7NZrzUQKnvyWwD
   A==;
X-CSE-ConnectionGUID: sjv0EYGbTVupJZTrlIw5LQ==
X-CSE-MsgGUID: CcRaURkaQkqGXy9njCcCGA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7210557"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7210557"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 22:31:36 -0800
X-CSE-ConnectionGUID: 6DXpkJT/QWO6utAt+3pRUA==
X-CSE-MsgGUID: DsluArRTQ5WzpO/eic8P2w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="16629522"
Received: from p16hl02mmohdarb.png.intel.com ([10.107.255.50])
  by fmviesa001.fm.intel.com with ESMTP; 23 Dec 2026 22:31:34 -0800
From: Chwee-Lin Choong <chwee.lin.choong@intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH iwl-net 0/3] igc: fix PHC handling across resets and runtime suspend
Date: Thu, 24 Dec 2026 21:18:53 +0800
Message-Id: <20261224131856.2169324-1-chwee.lin.choong@intel.com>
X-Mailer: git-send-email 2.25.1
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

igc resets the adapter on interface down/up and on link changes with
"ethtool -s". The PHC is not handled correctly across these resets or
across runtime suspend. This series fixes three problems:

1. A reset clears TIMINCA, so the PHC loses its frequency adjustment.
   Patch 1 saves the value in adjfine and restores it after the reset.

2. During a reset, getcrosststamp() times out and phc2sys exits.
   Patch 2 adds a ptp_blocked flag for this window. getcrosststamp()
   returns -EBUSY while it is set, and phc2sys skips the sample.

3. While the device is runtime suspended, the other PHC callbacks read
   all-ones. gettimex64() returns a garbage time, and igc_rd32()
   detaches the netdev. Patch 3 makes these callbacks check ptp_blocked
   too.

Tested on I226-LM with a PREEMPT_RT kernel and linuxptp v4.4. Each
commit message has the details.

Known issue, not fixed here: after a runtime resume, the PCIe PTM
enable bit is lost. igc_ptp_reset() then logs "Timeout reading
IGC_PTM_STAT register", and cross-timestamping fails until reboot.
This bug already exists without this series. On the base commit,
lspci shows "PTMControl: Enabled-" after one runtime suspend/resume
cycle, while the device is active. It will be fixed separately.

Chwee-Lin Choong (3):
  igc: restore PTP frequency adjustment after reset
  igc: return -EBUSY from getcrosststamp during a reset
  igc: block PHC access while the clock is unusable

 drivers/net/ethernet/intel/igc/igc.h      |  6 ++
 drivers/net/ethernet/intel/igc/igc_main.c |  1 +
 drivers/net/ethernet/intel/igc/igc_ptp.c  | 83 ++++++++++++++++++++++-
 3 files changed, 87 insertions(+), 3 deletions(-)


base-commit: 548a0565220f0d095aa203f03f0c84dd33f5cebc
-- 
2.43.0

