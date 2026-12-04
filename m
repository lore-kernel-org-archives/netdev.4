Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420298;
	b=yj1j2tEeDI7Xbh49KNVIoSvht26sXg1Kga0lU1Q+KEpoWfmskZGBdGHzKmE2O58SjOX6
	 NlGS4HNKivKPdFFXZNA9Pa96NdkEVnxi/IHxPNmdcmS/Cm3iKRB/rLhk9FgGbtkl3EeUx
	 uUgqVznruhQnyN2fKRw5PIlMBfAVuiTgGr7GYR5WI2BVaus08Jc53HK3KmEwsAQOAEp8h
	 Hk78oAyutjQKG+tUSiNh9Be2/FIBHjeZr32Kq6zmUdh6M3aN4omJZqOhPNDGr1MFqpdSp
	 JteOG2ZEOvjKjBVJMefj32XJpRPE8aW2NhBI6mtBJPTzN5EsyF+IE4kh1GjjLmuL+Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420298;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=wIj8/hzGRD6+NZ05TCs83Zx278llAblycmkgfVqzbU8=;
	b=4x3+SnrtcMN1I/9vS5wQHqainmx0eeNIvOyag1d4HPh5d8hqWKljDqNOm6g2l9gmMkEX
	 WRywL9hsObPAwCPLCWN9snXMLK6hzJpbfopGZD7U8EJ+o06IbDirAIx8WIvZPipbfbTOs
	 s81eoM7OSrZxI05cR4A94bPTEkwK0Rrd7gpUsrecQyUBvor48sDbDl46kWymEBRX7Zc3f
	 hOtJVgHvD11LEP1wMQT8TN3lGsVyAYtXD6ufDbdY2X76tqO3wmSEZjvb+zWefW9HOcAvz
	 kGFRlUR+MKuz92V6VFB8Zl5Xdg56GEcd9HORPZL1kJnLwJ5kadyRiIk4od5L8HmfVrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fdK5O0hS;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C38D6606A322;
	Fri,  4 Dec 2026 21:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C38D6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fdK5O0hS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796420297; x=1827956297;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=wIj8/hzGRD6+NZ05TCs83Zx278llAblycmkgfVqzbU8=;
  b=fdK5O0hSS6XeX+ytJQLsMZwi7AV3+bGrEauVpfV743qlDXAMaWW5lHTx
   vVar6i12/apHIkn07CFpG8h8CO/sdUjqHVe/WhwU+aeBq4ru8wIlULDRf
   hr9upgBoi8gVc+uAJYRT54GKz1Ee9am+JEXgupybGpYxxj2aFalE0x4vu
   Y4uSdu6xFexYKPhJ5ZCna237dakXVc1BINXvb+ZmFb//FeKgnlMDeeVAX
   pyGU/n4Y1W/viQoGOsumBT/wh2zx3LJBk6ltQkgVC4LfXmqSwyNxo2dN0
   yVCuJQ9HZVlBEv36O0ykxcWbx/OAkPvHm1pnqafec7QiKkuPsFUyAw1F5
   Q==;
X-CSE-ConnectionGUID: JfUJr1PXQ3++6kO0ATPBTA==
X-CSE-MsgGUID: x7CAUZS5RDSa0+ECPUg4/g==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5335853"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5335853"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 13:38:16 -0800
X-CSE-ConnectionGUID: Q01br2UzR9WCWCV5KeW9ZA==
X-CSE-MsgGUID: PQVYHc+8SeyKDctXFUxnTA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="15823254"
Received: from anguy11-upstream.jf.intel.com ([10.166.9.133])
  by fmviesa012.fm.intel.com with ESMTP; 04 Dec 2026 13:38:15 -0800
From: Tony Nguyen <anthony.l.nguyen@intel.com>
To: davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	andrew+netdev@lunn.ch,
	willemb@google.com,
	netdev@vger.kernel.org
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	mheib@redhat.com,
	przemyslaw.kitszel@intel.com,
	jiri@resnulli.us,
	horms@kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org
Subject: [PATCH net-next v2 0/2][pull request] i40e: add runtime-tunable ATR sample rate
Date: Fri,  4 Dec 2026 13:38:08 -0800
Message-ID: <20261204213811.3397760-1-anthony.l.nguyen@intel.com>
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

Mohammad Heib says:

This series makes the Flow Director ATR sample rate configurable at
runtime through a devlink parameter.

On systems with many queues and high-rate TCP workloads, the fixed
default sampling interval can cause frequent Flow Director
reprogramming and TCP packet reordering. The optimal interval depends
on the workload and system configuration.

Patch 1 moves atr_sample_rate from per-ring to PF level, since it is
a global policy. It also triggers a PF reset when re-enabling ATR via
ethtool private flags so that fd_ena is reprogrammed in the TX queue
HW context.

Patch 2 exposes atr_sample_rate as a devlink runtime parameter so
administrators can tune it without rebuilding the driver.

Testing with iperf3 -t 60 showed ~7k TCP reordering events at the
default sample rate (20). Setting atr_sample_rate to 10000 reduced
reordering to ~769 (~90% reduction).
---
v2:
- Use '|=' instead of '=' when setting reset_needed for the ATR
  re-enable path, to avoid overwriting unrelated reset requests
- Folded the PF reset patch into patch 1 for bisect cleanliness
  (was patch 3/3)
- Skip PF reset when FD_SB (ntuple) already holds fd_ena high,
  avoiding unnecessary traffic disruption
- Fix LLDP EEXIST path to not drop unrelated reset requests
  (reset_needed &= ~REBUILD_FLAG instead of = 0)
- Flush existing ATR entries when setting atr_sample_rate to 0 via
  devlink, so stale filters do not persist on devices without HW
  ATR eviction
- Documentation: clarify that the sampling interval is per Tx queue
  and counts TCP packets only; fix formatting

v1: https://lore.kernel.org/netdev/20260917204541.3072415-1-anthony.l.nguyen@intel.com/

The following are changes since commit d5cf954cebe4f175dfd834e1dc471a3aa203ec7d:
  net: pktgen: hold if_lock across pktgen_find_dev() in __pktgen_NN_threads()
and are available in the git repository at:
  git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/next-queue 40GbE

Mohammad Heib (2):
  i40e: move ATR sample rate from ring to PF level
  i40e: add devlink parameter for Flow Director ATR sample rate

 Documentation/networking/devlink/i40e.rst     | 21 +++++++++
 drivers/net/ethernet/intel/i40e/i40e.h        |  1 +
 .../net/ethernet/intel/i40e/i40e_devlink.c    | 46 +++++++++++++++++++
 .../net/ethernet/intel/i40e/i40e_ethtool.c    | 12 ++++-
 drivers/net/ethernet/intel/i40e/i40e_main.c   |  9 ++--
 drivers/net/ethernet/intel/i40e/i40e_txrx.c   |  6 ++-
 drivers/net/ethernet/intel/i40e/i40e_txrx.h   |  3 +-
 7 files changed, 87 insertions(+), 11 deletions(-)

-- 
2.47.1

