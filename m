Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796086389;
	b=SpxVYziqXHx35eDyspCTQNudZ66ecvL/kWfHqhVfKksAkCt+V3SBuJIcPNzgwmxcdtF3
	 gCIm6OZsOtr/eopO3egP9Cqx2B3U7gM3iqZTo18Rec9ztI/DIv570YnfRfhYMOZkfFCQ6
	 kaymbJ7CuZRe2YUBGwNzns2/sRJbwOb7QRvl2IuuEvXNyLBI13YpGxLDeCzB8MCb9SEwJ
	 B1MgUIuCed9VnnPNqNK64J2HSPu/WIFiXbZ2DmD57K1t+YZIUO9HRjUxjCy/FOgc6yJRU
	 du8xRqlDeeeRn397T/rPTNYD8k/qMNg216sDP2dvVmm6vzzKfyQ0DVaE4nfDbKxBMFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796086389;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2r/nYiZsLJIFFB6zkTSAx4aZvPd7P1oL7fp8pxqOR2I=;
	b=wWccvGFuVfYy7q6Bv5av2rFwXb7vtS/Hk4p+aAySej6DZuYQXwpV8WvLA29Yqzhhado1
	 LLIwGQ7R+9p4lh71yImsbLPV3Qr4xem78lFWQ+5s9D3uDBDk7xw0z4dE50uRYrYvZTUj7
	 TUu3G1jaVCZz1WyrkGAay+2kSWQux6XK67Z8kBgS+oPkcK6RCSNGHby9WjdmsvANFjBEx
	 VXebY8k6l+lftuLpPGcbHrNOgwfrJRSahB0tjhIUFapERLyiCS4WqxtmrzDYgH4f93NtG
	 5P7OQSh+jSZecMBm7TK9jm5YRqDhipKtmShrRwnPXayYq4F7bMHpffPiS82NSIodfig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eLhtlqux;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EBA6606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 00:53:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EBA6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eLhtlqux
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796086389; x=1827622389;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=2r/nYiZsLJIFFB6zkTSAx4aZvPd7P1oL7fp8pxqOR2I=;
  b=eLhtlquxBsxG/hSCDTqyQ2mbPmCFwxFl7pSvhy9jkOWMIvN7HdGtKUvj
   kwAK2LDh8gdRZeDZDiKWJqUN5788KNP0r6ZPbx/arpO/UX/TTBK1TyoYD
   OkiakB/aMPQScLXsX4LW+c5iKeNYxgKfiarEyVWqV8uNG0frfJkcwqbWt
   HdXlnRh8xiBEsfuFVjn1upD+b6XBjJE/24xIESvqiRbzgALSPUJ4F9mh4
   HEGCJFAojF9KbUNJFxxUi1q6NxGvVpMZ8eSt5X3eTvq54ky4ukRjIgKoW
   g2r7hNgUj/liN3ncx9c6ocltOxRgLe9i6Wqt/cYZ7zSM0xSE6Zq2PpPGN
   w==;
X-CSE-ConnectionGUID: ZetveYfzQayyVLh1V5N/oQ==
X-CSE-MsgGUID: 3dNJ4efBSpyH77qloIyLIw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4941433"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4941433"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 16:53:08 -0800
X-CSE-ConnectionGUID: mNMmM2R5QmWSrKlPinUq+A==
X-CSE-MsgGUID: stDhLtCLQU6JjuNirgxWNg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="14837740"
Received: from anguy11-upstream.jf.intel.com ([10.166.9.133])
  by fmviesa011.fm.intel.com with ESMTP; 30 Nov 2026 16:53:08 -0800
From: Tony Nguyen <anthony.l.nguyen@intel.com>
To: davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	andrew+netdev@lunn.ch,
	netdev@vger.kernel.org
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	przemyslaw.kitszel@intel.com,
	maciej.machnikowski@intel.com,
	grzegorz.nitka@intel.com,
	jacob.e.keller@intel.com
Subject: [PATCH net v2 0/3][pull request] Intel Wired LAN Driver Updates 2026-11-25 (ice)
Date: Mon, 30 Nov 2026 16:52:53 -0800
Message-ID: <20261201005258.1323948-1-anthony.l.nguyen@intel.com>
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

Maciek Machnikowski stops E825 PHY/PHC clock drift by holding the PTP
semaphore throughout PHY timer startup; protecting shared register
access from concurrent clock adjustments.

Grzegorz Nitka removes redundant PTP command programming to prevent
potential races with other PTP operations.

Jake Keller fixes E830 ETF timestamp calculation by converting the full
ktime value to nanoseconds to scheduled transmit times match the packet
timestamps.
---
v2:
- Drop first 2 patches
Patch 1:
- Revert 'unlocked' name change from function (ice_sync_phy_timer_eth56g)
- Fix documentation ordering
Patch 2:
- Add more details to commit message

v1: https://lore.kernel.org/netdev/20261125224428.4126195-1-anthony.l.nguyen@intel.com/

The following are changes since commit 76fca30e8d34eb151fcf4f363b51c21b7e8c4709:
  MAINTAINERS: don't CC netdev on netfilter patches
and are available in the git repository at:
  git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/net-queue 100GbE

Grzegorz Nitka (1):
  ice: remove redundant cross-timestamp PTP command

Jacob Keller (1):
  ice: fix computation of ETF timestamps for E830

Maciek Machnikowski (1):
  ice: ptp: serialize E825 PHY timer start with PTP lock and incval

 drivers/net/ethernet/intel/ice/ice_ptp.c    |  6 ---
 drivers/net/ethernet/intel/ice/ice_ptp_hw.c | 42 +++++++++------------
 drivers/net/ethernet/intel/ice/ice_txrx.c   |  9 ++---
 3 files changed, 22 insertions(+), 35 deletions(-)

-- 
2.47.1

