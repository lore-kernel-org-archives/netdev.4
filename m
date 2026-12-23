Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028716;
	b=XC+Jkneje7UUOCFYLgI62VPwOUaR+h074eeWyvBjHI9TxxGkuRKjl5NZzUeS16+7vvey
	 GmZOXO7gqrmr6wvsVjsbro+/heOUrrBCxlkngYf//uTQquM2ATCae7S+zwNDNV2FkZoeg
	 P7hdsjAFSrW2F9aSLkM/MA88JK1yEbiYwKsm8nT54cVZuMiARnqmrvIezUvbR837MfloM
	 WrzZZnoBVlj4wCqZDEfDijljT2w3je4Lqn0i7xfWatzbL/Dq8zaYwaGIr43AzUul+u6Z4
	 Ki7yh6aYSS7hhqtIXE/3MdPPEyOcQPArVEo6WC1EllWrH/yjvpIO64RKkjLUYYGlDyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028716;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N9tsGaYIV7dXNcJ4SeNmGW/y4bu9rTKjAfIbKV96Q5c=;
	b=HkCEAOnP0ywjKkcUfVSbOo2F3V92QlRiZtdXZDd+DY0FGyHeoKd2sEI7gdrL49tZcUKT
	 pNXazIBrX6RwuEt4XEh+v3LANh9qvsTBvzKf8IFV8YHwlVaVxqnWIlAuMoI3GmsCr6Y7W
	 ZOoICnL/vTgboI0LV60w5DGfWzWfLkGQNdcgzP3WSfHt2RCwBFojrrCAU9cvdPcESm8Vi
	 V8Nmx964AhXKLnyr+On8hmumck4ldnkAtyph3Wxbv2/+tOP2Sw7Mbqy1LMA5dXbceD/lP
	 X+FvVPPtwaD42bgb6k0qSa4U1Fyy2MjoYI9jeRvhBOjti0ZHL7eYxb/mMCFzpOCJVvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D5Il0xgk;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F914606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 12:25:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F914606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D5Il0xgk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798028716; x=1829564716;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=N9tsGaYIV7dXNcJ4SeNmGW/y4bu9rTKjAfIbKV96Q5c=;
  b=D5Il0xgkgmbPaFZbQD4JbtehpIvFFcJ2AnZUOlpUANzfkBLZXDAIhSxe
   fr5OPS+QteuKW5olkKNZYBYdpGJST16wwyCdn58x9Nwnxc8e3B8X32QsF
   kdtuXSkrmyHPdmj3Dh6dHBCtoZWTxpqULU6MvWZMZe2mEaYbC22cXEj3l
   fJd762ihPcNIQ4MvXSdGdkHysdFTcD9EtUxHG3GehpVSKtzUdWpOjDqHX
   TONkiNewiSOcrQJzl2ZvuY5VfQpT62sHjXp5gI2bqF7gjPFWR+x/23G/w
   mZ+WXq6E8ZFuVRSLG6rdd/NvCFcHj9zCU+3gvhacjuhq8T+vaHs9926GZ
   w==;
X-CSE-ConnectionGUID: cO6/dROgSG6+HrW7sfpNqQ==
X-CSE-MsgGUID: lMTAGVx9QGSEPDX+PGfL/g==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7161707"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7161707"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 04:25:15 -0800
X-CSE-ConnectionGUID: HhvoAsjASfiDmYX8wZodaw==
X-CSE-MsgGUID: dB4BNkpXS1a3WiW7i2YxbQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19303451"
Received: from irvmail002.ir.intel.com ([10.43.11.120])
  by fmviesa004.fm.intel.com with ESMTP; 23 Dec 2026 04:25:10 -0800
Received: from pkitszel-desk.tendawifi.com (unknown [10.245.244.158])
	by irvmail002.ir.intel.com (Postfix) with ESMTP id 4A3AC2FC43;
	Wed, 23 Dec 2026 12:25:08 +0000 (GMT)
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
To: netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	pabeni@redhat.com,
	Jiri Pirko <jiri@resnulli.us>,
	willemb@google.com
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Michal Schmidt <mschmidt@redhat.com>,
	edumazet@kernel.org,
	horms@kernel.org,
	davem@davemloft.net,
	Jonathan Corbet <corbet@lwn.net>,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	andrew+netdev@lunn.ch,
	jacob.e.keller@intel.com,
	jedrzej.jagielski@intel.com,
	anzaki@gmail.com,
	brett.creeley@amd.com,
	Petr Oros <poros@redhat.com>,
	Donald Hunter <donald.hunter@gmail.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>
Subject: [RFC net-next v9 00/13] devlink, iavf, ice: XLVF for iavf
Date: Wed, 23 Dec 2026 13:14:29 +0100
Message-ID: <20261223122453.121382-1-przemyslaw.kitszel@intel.com>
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

Also available here:
https://github.com/pkitszel/linux/tree/xlvf-v9

RFC to check the new way of exposing the VF resources, as Jakub
suggested on v8: on the VF devlink port, registered also in legacy
SR-IOV mode, instead of on a VF devlink instance nested in the PF one.

Considered, and why they fit worse than VF devlink ports in both modes:
 * Only in switchdev mode, where the VF ports already are: legacy SR-IOV
   is how iavf is mostly used, and switchdev changes how VF traffic is
   forwarded: it goes via the representors, until the admin offloads
   rules (bridge, OVS, tc). Users would have to change the forwarding
   model to get more queues on a VF, two unrelated things.
 * A devlink instance per VF, created by the PF driver (v3..v8): the PF
   driver does not own the VF PCI device, it is bound to iavf, vfio-pci
   or nothing, so devlink needed devlink_alloc_drv() to make the PF
   driver the owner anyway. And it put one more instance per VF into
   the topology, next to the port that already stands for the VF in
   switchdev mode.
 * sysfs files, like sriov_vf_msix_count: sysfs is generally less
   preferred for new networking uAPI than netlink, and the RFC in Feb
   2025 already went with devlink resources for the per-card LUT pools:
   https://lore.kernel.org/intel-wired-lan/20250219164410.35665-3-przemyslaw.kitszel@intel.com
   Also, a write to a sysfs file fails with an errno only, while ice
   refuses a size for several reasons (no free GLOBAL LUT, ADQ on, the
   user RSS table can't be folded), that devlink reports via extack.
   The LUT pools are per card, shared by all its PFs, so their size and
   use would need more files with no natural place, while devlink
   resources have size and occ. The PF LUT size would need yet another
   file, on the PF.
 * No knob, ice gives a VF a bigger LUT when it asks for more queues:
   there are 16 GLOBAL LUTs per card for all its PFs and VFs, and a VF
   can use the LUT of its PF only after the PF moves to a GLOBAL one.
   Which VFs get them, and whether a PF gives up its own, is a policy
   decision of the host admin, not of whichever VM asks first, and the
   queue count of a VF would depend on the order the VMs start in. As
   for the VF queues and MSI-X today, the admin sets the limits, the
   VF asks within them.
   Deriving the LUT from other config, like a PF switching to a smaller
   LUT on ethtool -L or a shorter RSS table, would take a GLOBAL LUT
   from the pool shared by all PFs as a side effect of a queue count
   change, and still leave open which VF gets the freed PF LUT.
   sriov_vf_msix_count can't express it either: MSI-X and queue counts
   are independent, and a VF has at most 65 MSI-X vectors.

Regular cover letter follows.
Section "Devlink changes" should be most interesting at the RFC stage.

The purpose of this series is to allow iavf to use more than 16 queue
pairs, in two modes: up to 64 and up to 256 queue pairs.

In order to support more queues for VF, we must give it a bigger RSS
table (GLOBAL LUT or PF LUT). There are 16 GLOBAL LUTs on E810, and one
PF LUT for every PF on given card. Both kinds could be (re)assigned to
a VF, while a PF must hold at least one of them at any given moment.
GLOBAL LUT allows VF to use up to 64 queues, PF LUT lets it use up to
256 queues.

RSS LUTs are exposed to the user for assignment via devlink resources
API, which I have extended to make it possible.

This series is based on fixes from Linkui Xiao, not included here:
VF ports are created and destroyed next to the representor attach and
detach, outside of vf->cfg_lock, also on the ice_start_vfs() error path.
They are 1/3 and 2/3 of his iwl-net v3, the branch above has them:
https://lore.kernel.org/intel-wired-lan/20261008125754.3520773-1-xiaolinkui@126.com

Devlink changes:
1. Add a configuration mode (cmode) to resources, reusing the values
   of enum devlink_param_cmode. Existing resources are "driverinit": a
   size set by the user is staged as size_new until the next reload.
   The driver applies the size of a "runtime" resource right away, via
   .size_set() of struct devlink_resource_ops, or fails it with nothing
   changed, and reports the size via .size_get(); occ is the current
   use, as before. The size is user config, the driver keeps it across
   device resets. Port resources can be runtime too, set with the port
   index. Device resources and runtime port resources report their
   cmode. ice RSS LUTs are exposed that way. The first take on it was
   an RFC in Feb 2025, link in the patch.
2. Add a type_optional port attribute, so a port with no netdev does
   not trigger the "type not set" warning. ice uses it for VF ports in
   legacy mode, where there is no representor, and the VF netdev, if
   any, belongs to the VF driver.

iproute2 doesn't print the resource cmode, nor sets port resources yet.
I will send the changes for both once this series is merged.

There are also patches for Admin Queue extension, GLOBAL RSS LUT
alloc/free, and two rather big "new opcodes" patches, by Ahmed (iavf)
and Brett (ice).

Finally there is a patch that registers the devlink port of each VF in
both eswitch modes and puts the VF resources on it, combined with all
the glue code to make actual use of the whole series and accept the
larger number of queues for VF. This (the last) patch contains usage
examples.

Each PF and each VF port has one "rss_lut" resource, the size of the
RSS LUT it uses, in entries: 64 (VSI LUT, VF only), 512 (GLOBAL LUT), or
2048 (PF LUT). The "whole device" instance reports how many LUTs of each
kind the device has (size), and how many of them are in use (occ),
read-only. On a card with 8 PFs:
$ devlink resource show devlink_index/11
devlink_index/11:
  name rss_lut_512 size 16 occ 0 unit entry dpipe_tables none
  name rss_lut_2048 size 8 occ 8 unit entry dpipe_tables none
$ sudo devlink resource set pci/0000:18:00.0 path rss_lut size 512
$ devlink resource show pci/0000:18:00.0
pci/0000:18:00.0:
  name rss_lut size 512 unit entry size_min 512 size_max 2048 size_gran 512 dpipe_tables none

The RSS indirection table set by the user is kept on a LUT change, and
on reset: ethtool_rxfh_indir_resize() repeats it to fill a bigger LUT,
and folds it into a smaller one. ice rejects a PF LUT change when the
table can't be folded into the new LUT, or uses queues that the new LUT
can't spread traffic to. iavf drops the table only when it can't be
folded, or uses queues the VF no longer has.

Fix of a pre-existing issue that this series would make worse, sent
separately: "ice: fix devlink rate tree teardown from DCB/mqprio", a UAF
and a lock inversion in ice_tear_down_devlink_rate_tree():
https://lore.kernel.org/netdev/20261210104933.232032-1-przemyslaw.kitszel@intel.com
Today the deadlock is reachable only in switchdev mode, with this series
in legacy mode too, as the VF devlink ports are created and destroyed
with the PF devlink lock taken under the VF table lock. Both series
apply on net-next on their own, in any order, and can be merged
independently.

Things AI reports but I don't want to change:
 * hardening against a malicious or buggy FW: we have to trust the FW
 * hardening of the VF against a malicious or buggy PF: likewise, VF has
   to trust its PF
 * iavf: ethtool -L max is the PF RSS region in LARGE mode, so iavf
   asks only for queues that RSS can spread traffic to; ice never
   grants a VF request for more queues than its RSS region, only the
   admin can give a VF more, via sriov_vf_msix_count
 * non-atomic updates of iavf adapter->flags: pre-existing pattern in
   the whole driver, out of scope of this series


v9:
 * VF resources on VF devlink ports, registered also in legacy mode,
   instead of on VF devlink instances nested in the PF one (Jakub);
   "devlink: add devlink_alloc_drv()" dropped, new patch "devlink: let
   drivers register ports without a netdev" instead
 * devlink: struct devlink_resource_ops, priv as the first argument of
   the callbacks (Jakub); runtime port resources
 * ice: keep the RSS LUT size set by the user across resets, warn if it
   can't be restored (Jakub)
 * based on Linkui's "ice: attach and detach VF representors outside
   of vf->cfg_lock" and "ice: detach the VF representor when
   ice_start_vfs() fails"
 * the cover letter lists the approaches considered (Jakub)

Previous versions (the v8 cover letter has the v8 changelog, the v7 one
has the v7 changelog, the v6 one has the v2..v6 changelogs):
v8: https://lore.kernel.org/netdev/20261211215053.87951-1-przemyslaw.kitszel@intel.com
v7: https://lore.kernel.org/netdev/20261121230123.316391-1-przemyslaw.kitszel@intel.com
v6: https://lore.kernel.org/netdev/20261117094913.100756-1-przemyslaw.kitszel@intel.com
v5: https://lore.kernel.org/netdev/20261110141534.95614-1-przemyslaw.kitszel@intel.com
v4: https://lore.kernel.org/netdev/20261103141646.303620-1-przemyslaw.kitszel@intel.com
v3: https://lore.kernel.org/netdev/20261015185454.6332-1-przemyslaw.kitszel@intel.com
v2: https://lore.kernel.org/netdev/20261009121433.30347-1-przemyslaw.kitszel@intel.com
v1: https://lore.kernel.org/netdev/20260508124208.11622-1-przemyslaw.kitszel@intel.com


Ahmed Zaki (1):
  iavf: use new opcodes to request more than 16 queues

Brett Creeley (2):
  ice: add VF queue ena/dis helper functions
  ice: introduce handling of virtchnl LARGE VF opcodes

Przemek Kitszel (10):
  ice: add Global RSS LUT alloc and free, set LUT type in VSI ctx
  ice: rename ICE_MAX_RSS_QS_PER_VF to ICE_MAX_QS_PER_VF_VCV1
  ice: bump to 256qs for VF
  iavf: extend iavf_configure_queues() to support more queues
  iavf: temporary rename of IAVF_MAX_REQ_QUEUES to
    IAVF_MAX_REQ_QUEUES_VCV1
  iavf: increase max number of queues to 256
  devlink: add cmode to resources
  ice: represent RSS LUTs as devlink resources
  devlink: let drivers register ports without a netdev
  ice: support up to 256 VF queues

 Documentation/netlink/specs/devlink.yaml      |  14 +-
 .../networking/devlink/devlink-resource.rst   |  18 +
 Documentation/networking/devlink/ice.rst      |  88 ++
 drivers/net/ethernet/intel/ice/Makefile       |   1 +
 drivers/net/ethernet/intel/iavf/iavf.h        |  35 +-
 .../net/ethernet/intel/iavf/iavf_register.h   |   2 +
 .../net/ethernet/intel/ice/devlink/resource.h |  30 +
 drivers/net/ethernet/intel/ice/ice.h          |  11 +-
 drivers/net/ethernet/intel/ice/ice_adapter.h  |  29 +
 .../net/ethernet/intel/ice/ice_adminq_cmd.h   |   1 +
 drivers/net/ethernet/intel/ice/ice_common.h   |   1 +
 drivers/net/ethernet/intel/ice/ice_irq.h      |   2 +-
 drivers/net/ethernet/intel/ice/ice_lag.h      |   2 +-
 drivers/net/ethernet/intel/ice/ice_lib.h      |   3 +
 drivers/net/ethernet/intel/ice/ice_switch.h   |   2 +
 drivers/net/ethernet/intel/ice/ice_vf_lib.h   |  26 +-
 .../ethernet/intel/ice/ice_vf_lib_private.h   |   1 +
 drivers/net/ethernet/intel/ice/virt/queues.h  |   3 +
 drivers/net/ethernet/intel/ice/virt/rss.h     |   1 +
 .../net/ethernet/intel/ice/virt/virtchnl.h    |   4 +
 include/linux/net/intel/virtchnl.h            | 129 ++-
 include/net/devlink.h                         |  24 +-
 include/uapi/linux/devlink.h                  |   2 +
 .../net/ethernet/intel/iavf/iavf_ethtool.c    |  61 +-
 drivers/net/ethernet/intel/iavf/iavf_main.c   | 220 ++++-
 .../net/ethernet/intel/iavf/iavf_virtchnl.c   | 306 ++++++-
 .../net/ethernet/intel/ice/devlink/devlink.c  |   2 +
 drivers/net/ethernet/intel/ice/devlink/port.c |  22 +-
 .../net/ethernet/intel/ice/devlink/resource.c | 812 ++++++++++++++++++
 drivers/net/ethernet/intel/ice/ice_adapter.c  |  19 +-
 drivers/net/ethernet/intel/ice/ice_base.c     |  19 +-
 drivers/net/ethernet/intel/ice/ice_common.c   |   5 +-
 drivers/net/ethernet/intel/ice/ice_irq.c      |   6 +-
 drivers/net/ethernet/intel/ice/ice_lag.c      |  59 +-
 drivers/net/ethernet/intel/ice/ice_lib.c      |  99 ++-
 drivers/net/ethernet/intel/ice/ice_main.c     |  59 +-
 drivers/net/ethernet/intel/ice/ice_repr.c     |  10 +-
 drivers/net/ethernet/intel/ice/ice_sriov.c    |  66 +-
 drivers/net/ethernet/intel/ice/ice_switch.c   |  41 +
 drivers/net/ethernet/intel/ice/ice_vf_lib.c   | 101 ++-
 .../net/ethernet/intel/ice/virt/allowlist.c   |   8 +
 drivers/net/ethernet/intel/ice/virt/queues.c  | 549 ++++++++++--
 drivers/net/ethernet/intel/ice/virt/rss.c     |  54 +-
 .../net/ethernet/intel/ice/virt/virtchnl.c    |  36 +
 net/devlink/netlink_gen.c                     |   3 +-
 net/devlink/port.c                            |   2 +
 net/devlink/resource.c                        | 138 ++-
 47 files changed, 2921 insertions(+), 205 deletions(-)
 create mode 100644 drivers/net/ethernet/intel/ice/devlink/resource.h
 create mode 100644 drivers/net/ethernet/intel/ice/devlink/resource.c

-- 
2.51.1

