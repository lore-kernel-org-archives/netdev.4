Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413617;
	b=Yb2UNbYmzFvASQ5w4KD0bwO+goPypM7ziCCAcN48jf8tqtonTtkWVAbDwFkLa7W4e8+o
	 p1/47Fl135BQOArIcJLkHmcjDR4UQSAaDO84bZeKafDoaSq499U5pSv3XqK4V2pGYPqrb
	 Lx0TWpLPaqHwhhSzgw2EZr9FcynQ/6b6aOFICcwj0mzonMM6BBqFwYr3LNOw4R3fyKHLU
	 UCaIG7TWKpvrBha0ZX0z1Uk6/lSAqHURMGKyTOcN7T5nF1YibNpUO2x5XnhNiYid7cYT4
	 b6Zy3EjVeBRXyQpNLzFBUjiB5ibBVsIeqq+06RQAXTz2nqLyu2ZKUJCw+7UfCGsBTuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413617;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=PzAukEcpQCQexDrPVUEC8qgOZ7ouW47kozBezDE9ZyU=;
	b=2qRPPhLPygqSYrwPfOxTyppAQCQh/FPxbg9CznmJDsOTZebAXA3s8euh1OjbsNXugFNr
	 y3VPfDM+SawHAlWgCoc7tCs5vOTvYIo0doiqzMuY0wuMZ3ZYywHsaXIjIf5qFjpx1UFBz
	 ZF7DbBD+obpTSPb1pcY1U4bAYQ5BcGWmJnTWvkyP0IJzUZcCRO8MMPXstcercRpcLhlhb
	 NzPgibIft/Ppc/kelZNLX34My4NGeSW6Lig0rK23C1nOhlBDv4mpuAT995Uj8QyjfwID9
	 zqBoZs+Sv1CdHfeHfm2R4GL22RHsalX9ya7KbRVAwhwemA1Hd9ypDI5B7lKK4x6p4Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kX69pcMv;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E286606A68C
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 19:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E286606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kX69pcMv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796413617; x=1827949617;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=PzAukEcpQCQexDrPVUEC8qgOZ7ouW47kozBezDE9ZyU=;
  b=kX69pcMvHRv0Cedts8n3yrADRhA6/d3nUhKjWzkLZsIX43Aeb1pJjx6N
   F/PLso8NjtXgLEqAcCEisTkwesHoJIc+PqIhSGIOb9x0fVFtZVN+QFO8+
   J0FTUYi5dYlnj9gALO0af1UG4Ez15Ws1/btG7EZQmtHLD3dFKw7vLu/UX
   lhvMmUBsoK3qskPnUdcM1hKJd70uwoO0r7OSAipPIG6QeqByMflRxeyrS
   2e5IXLI0xmW4i5PiiIY4AM9wsJLAfWNHKqzlg9gxA71ztmxMemBdy1g/8
   ttGlqVifWdhUeWoVKW4WoLBR1caVcoPu+SMu4emn+CjFsnkLMCAJAIE6+
   g==;
X-CSE-ConnectionGUID: tevt/gFSTdi6S9NPnDKQ+Q==
X-CSE-MsgGUID: wmm7gpHQSS2DQwajVxqGjQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5267110"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5267110"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 11:46:54 -0800
X-CSE-ConnectionGUID: Ggo2Sm+6TSSTkFCkr2O/vw==
X-CSE-MsgGUID: 0xjV2wPsT/68DlnEAVmJQg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5635508"
Received: from anguy11-upstream.jf.intel.com ([10.166.9.133])
  by orviesa010.jf.intel.com with ESMTP; 04 Dec 2026 11:46:53 -0800
From: Tony Nguyen <anthony.l.nguyen@intel.com>
To: davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	andrew+netdev@lunn.ch,
	willemb@google.com,
	netdev@vger.kernel.org
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	oss.patchbox@gmail.com,
	tianxun.ng@bytedance.com,
	luckilystar08@gmail.com,
	emil.s.tantilov@intel.com,
	richardcochran@gmail.com,
	milena.olech@intel.com,
	konstantin.ilichev@intel.com
Subject: [PATCH net v2 0/6][pull request] Intel Wired LAN Driver Updates 2026-11-25 (idpf)
Date: Fri,  4 Dec 2026 11:46:35 -0800
Message-ID: <20261204194642.3048406-1-anthony.l.nguyen@intel.com>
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

Yuho Choi fixes memory leak of IRQ name in failure path; also returns
-ENOMEM if name allocation fails.

Tian Xun Ng fixes shutdown and removal races by ignoring Tx timestamp
and link events during teardown and keeping the mailbox active long
enough to disable and remove vports.

Emil Tantilov resolves PTP use-after-free issues by introducing
rxq_grps_lock to serialize rsrc->rxq_grps transitions against the worker
and correcting unwind ordering during initialization failure.
---
v2:
Patch 5:
  - Add missing free of rxq_grps
  - Change Fixes:

v1: https://lore.kernel.org/netdev/20261125225145.4126333-1-anthony.l.nguyen@intel.com/

The following are changes since commit e9d78fc6741ac06d438cf64e314c28e57014432a:
  MAINTAINERS: add Bobby Eshleman as vsock co-maintainer
and are available in the git repository at:
  git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/net-queue 200GbE

Emil Tantilov (2):
  idpf: fix use-after-free in the PTP auxiliary worker
  idpf: release PTP before freeing vports on the init task error path

Tian Xun Ng (3):
  idpf: ignore Tx timestamp replies once removal has started
  idpf: ignore link events once removal has started
  idpf: keep the mailbox up while tearing down vports on shutdown

Yuho Choi (1):
  idpf: Fix vport IRQ name leak on request failure

 drivers/net/ethernet/intel/idpf/idpf.h        | 10 ++-
 drivers/net/ethernet/intel/idpf/idpf_lib.c    | 12 +++-
 drivers/net/ethernet/intel/idpf/idpf_main.c   | 11 +++
 drivers/net/ethernet/intel/idpf/idpf_ptp.c    | 16 ++++-
 drivers/net/ethernet/intel/idpf/idpf_txrx.c   | 69 ++++++++++++++-----
 .../net/ethernet/intel/idpf/idpf_virtchnl.c   | 49 +++++++++++--
 .../net/ethernet/intel/idpf/idpf_virtchnl.h   |  1 +
 .../ethernet/intel/idpf/idpf_virtchnl_ptp.c   |  3 +-
 8 files changed, 142 insertions(+), 29 deletions(-)

-- 
2.47.1

