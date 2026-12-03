Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796257379;
	b=o21Fn/Is3+I9Fq888762Hx/32ZyvUO83ywGxg8ILNsDpvawv6qw5qAv2WSw63a52FNmN
	 /FMGArlOeJn5txBUZsrCWqE89lZevWcyZ1rPn8Ci6wdB4IyUrzrLCfDYXVOHmKv+46lCs
	 cOLAXIqzS3eIXIOrbvuutJKmXg7exMHAgUoJJsr6b2aJTFjCpTKrBGwxKJ43Xwt8q1KuT
	 MnBOxWgsmSVeZlljCeTlQGBPfPjDeK/DD2PRUrEcnAwxWAr9vivjIYZ7poFiG6g81nKbq
	 FfO5Che18SBhFcmWbo+KsRw/lx4bAfGoEOlWrpjvSLJK0Lv5hl0iyjWVpnwL0xmZqQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796257379;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=cDLi/ohy754WydMesSUChVq/HjJsYInNQWBrcgDKX+Y=;
	b=kGaCj+k9OjreVKtyMHR/Rdp/RfYPrLTFidSmslZjEp8LAX4fLqDirhMPezM5TGCcMu+j
	 J0FIY24k9LGLzlMa5tvjdU8yGYuaXD6auZuqBbd9mhJv5zt0JHbHBx25Sfu7cc27VUfwd
	 i2n9RB8TpWY5YBzuTV7xPmfp0C3Sy0so4Hh/kvylQTO8kGvie7ghTwvv81qw8QxquwCdE
	 V5O7KCz7cPxNVgZYWrlnapKbPmMzn09/+3pae+97xr5MeNu1BoAle2kJ3F7TT5uwNgM2o
	 aJz0x4pO/vwKefOYsvJ2meDjTiCFo7Ykr48VuS5du200szFcQF7QK1/b6ehtfycVwsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gH6TQDLf;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9386606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 00:22:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9386606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gH6TQDLf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796257379; x=1827793379;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=cDLi/ohy754WydMesSUChVq/HjJsYInNQWBrcgDKX+Y=;
  b=gH6TQDLfgOR4b3BK/uALLLY7SG0OifnH1xxliUeEvPLJzqQJS5ZNl4qH
   w4a3098tMx5djv6GS9P1DNrbRz9c13RbvOEwVSaATkl6rSWkiJMYgJCpF
   UQ1BNvjoFAyTgRh5ZZyUop7c/s+Tg8s+7dclXwLRv7NRVbcsNFhf7Nu8A
   Hl0nq9z8nMoQu8NKuv6heL2SNuRczKBl5fYYxawjAoBYAwUdqIX6ER3pm
   Qz66aochNP9J1oWdCmxXu+BbiUkOtwvTFfy8nXOyI8gKrwGB2RCw7cpE7
   FFoGFScWHzlrLKo35QfgIYxO/AVjciPchKzu85e6f6E52pNq+EMon0FSq
   w==;
X-CSE-ConnectionGUID: bRvfqNCnTmeo91MV5Eb/Jg==
X-CSE-MsgGUID: wyF7D6/0RRabsbv9yIgQKA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5110457"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5110457"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 16:22:58 -0800
X-CSE-ConnectionGUID: A2oCrB2/Qtmn1+b2c3kC1A==
X-CSE-MsgGUID: n63yR7pNQ6aLEo3YgoGfHg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13481378"
Received: from anguy11-upstream.jf.intel.com ([10.166.9.133])
  by orviesa005.jf.intel.com with ESMTP; 02 Dec 2026 16:22:58 -0800
From: Tony Nguyen <anthony.l.nguyen@intel.com>
To: davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	andrew+netdev@lunn.ch,
	willemb@google.com,
	netdev@vger.kernel.org
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	arkadiusz.kubalewski@intel.com,
	poros@redhat.com,
	david.m.ertman@intel.com,
	marcin.szycik@intel.com,
	przemyslaw.kitszel@intel.com
Subject: [PATCH net-next 0/4][pull request] Intel Wired LAN Driver Updates 2026-12-02 (ice)
Date: Wed,  2 Dec 2026 16:22:42 -0800
Message-ID: <20261203002248.348492-1-anthony.l.nguyen@intel.com>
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

Arkadiusz Kubalewski adds support for an unmanaged DPLL interface on
E830 devices. Enabling users to check the DPLL lock status and obtain
relevant configuration information through the DPLL netlink, even though
the physical DPLL settings are hard coded within the hardware.

Petr Oros improves generic DPLL pin descriptions using firmware provided
classifications to assign unique, correctly typed labels.

Dave Ertman corrects the driver's reporting of maximum traffic classes
when it is 8.

Marcin Szycik reduces an excessive memory allocation to a smaller one.

The following are changes since commit c63b67b946fcd4efb24439f70ee081dfa485dc40:
  tools: ynl: reject missing regen path argument
and are available in the git repository at:
  git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/next-queue 100GbE

Arkadiusz Kubalewski (1):
  ice: add support for unmanaged DPLL on E830 NIC

Dave Ertman (1):
  ice: translate FW to SW for max num TCs encoding

Marcin Szycik (1):
  ice: remove excessive memory allocation in ice_create_lag_recipe()

Petr Oros (1):
  ice: describe generic DPLL pins from firmware pin classification

 .../device_drivers/ethernet/intel/ice.rst     |  80 +++
 .../net/ethernet/intel/ice/devlink/health.c   |  14 +-
 .../net/ethernet/intel/ice/ice_adminq_cmd.h   |  12 +
 drivers/net/ethernet/intel/ice/ice_common.c   | 182 +++++++
 drivers/net/ethernet/intel/ice/ice_common.h   |   6 +
 drivers/net/ethernet/intel/ice/ice_dcb.c      |   2 +
 drivers/net/ethernet/intel/ice/ice_dcb.h      |   3 +
 drivers/net/ethernet/intel/ice/ice_dpll.c     | 511 ++++++++++++++++--
 drivers/net/ethernet/intel/ice/ice_dpll.h     |  26 +
 drivers/net/ethernet/intel/ice/ice_lag.c      |   4 +-
 drivers/net/ethernet/intel/ice/ice_main.c     |  19 +-
 drivers/net/ethernet/intel/ice/ice_ptp_hw.c   |  65 +++
 drivers/net/ethernet/intel/ice/ice_ptp_hw.h   |   2 +
 13 files changed, 877 insertions(+), 49 deletions(-)

-- 
2.47.1

