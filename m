Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302983;
	b=wz0w5KF8AvAk07e0UNr9wn27XNappEPS1bkecgf0/9XVnNjKtQXs8VwnxjVKt5I+Kxid
	 Jbzjtu/K6t4Xk+UkgeQmZgRhxsY0AX8sfUZrUXn5Q44rggIAmICK9gF85ukXUlrRWdxum
	 s7NxgeRWavzmJoMNhxoJ7VjW4Lf4HIQQ+3RKCe/aDYrVdNXVbDIIixl0SAyQcopKqVBru
	 waNTXYfng6sarAPONLYqd6vionq7F7ee4svdGl4BCAPzc1siiv3+z9wRNFpvUdGnDJQh2
	 Uii1al8ol8Ir2NKoaAp4nawpdhasPkNx8FzUEe9l2NK0r9WCizQsu/vTkV0DxOS/b5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302983;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=sXpjXll7Kms8nX9haGy7UB97FIoFCeWKpBL0yCSON/0=;
	b=MFDOc+beenPaF8b8HN8HndIKy+pZ8JCbj1g57TyL6hBDTiu23oZ7rHZ+QBXhpCIKWfXP
	 WUvEi0T1+3LQlnnqLjCmAPYc0RJocDUGVZs1d/BeRN6yT7navt67sjECwd81IHWcm/hBt
	 JevJs5UIwaFI+v3VleSyEIsgu67ZodhMJrD1h7J5/1GBWsI8xF0YIZeKwIyi93psng78k
	 vxQ3o3wPbmJ/UORhuwyTBRNq1cKjeejAEn5CAEv4j0XyFFph2kaPaZX+lDA3FdWLdshvf
	 MmxGAB7jL5GKYKgj/nvksgD0x65jX7kukm9H70kcOQhY5FjN/7A5Uypb069l4WPkflQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XeRBwGXQ;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C6D260A2617
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 13:03:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C6D260A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XeRBwGXQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796302984; x=1827838984;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=sXpjXll7Kms8nX9haGy7UB97FIoFCeWKpBL0yCSON/0=;
  b=XeRBwGXQYbMTesD9IONtE2v8UW5kHVz/ahNZBJrdxUCBrrnhWBJBwzNd
   EKJDkYjdaT5FkDLUF3cr81fee/OflkviXIvQrtU5uzpYOFjd5zaybQUFm
   D/+nyyBHp0uaCx33z1K/o7k2QObSS+dajrzL1tx51fYusPlx0BUFfujXw
   lMgyilfdprw4bQYvCqjCw1QBOiuR8OgarpH+jisF6CHx++jSEKKhn+rZg
   66rLTof14Ih73TFh002rhgf7wYG07Lih5Y4/AN5Iesfm5tWJLNpMZ71u3
   3LHGXf41uYWZEsrcPBML0dlnGb2Pn4pHoMtqZTW/wrHSDeHkTUeC34g4m
   A==;
X-CSE-ConnectionGUID: HX5Jp5FJQ66wiogVR6INZg==
X-CSE-MsgGUID: R4Gc567pTOKefAl3IVtdaw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5366868"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5366868"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 05:03:03 -0800
X-CSE-ConnectionGUID: yeAf0mH0TnGyNlrWx2NEDQ==
X-CSE-MsgGUID: RMKX3nk0TM+KlbaeJkmrlg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14195726"
Received: from os-delivery.igk.intel.com ([10.102.18.218])
  by orviesa009.jf.intel.com with ESMTP; 03 Dec 2026 05:03:02 -0800
From: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
To: netdev@vger.kernel.org
Cc: anthony.l.nguyen@intel.com,
	kuba@kernel.org,
	jhs@mojatatu.com,
	jiri@resnulli.us,
	edumazet@google.com,
	Jedrzej Jagielski <jedrzej.jagielski@intel.com>
Subject: [PATCH net v4 0/5] net/sched: u32_change() fixes
Date: Thu,  3 Dec 2026 13:40:51 +0100
Message-Id: <20261203124056.547555-1-jedrzej.jagielski@intel.com>
X-Mailer: git-send-email 2.31.1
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

Hi,

This series fixes four bugs in cls_u32's u32_change() function:

Since commit 695176bfe5de ("net_sched: refactor TC action init API")
u32_change() passes TCA_ACT_FLAGS_* instead of the u32 classifier flags
to u32_replace_hw_knode(), so skip_sw is ignored when offloading u32
knodes: tc_setup_cb_add() runs with err_stop == false, driver errors
are swallowed and a skip_sw filter that cannot be offloaded is reported
as successfully installed, while it matches neither in SW nor in HW.

Patch 4 fixes that. Doing so makes the error paths of
u32_replace_hw_knode() in u32_change() reachable again. They have been
dead code since 695176bfe5de and contain bugs, which patches 1-3 fix
first:

Patch 1 drops the n->ht_down reference at errunbind, which leaked the
linked hash table when offloading a new knode with TCA_U32_LINK failed.

Patch 2 removes a refcount_inc() in the replace error path, which
"undid" a decrement already balanced by u32_init_knode() and leaked a
reference on the old linked hash table.

Patch 3 stops the rollback from sending TC_CLSU32_DELETE_KNODE on a
failed replace. The new knode shares its handle with the still
installed old one, so the rollback removed the old HW rule. It also
documents the trade-off for blocks with multiple offload callbacks
and hints userspace via extack that HW rollback was skipped.

Patch 5 adds a tdc test checking that a skip_sw u32 filter is rejected
on a device without offload support.

Note that with patch 4, skip_sw add/replace commands which cannot be
offloaded now fail with -EOPNOTSUPP/-EINVAL instead of silently
succeeding.

v2:
- add fixes for 2 preexisting issues uncovered by the initial fix
v3:
- reorder: fixes first, skip_sw fix after them, so no bisect point
- add 'don't remove old HW rule on failed knode replace' fix
- add selftest
- alter cover letter content
v4:
- rephrase exack msg

Jedrzej Jagielski (5):
  net/sched: cls_u32: fix linked hash table refcount leak
  net/sched: cls_u32: remove erroneous refcount_inc()
  net/sched: cls_u32: don't remove old HW rule on failed knode replace
  net/sched: cls_u32: feed u32_replace_hw_knode() with correct set of
    flags
  selftests: tc-testing: add u32 skip_sw test

 net/sched/cls_u32.c                           | 26 +++++++++----------
 .../tc-testing/tc-tests/filters/u32.json      | 22 ++++++++++++++++
 2 files changed, 35 insertions(+), 13 deletions(-)

-- 
2.31.1

