Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654677;
	b=Sw5e/i8bEK8wyhp4gM/A3IDvP5+mkCCw1A2z4Eka9QotsqGIqan5X2KURErrYQkCtc56
	 t0n/Kt/oZVFgHLfRvQgD6ABdhAvbVlZUFSU9y7NfI+3yw5afQf84BN8/Wm9FEDWZDbF+U
	 g4KTiN2Tg8uRim62c3IaNtHbtZzOb34w119HYtT59Ci+J+sJCvEHDA4b6JPNdUfDdcdyd
	 l9TXijpK5KNkGy23IBkrwV0HWHhPsjpsqAneyD8je5iz+WfpSQqJvlKr8/YNMRaBFGFYN
	 g0tCqJ8yegVh3wQDWyrT4A3DBqDdjbl/V4G5xnqI5l2+L812TirT93KSZdgtmOZu+ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654677;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FsRdKuw3qrZG6oURli5chFBYaCWU3oHJW8Etn1ojwag=;
	b=T7+D2JpVCP6N+H8YZazzQVk0X7+DsyZHSSl0cVHqe0GpoGssdyJmnDYlRxD0a5hu43Bp
	 3CyCVRmrSLQiYMf0odE8dM6VcXEdG5qi1nzOSYfogMaNMDkw8ybjHuc0hcToSJZ3WOFH7
	 MltzrhXyhkczV7ujT6+eGXyO1g2ezFSnC7yY263NVSwDgNIYJZtsUVSzQ6yRC4bCx4u+9
	 ybaTdSUBEtG8yVf+2yA949SZg7oztaZ62YUHOLTTtE+80pW7p5lS6/h5DMIBBD71Ngwic
	 71ISymmr6czLMS3fkyjnJhr6u+Vffo6Hl7RlCOtNITAbFw4Wv9M4n9GWVI3E8IYH2dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="OBSt/5km";
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C033606A32D
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 04:31:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C033606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OBSt/5km
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797654676; x=1829190676;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=Qc/LDPqS3iz0pTRPWbv3CUadC9jDRdYTJ3mJR7xhAb8=;
  b=OBSt/5kmUhrOtcvL4S6E7dan/wGuCx5zC3hrEOGLtHokaRszXIQYJ/sV
   RD+d/w5J+zRpXcENwnffk+PHt53Mn9w0WhAHDdXSwPhDzi2lGTof0GFBq
   SG5T5+s7F8b/H8m/hVYMt9PwmeyapaADBEYirXRearOTRB1w/fRuMD2NW
   vq8bjg8hHeE7YgLlym+kL0nw4X77dEYUT5Wg5FZ9SAPp0H+HlxskhexJV
   Yu0PkrxQuLxeoZXtXG8HIYtN0/idF3K1zND6yfVoxf0I8FIV/Hee4kM2I
   swEcA4INdBGJ5OJnhytOh2vUeHV32phyFHI4oWfTrH4sP8PcBKVBAQSN5
   Q==;
X-CSE-ConnectionGUID: MiMBnkUYQrCfl90UJss7fQ==
X-CSE-MsgGUID: OYwUJSWhTuGjUAevNi/Kpw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="194409"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="194409"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 20:31:15 -0800
X-CSE-ConnectionGUID: X0Ul6oe4RnSaHf1z9AM8UQ==
X-CSE-MsgGUID: Vgg21x0gT5GLRGlxycvPoQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="17909365"
Received: from irvmail002.ir.intel.com ([10.43.11.120])
  by orviesa005.jf.intel.com with ESMTP; 18 Dec 2026 20:31:13 -0800
Received: from pkitszel-desk.intel.com (unknown [10.245.244.250])
	by irvmail002.ir.intel.com (Postfix) with ESMTP id 1337A3584;
	Sat, 19 Dec 2026 04:31:11 +0000 (GMT)
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
To: netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	pabeni@redhat.com,
	willemb@google.com
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Michal Schmidt <mschmidt@redhat.com>,
	edumazet@kernel.org,
	horms@kernel.org,
	davem@davemloft.net,
	andrew+netdev@lunn.ch,
	jacob.e.keller@intel.com,
	Petr Oros <poros@redhat.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>
Subject: [PATCH net-next v2 0/2] ice: fix devlink rate tree teardown from DCB/mqprio
Date: Sat, 19 Dec 2026 05:23:00 +0100
Message-ID: <20261219043108.70389-1-przemyslaw.kitszel@intel.com>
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

Two fixes for ice_tear_down_devlink_rate_tree(), the function that DCB
and mqprio use to drop the devlink rate tree before enabling TCs.

1. A use-after-free: the teardown leaves stale rate_node pointers in the
   Tx scheduler nodes, and a later devlink port add writes to freed memory.
2. A possible ABBA deadlock between RTNL (held by the caller) and the PF
   devlink / VF table locks (taken the other way around by representor
   attach/detach and probe). The patch only trylocks them and returns
   -EAGAIN on contention, and skips locking when no tree is exported.
   This also removes a self-deadlock on the devlink lock when DCB is
   configured from probe or devlink reload.

This is a part of my DCB fixes [1], the part that matters most now, as it
is needed for XLVF [2] to be merged w/o amplifying those bugs. Today the
deadlock is reachable only in switchdev mode, as only the eswitch
(representor) paths take the PF devlink lock under the VF table lock. With
XLVF it would be reachable in legacy mode too: ice_init_vf_devlink() takes
the VF table lock and then the PF devlink lock, and the RSS LUT size
setter takes the PF devlink lock and then RTNL, while the teardown takes
RTNL first. The rest of the DCB fixes will follow separately.

Petr Oros is working on the proper solution for the lock inversion:
provider-owned registration as in i40e and mlx5, which makes it
impossible by construction. That is a bigger net-next change across ice,
irdma and iidc_rdma.h (not public yet).

Tested on Intel E810-C for QSFP [8086:1592]: dcbnl, FW LLDP agent and
mqprio paths, in legacy and switchdev mode, with a PF reset in between.

[1] https://lore.kernel.org/netdev/20261102105346.30739-1-przemyslaw.kitszel@intel.com
[2] https://lore.kernel.org/all/20261121230123.316391-1-przemyslaw.kitszel@intel.com

v2:
 * track the exported tree with a flag, and take RTNL for the export
   (Willem)
 * check extack before using pi->root in the rate node ops, which
   devlink calls also during a reset (Willem)
 * tear the tree down also before starting the FW LLDP agent, keep it
   with custom Tx topology; log the -EAGAIN (me)
 * more details in the per-patch changelogs

v1: https://lore.kernel.org/netdev/20261210104933.232032-1-przemyslaw.kitszel@intel.com

Przemek Kitszel (2):
  ice: clear stale rate_node pointers in
    ice_tear_down_devlink_rate_tree()
  ice: don't block on locks in ice_tear_down_devlink_rate_tree()

 .../net/ethernet/intel/ice/devlink/devlink.h  |  2 +-
 drivers/net/ethernet/intel/ice/ice.h          |  2 +
 drivers/net/ethernet/intel/ice/ice_dcb_lib.h  |  1 +
 .../net/ethernet/intel/ice/devlink/devlink.c  | 41 ++++++++++++++-----
 drivers/net/ethernet/intel/ice/ice_dcb_lib.c  | 32 ++++++++++++---
 drivers/net/ethernet/intel/ice/ice_dcb_nl.c   | 18 +++++++-
 drivers/net/ethernet/intel/ice/ice_eswitch.c  |  3 ++
 drivers/net/ethernet/intel/ice/ice_ethtool.c  |  8 ++++
 drivers/net/ethernet/intel/ice/ice_repr.c     |  6 ++-
 9 files changed, 95 insertions(+), 18 deletions(-)

-- 
2.51.1

