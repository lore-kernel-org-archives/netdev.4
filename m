Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796423896;
	b=caMQXAPMF71x/PGkDhoPOdJ2kktMHbNPwEpSQD6OkKD5XfI8ga/UVn80Vas+tLKCrJlk
	 8siktJWAmpvCSWtUS0IaKwAIc11fcvLsnAFLEO1ruXOZwiGIgL2oZCKE33muWGzb0xCiL
	 LvuUVgrZ49eER4xWpC4enaBO9lvEraJs9ktayunxLm4nQ/T8voTLI9SkcT8ehClCKxwgd
	 duOI1w2v+955Nnnz4TWzGPtxJQKT6qurZVVx+qKTyDy2ljBJsPc8yriN0RVkZB7RSNMvt
	 njk3IXdDtyg49EBGZdwINW8JYN9vZHjEbo8fCXM9XqYrRyOE6O7UlB490w3lymIFYJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423896;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Gye7zsdw7sa9GbgROdH7PGPhONBdNip8UrGdOJ5OhjM=;
	b=X3/i7+pPoe19598TX1nJAN16mOlrk9n5TpKExS9x83VNu1EHQp5HW6f2oCJ6TgGnLREJ
	 4QCNGsnZsXr1bYqQf2UkJNr/spV3Y86vs+4jLpJqu4h3ojp94GtURGYbvewpe5LKO+CfE
	 PSCUs3RnGRRVuOfxS/zhS68t9q+lfM193jxjPU+hUEBQ399ZwP9ig+K71zBQDhbVCju3H
	 GVOOwd0dZ4x2VLnWytPndBdfdL3t1BRy2BMkCaYncohscv/m1sBZonQQFrNygSEgxzM7X
	 wOdRDDiTkcXCYdPzveNt4dpapC3nhlMbXZdBqrVk/k4CwqeXm2A10IBcnq+uzKvar5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lwXCQ0JH;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94AD5606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 22:38:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94AD5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lwXCQ0JH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796423895; x=1827959895;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=Gye7zsdw7sa9GbgROdH7PGPhONBdNip8UrGdOJ5OhjM=;
  b=lwXCQ0JHeQFuCOIV/tBy+tsCphzNzAnkldBomT6s1MIH/8ePtaN6DI1c
   nfozBMaqxwH9BrI5DCGZDJv9AUI9V9laUweuSqBzuWrOQDMksypBiQEnz
   NVB9GUWrw0Ma1nPLKfQQ5FyFdcal8VC/bmR5K0t6ZrEO9Ty1Bqjvxfcd4
   jbbxmd9cUYVnqSZ7/t7SZwH4afyahPF6xfC1xbuKw63aX+7NTC0UdkzAp
   zJPfn5rcg7JbW6e0Het9nstFsKT69nTaKBr91Vg2JvRMIrjlRiha+Of1D
   vMq9ETGhA5OtvZETUHW+14Aj2kF7Zuqsr36QcdIRZHk9ETRw9B3KFJe3g
   g==;
X-CSE-ConnectionGUID: dbakoZPxSzOZECbz1di2CA==
X-CSE-MsgGUID: RTrAg3imQE+Y9e9nSoigQQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5316085"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5316085"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 14:38:14 -0800
X-CSE-ConnectionGUID: ZEpvjb9XRdezA/joUlYXLA==
X-CSE-MsgGUID: JPa5J5laQyqSe+82l+Ibtg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="13966830"
Received: from anguy11-upstream.jf.intel.com ([10.166.9.133])
  by orviesa008.jf.intel.com with ESMTP; 04 Dec 2026 14:38:14 -0800
From: Tony Nguyen <anthony.l.nguyen@intel.com>
To: davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	andrew+netdev@lunn.ch,
	willemb@google.com,
	netdev@vger.kernel.org
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	jedrzej.jagielski@intel.com,
	jacob.e.keller@intel.com,
	aleksandr.loktionov@intel.com,
	adiyenga@cisco.com
Subject: [PATCH net-next 0/5][pull request] Intel Wired LAN Driver Updates 2026-12-04 (ixgbe, ixgbevf)
Date: Fri,  4 Dec 2026 14:38:00 -0800
Message-ID: <20261204223807.3920143-1-anthony.l.nguyen@intel.com>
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

For ixgbe:
Jedrzej Jagielski adds configurable link-down behavior,
"link-down-on-close", for E610 devices, allowing the PHY to be disabled
when the interface down. He also removes unused LinkSec macros.

Jake Keller replaces call ktime_to_ns(ktime_get_real()) with a, better,
equivalent helper.

Aleksandr Loktionov corrects some error code handling; switching u32 to
int to preserve negative errno values.

For ixgbevf:
Aadityarangan Shridhar Iyengar adds a warning message when the
negotiation of the mailbox API version failed.

The following are changes since commit d5cf954cebe4f175dfd834e1dc471a3aa203ec7d:
  net: pktgen: hold if_lock across pktgen_find_dev() in __pktgen_NN_threads()
and are available in the git repository at:
  git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/next-queue 10GbE

Aadityarangan Shridhar Iyengar (1):
  ixgbevf: Warn when mailbox API negotiation fails

Aleksandr Loktionov (1):
  ixgbe: use int instead of u32 for error code variables

Jacob Keller (1):
  ixgbe: use ktime_get_real_ns() in ixgbe_ptp_reset()

Jedrzej Jagielski (2):
  ixgbe: E610: force phy link to get down when interface is down
  ixgbe: LinkSec deprecated macros cleanup

 drivers/net/ethernet/intel/ixgbe/ixgbe.h      |  1 +
 drivers/net/ethernet/intel/ixgbe/ixgbe_e610.c | 35 ++++++++++-
 drivers/net/ethernet/intel/ixgbe/ixgbe_e610.h |  1 +
 .../net/ethernet/intel/ixgbe/ixgbe_ethtool.c  | 15 +++++
 drivers/net/ethernet/intel/ixgbe/ixgbe_main.c | 35 ++++++++---
 drivers/net/ethernet/intel/ixgbe/ixgbe_phy.c  |  6 +-
 drivers/net/ethernet/intel/ixgbe/ixgbe_ptp.c  |  2 +-
 drivers/net/ethernet/intel/ixgbe/ixgbe_type.h | 61 -------------------
 drivers/net/ethernet/intel/ixgbe/ixgbe_x550.c | 12 ++--
 .../net/ethernet/intel/ixgbevf/ixgbevf_main.c |  4 ++
 10 files changed, 91 insertions(+), 81 deletions(-)

-- 
2.47.1

