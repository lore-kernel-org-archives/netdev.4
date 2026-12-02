Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215807;
	b=AH5RkWdy5ihHQ0DwJHWNSQJDuG9NIAFJ/cItWc86RhLZkoukC2Q3gF4eqGkdy2GF6vZb
	 IcOwnhQ0VmIYK0fOHWekMf9VL6dd+oQ5OplrHlCk2m9YEUHFv4GhnXgf+KtksIJsFYUji
	 +B4Q4Y39WhMg6nrn47d6KOrI7Q3d1OA5AemsdrPxAYE2EIC4tJyKYRL7+IlnGu/eN5leE
	 IwPRSQ4fv+fn34/Ar+F+GQQEXILsmwx0RPs/i9XAWdHlK2wXz6RXIhxOCSpd/Iy+dccML
	 nXHIp+kY3HjpGYY9GMMdxsdn6sO3WF2cGF8cpoUvSUHxrd2nCfiq9h0A36cry87TK0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215807;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JYLpKOxT0ey2KKfs26h7wfZttGKN79iHuwCkr2eCZqo=;
	b=ik4LWSIIgoyC6kGbAx8c0i6RegA4hYRx2gKHtPPOvNJK5qatPMHKiOewronPncjwuA2u
	 AHlyiaoHaWXyQidVek/5CzW9+5OGi51UVIpST0R1KcEBP++4Wku7JwQL+iPaUqGe4RwNp
	 iQ502xLg+5fPEo24GxR8pdBifTonfs7gBz8RtX8bFpOaoUy5PX4Luw/Kh/33mGjuND0Z6
	 NUwXG/GxXZZeap2FGA2znjLC8qP5q+H+jvzrj6MBQUkCYNZDzYG2aVYoNrqX4wAmF+w+d
	 EJk55m1b8N08hH6LqkvONS2C4q1Gi2sZsHuOyjpHXhDesuGmdXkdV3qWND3AVDksYBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Di0+OQqH;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06766606A323
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 12:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06766606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Di0+OQqH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796215807; x=1827751807;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=JYLpKOxT0ey2KKfs26h7wfZttGKN79iHuwCkr2eCZqo=;
  b=Di0+OQqHJ9+C2m+Q2Zh5V1zK3gULqsa/sH3chGTP7DRkx8BcKWQdQLh9
   Yjeyaur0wOuQsPx83n+/8N8qoYrlWodW+A+Pyds8NrvOVG7pVPFDlaEBu
   jHnXLThOGsw08vNqaJthcd/0y2g/2IKYR2rHwBn6WC2sE2gSvQWu9Hf3D
   1JFL2FhGZSVfWyUnZvFpnWvwZsb1PvWqMhBP90h5GCtQGsy6TKHQ7SMlQ
   1e3vk6p/mDV0NKm8M/hALHqhozDG9P9362XZmnBKgTDg/8hiimS2KND7c
   mpl34HxjXr2OtPcCKxitH47WOnYEvMVZu1WZyYFlMcYL4lgU4A2TlPzdv
   w==;
X-CSE-ConnectionGUID: bEG4PWhSQ6uXNAuMB1nRBw==
X-CSE-MsgGUID: U245eQGfSFCqnrhwhiU5RQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5052194"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5052194"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 04:50:07 -0800
X-CSE-ConnectionGUID: ZEEQevqiQoqy6iCd1dPEew==
X-CSE-MsgGUID: cCVRwXRMQLObpz7vV35VFg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="15168088"
Received: from irvmail002.ir.intel.com ([10.43.11.120])
  by fmviesa012.fm.intel.com with ESMTP; 02 Dec 2026 04:50:04 -0800
Received: from pkitszel-desk.tendawifi.com (unknown [10.245.245.159])
	by irvmail002.ir.intel.com (Postfix) with ESMTP id 118102FC50;
	Wed,  2 Dec 2026 12:50:01 +0000 (GMT)
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
To: netdev@vger.kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	donald.hunter@gmail.com,
	jiri@resnulli.us
Cc: intel-wired-lan@lists.osuosl.org,
	anthony.l.nguyen@intel.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	Petr Oros <poros@redhat.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>
Subject: [PATCH net 0/3] ice, devlink: fixes needed for XLVF
Date: Wed,  2 Dec 2026 13:48:00 +0100
Message-ID: <20261202124956.18277-1-przemyslaw.kitszel@intel.com>
X-Mailer: git-send-email 2.51.1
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

These are fixes for problems that are already there upstream, found
while working on the XLVF series for ice and iavf (more than 16 queue
pairs for a VF) [1]. XLVF builds on top of them, so I'm sending them
for net first.

Patch 1 fixes the queue count passed to the FW when ice moves VF queues
between ports of a bond: only the queues with a valid TEID are filled
in, but the command got the number of all of them. Reported by Sashiko
on XLVF v7.

Patch 2 takes vf->cfg_lock while ice changes the MSI-X vector count of
a VF, which could race with a VF reset started by the PF and oops.
Reported by Petr on XLVF v7, XLVF also extends this path.

Patch 3 makes the devlink dev messages fit any number of nested devlink
instances. ice already nests one for each subfunction in the devlink of
its PF, and XLVF will nest the VF devlinks there too.

Known, not addressed here, as XLVF does not depend on them: the MSI-X
change remaps the vectors of the other inactive VFs without their
vf->cfg_lock, and its fallback to the old vector count, after a failed
VSI rebuild, can fail too.

[1] https://lore.kernel.org/netdev/20261121230123.316391-1-przemyslaw.kitszel@intel.com

Przemek Kitszel (3):
  ice: move only the valid VF queues on LAG reclaim and reset rebuild
  ice: lock VF config while changing its MSI-X vector count
  devlink: make room for many nested instances in a dev message

 Documentation/netlink/specs/devlink.yaml   |  1 +
 net/devlink/devl_internal.h                |  2 +
 net/devlink/netlink_gen.h                  |  1 +
 drivers/net/ethernet/intel/ice/ice_lag.c   |  4 +-
 drivers/net/ethernet/intel/ice/ice_sriov.c |  7 ++++
 net/devlink/core.c                         | 13 ++++++
 net/devlink/dev.c                          | 48 +++++++++++++++++++---
 net/devlink/netlink.c                      | 14 ++++++-
 net/devlink/netlink_gen.c                  |  1 +
 9 files changed, 82 insertions(+), 9 deletions(-)

-- 
2.51.1

