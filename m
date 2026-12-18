Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797632735;
	b=dRusp3xkZ3JUyxc07ZvvmlRZUrWSNT7griPFsvbvS0iBNiqZVYJ+eojE/3X/DQEUOd61
	 n/E7KHBbhX6oHgxVlW2ox6HDr20McacCfTGe6ej5fT7zu1qtmS6O5tTsL5WUn2ECVeZsZ
	 bJIV6XDkm/FdkoJ1RgSx5SJxpEbFEp14YOoia3JNq3qN/SYWm0Tq8LzNOeRF6AfXLyUHt
	 F0xX6tTUoRr1UtHpErKLzWaJi11mqTW/eeQJZFF0rJSUVCEq6itZCHHHuYMr2imHMg+ll
	 WDZBBzABYjMHNrAasbn2I1pdV+vNFKYgpyggoliMKriZd2QFnLdMafOHKAGpMyVpMDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632735;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VVR2I6u7YZrgHgKaMKFj05slvGnWaG5aDIqpUngDDxw=;
	b=ftAy/3c80rRCTiQOtEVVG37bv/8NHvQfx6Se1+In+ZWuUsUpUydbYrwKQurSruigFrYW
	 9QejbHeJYm0xiKKv/mHip8B2TexMkV3PxeeXeaQSs/S/3H8eJmQDqO4YS6UP/y/uFl2es
	 44GDpFvU8IFD4JRk1xB9XMEzrLET7aKTdzzvrB4oldwTEPweGP/Tj3pxi+aViJ896EKcG
	 L7Tznkxwnizytaby8DwyoiZYfu/mqwuP+ZBDXu+P8GpaYL98/5ZS76BZ1r0dIw78FZU23
	 gnpJN1W81DdtUimLWVz05IciW+Ut9AtsHAZ+J/V7roSdrBG04+KjO7qAWiMad3Spl6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kqkVcdmf;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2EAC606A32F
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 22:25:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2EAC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kqkVcdmf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797632735; x=1829168735;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=VVR2I6u7YZrgHgKaMKFj05slvGnWaG5aDIqpUngDDxw=;
  b=kqkVcdmfK6VuaW5Srfcvug6l1CnKbps6AUVFOpXA9IzFl68XCFuroZvR
   K09iyG/0HBkVv6BfyVb51rBToh8sOqBq9/gnO69SDakJ8eVDjZqF7/Aku
   FJgVapP7KC6wRNS7HZe6dmnxuLIw/bzR0hg4KQ79y0jqFjK4JJwTzRjbO
   nSnmkRrnl8mGAz3kZAGSdZRJrQZ2zHCPdoWNQXkScfS66GcWtXRGKUUpT
   v4E6yililK7itr8CYcUKBwi9gb2Q+ZKJqH4AJC24lqFv+hMytxs0TZ2p1
   B3VVCuw8a4hJTu7XyxaRjQWwa4d/yuCwxUNHB4CmxQ8KQC/Wd5EyJm6rN
   A==;
X-CSE-ConnectionGUID: EXyqS0lwSuyTJ31OPEtu9Q==
X-CSE-MsgGUID: b0ogqC6XTi+Nz7/Zgj56Gw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6745099"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6745099"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 14:25:34 -0800
X-CSE-ConnectionGUID: UUGpiQr3SgKndPti7izkZw==
X-CSE-MsgGUID: mJaUGtGXRm2oY2FLYku+Mg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18220111"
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
Cc: Thomas Lamprecht <t.lamprecht@proxmox.com>,
	anthony.l.nguyen@intel.com,
	jedrzej.jagielski@intel.com,
	przemyslaw.kitszel@intel.com,
	horms@kernel.org,
	s@tyryshkin.me,
	melissa.romanus@proton.me,
	Rafal Romanowski <rafal.romanowski@intel.com>
Subject: [PATCH net 1/2] ixgbe: fix NULL pointer dereference on MDD event without VFs
Date: Fri, 18 Dec 2026 14:25:22 -0800
Message-ID: <20261218222525.1015951-2-anthony.l.nguyen@intel.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <20261218222525.1015951-1-anthony.l.nguyen@intel.com>
References: <20261218222525.1015951-1-anthony.l.nguyen@intel.com>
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

From: Thomas Lamprecht <t.lamprecht@proxmox.com>

ixgbe_check_mdd_event() treats every flagged pool as a VF: it clears
adapter->vfinfo[pool].clear_to_send and pings the pool's mailbox. But
PF queues can be flagged too, and ixgbe_msg_task() calls it on every
mailbox interrupt, also with SR-IOV disabled, where vfinfo is NULL. An
MDD event on a PF queue then crashes the host in interrupt context:

  ixgbe 0000:01:00.0: Malicious event on VF 0 tx:80000 rx:1
  BUG: kernel NULL pointer dereference, address: 000000000000004c
  RIP: 0010:ixgbe_check_mdd_event+0x124/0x160 [ixgbe]

With SR-IOV enabled, the PF pools follow the VF pools, so an event on
one of them writes past the end of vfinfo instead.

Keep releasing the queues of every flagged pool, as PF queues would
otherwise stay blocked, but only notify VFs. Check num_vfs under
vfs_lock, like ixgbe_msg_task() does, as SR-IOV disable frees vfinfo
after clearing num_vfs under that lock.

Fixes: da3ab95f9b06 ("ixgbe: check for MDD events")
Reported-by: Melissa Romanus <melissa.romanus@proton.me>
Closes: https://lore.kernel.org/netdev/bqzPMb-F5iRWe7S2DWkQDhsK8u9ZoIaK34sF2pHpAjP6WHFb70Weq3pc8ZIVUoIx2EbPHd6HLBzz1HHd3xb5rxRZ9F3w1L6TQAd87S18CPQ=@proton.me/
Reported-by: Viacheslav Tyryshkin <s@tyryshkin.me>
Closes: https://lore.kernel.org/all/abc23ed3-f194-4546-bf99-7152464b93e2@intel.com/
Link: https://bugzilla.proxmox.com/show_bug.cgi?id=7874
Signed-off-by: Thomas Lamprecht <t.lamprecht@proxmox.com>
Reviewed-by: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
Tested-by: Rafal Romanowski <rafal.romanowski@intel.com>
Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe_sriov.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_sriov.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_sriov.c
index 431d77da15a5..7edb84986a31 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_sriov.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_sriov.c
@@ -1444,6 +1444,7 @@ bool ixgbe_check_mdd_event(struct ixgbe_adapter *adapter)
 {
 	struct ixgbe_hw *hw = &adapter->hw;
 	DECLARE_BITMAP(vf_bitmap, 64);
+	unsigned long flags;
 	bool ret = false;
 	int i;
 
@@ -1466,11 +1467,16 @@ bool ixgbe_check_mdd_event(struct ixgbe_adapter *adapter)
 
 			hw->mac.ops.restore_mdd_vf(hw, i);
 
-			/* get the VF to rebuild its queues */
-			adapter->vfinfo[i].clear_to_send = 0;
-			ping = IXGBE_PF_CONTROL_MSG |
-			       IXGBE_VT_MSGTYPE_CTS;
-			ixgbe_write_mbx(hw, &ping, 1, i);
+			/* indexes >= num_vfs are PF queues, no VF to notify */
+			spin_lock_irqsave(&adapter->vfs_lock, flags);
+			if (i < adapter->num_vfs) {
+				/* get the VF to rebuild its queues */
+				adapter->vfinfo[i].clear_to_send = 0;
+				ping = IXGBE_PF_CONTROL_MSG |
+				       IXGBE_VT_MSGTYPE_CTS;
+				ixgbe_write_mbx(hw, &ping, 1, i);
+			}
+			spin_unlock_irqrestore(&adapter->vfs_lock, flags);
 		}
 
 		ret = true;
-- 
2.47.1

