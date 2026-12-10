Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899263;
	b=vu3InKC8DvMFJmtcZ+b2jMnfrHmzKWo8BsyS9TN+mSdg4xBZ+/Ksmvqno0ZTWB2d63qd
	 /LUDz8nTNssjcBopqOGEhlJxbzlmR+aoyCg4USw3Zj55oPraQGUX5pLQfbBVDLp+eWKQ3
	 +tqAWOLxfin9gM4N1IPdh1lXZYSR2DXSsFQYlTxT+x7JnExS9wX7dQHqFiKXYzBbqF438
	 3WQn29kBbbU14CImd4/vlm5fJ2AbUU65n87gXbbyyNNduxC7vjk9E7m6Z8OK1wrvPAB/1
	 iu3vptWJQpIem8DLnncFADv+0APj/4WJLSa6cIxNUYNvHJRTgdoLKTfjWMx/RPF0xVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899263;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mmwEZpFsRarjgvJ4OeFdTgP2/aDdNMG1Rorj2HteOhA=;
	b=hmiup7qa74vSSqq4ZnBrwUnVPBKn9aDIfDT2cu4OLLbHuVTnxmo5qvCSx55kN/vjjgxd
	 AcnOQcRCsphYab0khoLakKu4OXxZlSTjCm7Zcw+VqjMl639lIS8ZGTd13xsDQhh2pqP6R
	 GQYo2Mz5LDdpg/gc0h3uZpRFCgSM3cfCwu4W9HFjAIAs1fqdLWdjSjxCOlzOlxsjl+NgR
	 zlZnNXgnO1Wf1sJO9RZhqjVibpkVFgJ9zZ1zdrchsQnEo0wBIvZsdEQMHIFC2E4yETrdT
	 ff/peK5wt7BM0bIsCji1DFJ4rg1mdB3MjaFnUOY5s89Mab7LozE2vAPZ4YOQMUCLXRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gInuiHkx;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97CF8606A323
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 10:41:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97CF8606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gInuiHkx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796899263; x=1828435263;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=mmwEZpFsRarjgvJ4OeFdTgP2/aDdNMG1Rorj2HteOhA=;
  b=gInuiHkxq5qpCrHWhjTC3ZKIae6Js3/7anOc0y3+aSnjhfNxAPx3Xk2u
   1aTMRfdphPORGUYtI7clp1S6lqVHzEE/3ubfwgK8OUeIl3j0ivBuRhnga
   i1b6FhhwRmnxH7sL9mb9fEaAwpfqXN9JxjDa/0+G9FuegrMpKFymLNV6L
   aLErBzX5z/2A9MZ2zPAoaEmDAoDeXS+p6hXON8DyHJA/0313hv3en6yej
   UQ6hFNcMxx5O1QM3xSjxajBhXCR5TvKLx6+cDGpqmzRfcRM0xxpopuAwB
   Vw59CMdtieQNv+H0/wxFhIZetebPDS7KHQ0TsBPyJjWEKo2sGiuvB82eC
   w==;
X-CSE-ConnectionGUID: LbZghuxOQ/Go/KMZ4d2fTA==
X-CSE-MsgGUID: Vikqjk9/TkWY2AIR2DcRag==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5796366"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5796366"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 02:41:02 -0800
X-CSE-ConnectionGUID: 9mGVjmFaTWuGfrWvP5LnAw==
X-CSE-MsgGUID: lmzkTf34RL+i47bBGKYu8A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15448249"
Received: from irvmail002.ir.intel.com ([10.43.11.120])
  by fmviesa004.fm.intel.com with ESMTP; 10 Dec 2026 02:40:59 -0800
Received: from pkitszel-desk1.igk.intel.com (pkitszel-desk1.igk.intel.com [10.217.180.211])
	by irvmail002.ir.intel.com (Postfix) with ESMTP id AD88E28769;
	Thu, 10 Dec 2026 10:40:57 +0000 (GMT)
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
To: netdev@vger.kernel.org,
	pabeni@redhat.com,
	willemb@google.com
Cc: andrew+netdev@lunn.ch,
	anthony.l.nguyen@intel.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	horms@kernel.org,
	jacob.e.keller@intel.com,
	kuba@kernel.org,
	poros@redhat.com,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>
Subject: [net-next 0/2] ice: fix devlink rate tree teardown from DCB/mqprio
Date: Thu, 10 Dec 2026 11:44:06 +0100
Message-ID: <20261210104933.232032-1-przemyslaw.kitszel@intel.com>
X-Mailer: git-send-email 2.54.0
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

Two fixes for ice_tear_down_devlink_rate_tree(), the function that DCB
and mqprio use to drop the devlink rate tree before enabling TCs.

1. A use-after-free: the teardown leaves stale rate_node pointers in the
   Tx scheduler nodes, and a later devlink port add writes to freed memory.
2. A possible ABBA deadlock between RTNL (held by the caller) and the PF
   devlink / VF table locks (taken the other way around by representor
   attach/detach and probe). The patch only trylocks them and returns
   -EAGAIN on contention, and skips locking when there is no tree to
   tear down.

This is a part of my DCB fixes [1], the part that matters most now, as it
is needed before XLVF [2] can be merged. Today the deadlock is reachable only
in switchdev mode, as only the eswitch (representor) paths take the PF
devlink lock under the VF table lock. With XLVF it would be reachable in
legacy mode too: ice_init_vf_devlink() takes the VF table lock and then
the PF devlink lock, and the RSS LUT size setter takes the PF devlink lock
and then RTNL, while the teardown takes RTNL first. The rest of the DCB
fixes will follow separately.

Petr Oros is working on the proper solution for the lock inversion:
provider-owned registration as in i40e and mlx5, which makes it
impossible by construction. That is a bigger net-next change across ice,
irdma and iidc_rdma.h (not public yet).

[1] https://lore.kernel.org/netdev/20261102105346.30739-1-przemyslaw.kitszel@intel.com
[2] https://lore.kernel.org/all/20261121230123.316391-1-przemyslaw.kitszel@intel.com

Przemek Kitszel (2):
  ice: clear stale rate_node pointers in ice_tear_down_devlink_rate_tree()
  ice: don't block on locks in ice_tear_down_devlink_rate_tree()

 drivers/net/ethernet/intel/ice/devlink/devlink.h |  2 +-
 drivers/net/ethernet/intel/ice/ice_dcb_lib.h     |  1 +
 drivers/net/ethernet/intel/ice/devlink/devlink.c | 52 +++++++++++++++++++++++++++++++++++++++++++++++-----
 drivers/net/ethernet/intel/ice/ice_dcb_lib.c     | 27 ++++++++++++++++++++++-----
 drivers/net/ethernet/intel/ice/ice_dcb_nl.c      | 18 +++++++++++++++++-
 drivers/net/ethernet/intel/ice/ice_main.c        |  4 +++-
 6 files changed, 91 insertions(+), 13 deletions(-)

-- 
2.54.0

