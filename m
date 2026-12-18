Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797632736;
	b=A43IyOsRn4q6iyJa3ndYgSZOC8RArZEOPNsLUiDS8pSIsuy9ALMdICZpJWo3IFQLbH+X
	 IuMYMJPbjiBBdom4pQJ3c+xR7m6eCJ8OHnI2Ec5ZOQAPTOgBZJeDBWlFKBIRPXiu+rPb5
	 F6hwWMylz8X9Rh51/i76SuGtffpYc49JAsDYOR4/pWhhrZwi7YSOLefHTfcQY4/CyQWuz
	 QFwKRAJdR5JsShLADuSHeBsx/pBUA1R03jU+UjFSTCAql4N2pLFJ76EiycwRmj4OO7pZB
	 mP9QqXLK8W2KwQslQfW6t5viSSeVp5TPgPMSFwkm5qIJXLIr4kiqEHnjK3GJ9f7KQpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632736;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YYbvOfTzAEGDDggy6LHMgILqfgS6GmIyTsShdqW+KT8=;
	b=huY20RB/MxIjFWvG7kDF6qw6J6YBYqlvZIYQsrGjdYi7Nf10wCYwmi4XS9z2SEn98hFO
	 NyBTTIGXWB+Kn9XAXDPh/DCSGOn4encC/becFFu/HaEb0ALiU1YTD8OCf1tAYXEqvDyQV
	 /bTAvsMtbH09LC/PsahyObEKdVPvb/KeRxW/J1IRYY56AE+z8x7u+sxuj31rsqRv+1hMO
	 ueDagWQTDKn5cdzRWjKHbysMRYVeLDkHIlgyQq4qU6wDaGPpryZfTjP5e6UbcvtbUs0Ff
	 bKDokwXHZP1/ymISOfFdUjU5ofSqoCPNLEwTiX0UzuKzpDZQCCToEHIWKLICPEk52ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jn0AIDQv;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB9A8606A339
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 22:25:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB9A8606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jn0AIDQv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797632735; x=1829168735;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=YYbvOfTzAEGDDggy6LHMgILqfgS6GmIyTsShdqW+KT8=;
  b=jn0AIDQvs1uDL0LGlt74tjE+qu2IECnx2Va4eVBeQPrNC1oFChRMiuO3
   bp8n2wN+1slKp4dPmf1vhRILSAl2QVa3g10CRkKTejzRoCxkfEitujrLq
   KszI8pPbPa//xSJ7gY33EOrPM7n070QMt1+gLFBPQjSNPOXICNVEFVH6V
   +zB7zqRXDeS/qdFtgET3tseidRreo2LYIxaS4AuWVkUhHy4wcI1t9fwSN
   rkX7iCXpyYX5WXMjg0C/vT3AKn3qQyRL8lC+b2ncHrXqNNnn0otLpwFQE
   RIHrGwOGsN5yQnDtqddQG/JrS+s3WH/fZ9/TeXElwZkjSh8yWu7q4xkyK
   A==;
X-CSE-ConnectionGUID: IGnMBXliRiaGkYWgL+V+9w==
X-CSE-MsgGUID: 2nTIOlDsTrKb0tFmxUpfOQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6745108"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6745108"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 14:25:34 -0800
X-CSE-ConnectionGUID: fPqMzpmvQZWchEGld0s0Ow==
X-CSE-MsgGUID: Bai2YEX4T9+SlOo1Ln3LoA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18220115"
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
	melissa.romanus@proton.me
Subject: [PATCH net 2/2] ixgbe: do not enable MDD without VFs
Date: Fri, 18 Dec 2026 14:25:23 -0800
Message-ID: <20261218222525.1015951-3-anthony.l.nguyen@intel.com>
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

MDD is meant to be enabled only while VFs exist, see commit
d5e3152037f3 ("ixgbe: add MDD support"), and ixgbe_watchdog_link_is_up()
accordingly only enables it if there are VFs. But ixgbe_set_rx_drop_en(),
which disables MDD while rewriting SRRCTL, re-enables it
unconditionally. It runs on link up unless DCB with PFC is enabled, and
on DCB PFC changes, so MDD ends up enabled on X550 and E610 adapters
without VFs, where it can block PF queues and raise events for VFs that
do not exist.

Only re-enable MDD if there are VFs.

Fixes: 1a3ebc59f717 ("ixgbe: turn off MDD while modifying SRRCTL")
Reported-by: Melissa Romanus <melissa.romanus@proton.me>
Closes: https://lore.kernel.org/netdev/bqzPMb-F5iRWe7S2DWkQDhsK8u9ZoIaK34sF2pHpAjP6WHFb70Weq3pc8ZIVUoIx2EbPHd6HLBzz1HHd3xb5rxRZ9F3w1L6TQAd87S18CPQ=@proton.me/
Reported-by: Viacheslav Tyryshkin <s@tyryshkin.me>
Closes: https://lore.kernel.org/all/abc23ed3-f194-4546-bf99-7152464b93e2@intel.com/
Signed-off-by: Thomas Lamprecht <t.lamprecht@proxmox.com>
Reviewed-by: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe_main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
index b9496f0bee13..2dc45ae8607e 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
@@ -4132,7 +4132,7 @@ static void ixgbe_set_rx_drop_en(struct ixgbe_adapter *adapter)
 			ixgbe_disable_rx_drop(adapter, adapter->rx_ring[i]);
 	}
 
-	if (hw->mac.ops.enable_mdd)
+	if (adapter->num_vfs && hw->mac.ops.enable_mdd)
 		hw->mac.ops.enable_mdd(hw);
 }
 
-- 
2.47.1

