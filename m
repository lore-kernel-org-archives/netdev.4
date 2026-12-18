Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797632734;
	b=FJv64DvJ8VL/iVk5as9UEKV5HwFZ/lliVlJTSp15mMKaAd2zDNb0lIxrOqT8BDziSzTB
	 kCN2VFZ6wzc4jlu54TM3ikqRa8bz/WJIhJG1O0EEwH45dlt7ewRP97FOTb7wM9tQxvFKg
	 TpnZN4WpHas4vz7kg2E36is3uI1/CyvRq6AquklRCcIDNI+wPToyuJkNWyZ1SIoFaAkdv
	 bPF1aH+6ui0PcLNjtzM5jNTuIl8NMrFlqi+iUcBrvb6zBI6oIbCY8bsza9EuMzfxdruxC
	 MqgPo7Ihxe2dfrZP3dkhpTfcB5n5onSB715naZAgDTr18nrVfB09HW6QqpaCQ40XCgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632734;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2TdwxUBp8mGbRA1q8KrGpntiaQmx1FsoS/zwCE2CEh4=;
	b=s7lc5G6eohI+xaADDZFfLnHDOYu29eBzUvp/5MFSC81tNfGxkHsUKimS9jIIgTpbf8Bn
	 A6lp/kY1yD5mXorecmVKYITk3qGJxnY8Aw8JdLKo3P0turysV7/c0UC2pXgIsiXXrV+vm
	 nIK/PXzXdOYjxLQzPHGz6u4SBPIzUkNjYCKhAjMiJQJf6V77FjQWrismol6nfMoTCggt8
	 V7EM5pec3ZJbW6I23LOLfsI8gK6PEJC03pUppQ5NUdC5RAr5yitZmyYcKNTpAEKfcc9aT
	 GCdqdq6sINCczSD/mdBz+8NFxcYp29LhIFhcSzRMf33xxOGM9YgDooJzc+pxnSGN7CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="QaKsjS/O";
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C5F606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 22:25:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47C5F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QaKsjS/O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797632734; x=1829168734;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=2TdwxUBp8mGbRA1q8KrGpntiaQmx1FsoS/zwCE2CEh4=;
  b=QaKsjS/OfFRdLC5FKkqHLP6dmq9j8BoXJg6S63aA8kAaoxCdHxaflbJj
   VMzYAmm0mZiSrWVI+bfy/WlDJ/ysWSORo61N1KvQl/KtQATGzFiNVxErJ
   O2rtp1SKW26wOPDrpZ32FOUMsJMna05X2jc2CvKKX8QYUSYY3rpXPbtS+
   FvGaWMQO4f/fRJUjkkR7qABLXQfFt0BRhKqEYwWsi90dN6iFe7RwgDIUw
   v1JwCANjj1eKs/bCOt7JH/h+2pSqfKwspiALB6sBFTGScpabbzEWQwckD
   vHwGfE/79yw0o7E4HU6o5QHGUqyjVJp+VJjbLEoklXUSqUIRIU203nAKT
   A==;
X-CSE-ConnectionGUID: Czyj/geZQ5+ekLwuSVdt8g==
X-CSE-MsgGUID: SByrCjDvQfOOe3ISQkvW6w==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6745089"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6745089"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 14:25:33 -0800
X-CSE-ConnectionGUID: ti3/ezzcSZWlwu2faIS5KQ==
X-CSE-MsgGUID: ZTvSGNmcQQ6FXBoDQ3s3Jw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18220104"
Received: from anguy11-upstream.jf.intel.com ([10.166.9.133])
  by orviesa002.jf.intel.com with ESMTP; 18 Dec 2026 14:25:34 -0800
From: Tony Nguyen <anthony.l.nguyen@intel.com>
To: davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	andrew+netdev@lunn.ch,
	willemb@google.com,
	netdev@vger.kernel.org
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	t.lamprecht@proxmox.com,
	jedrzej.jagielski@intel.com,
	przemyslaw.kitszel@intel.com,
	horms@kernel.org,
	s@tyryshkin.me,
	melissa.romanus@proton.me
Subject: [PATCH net 0/2][pull request] ixgbe: fix MDD handling without VFs
Date: Fri, 18 Dec 2026 14:25:21 -0800
Message-ID: <20261218222525.1015951-1-anthony.l.nguyen@intel.com>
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

Thomas Lamprecht says:

Since v6.17, X550 adapters without VFs can crash the host on an MDD
event, as reported by Melissa on netdev [0], by Viacheslav on
intel-wired-lan [1], and by Proxmox VE users [2].

Patch 1 fixes the NULL pointer dereference, and the out-of-bounds
vfinfo write for events on PF pools with SR-IOV enabled too. Patch 2
stops enabling MDD without VFs, which is how such setups get MDD events
at all. Why the hardware flags PF queues is still unclear to me, all
reports show tx:80000.

For completeness sake, on E610, the tx hang path in
ixgbe_handle_mdd_event() looks like it can still reach vfinfo for pools
without a VF if VT mode is enabled without VFs, e.g. with macvlan
offload, that's not fixed here.

Tested on a Supermicro H11DSi-NT with its onboard X550: without this
series RDRXCTL.MDP_EN is set whenever the link is up, also without VFs
or after removing them again. With it, MDD is only enabled while VFs
exist.
Patch 1 is not tested in-depth yet though, as I have no reproducer for
the MDD events themselves, so any testing by the reporters would be more
than welcome.

[0] https://lore.kernel.org/netdev/bqzPMb-F5iRWe7S2DWkQDhsK8u9ZoIaK34sF2pHpAjP6WHFb70Weq3pc8ZIVUoIx2EbPHd6HLBzz1HHd3xb5rxRZ9F3w1L6TQAd87S18CPQ=@proton.me/
[1] https://lore.kernel.org/all/abc23ed3-f194-4546-bf99-7152464b93e2@intel.com/
[2] https://bugzilla.proxmox.com/show_bug.cgi?id=7874

The following are changes since commit f35ff5412227ea4c0bd0a6f59a5d865ed55a4835:
  mptcp: pm: keep port-specific endpoints from becoming ID 0
and are available in the git repository at:
  git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/net-queue 10GbE

Thomas Lamprecht (2):
  ixgbe: fix NULL pointer dereference on MDD event without VFs
  ixgbe: do not enable MDD without VFs

 drivers/net/ethernet/intel/ixgbe/ixgbe_main.c  |  2 +-
 drivers/net/ethernet/intel/ixgbe/ixgbe_sriov.c | 16 +++++++++++-----
 2 files changed, 12 insertions(+), 6 deletions(-)

-- 
2.47.1

