Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796259051;
	b=TWBhHr6mjfL/csOTfiDnKCilbpyS5OQvvipjz7E53d76dyUwJAr9ZGPoksDlPq/oqg6O
	 d9lR3ae8lRBcpctOwAd4j06ZlpTZUv14CC4SlDgDOmUlJJ+PiQegB9T1usBVrjV9UYlhN
	 pskKazIZOTFuo7HEmyGdSaoXnOoaIXrS6s7xMYJvdauLKK7sJKmFSYzEWRplDpFvzunzh
	 wRZYiiYGuj3HeLdjQ4ds9rfRY8kF0kzH4g2d4mwLUUSPao3mEdVObYFYtiPwsPeHog7RP
	 rT/QS3dXwnJ6lRwW2Tko1YezKZpZ0nze+sHJkRX7AnmiJyaGjZ1lMer2JONoKQ8nQiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796259051;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OE2bN87VUQhbPUGl5YsobYuhRoX7kD5x1FqWSsY4+Ug=;
	b=ZNn9bpDQXNOYuWy5yO9yxVypp7WMdliGZTkTGxKmZ37qpx7pf3Ajxes/t7sOzs25fjKd
	 16YOoLrexltrVqziHwI4ZOMa59FGolFNBx8OMHUimqNN2mKP4JNSLsL2lia6xQUpnDh+i
	 GRQ+iaz8P+tcbWpsGtLR8ULDFif/D/fYsPC6Pl9gAJW+o1vjYd/C6J+qEYxC4StPD7C/Z
	 VF8YCrBJ38wveA/uXNcCrJcAaYHyxzAZTNEwQ1ZGgp0XD5/3oI9sLL+DTGlyjPYPtjGY5
	 zZhHLF320HldWWdh9R3SqC6DPV0IiYDozAmnCGb9shZPjh7lTwuLbaEckU3R5w6PGNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=coZxEY14;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E4B3606A336
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 00:50:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E4B3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=coZxEY14
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796259051; x=1827795051;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=OE2bN87VUQhbPUGl5YsobYuhRoX7kD5x1FqWSsY4+Ug=;
  b=coZxEY14NQXvB5KNo1CKg4zKgx9Usx0K0h11Pkj1mM7iNffRFVs4lLvx
   1Xxj9h4PqdBaJYXiODfMnDelqo06HGrr+k959h2JVnAHyZ6mYarBemop+
   kuCzr/+XpqMUWafW5b/zCVfnOpgOHEJJ6s4W/GM2eeL/QjBQfvxoJPicr
   HTBW9YgIFffu8ZD398weP6QjwM3aEfG/6efiKk69PKsjnBJyjklLZJor5
   DazO2r6xnovcvsKNVq6Su5101+mVpAC/SsUnmfa67cIeuzbURwYO4rBS8
   4ZU2hB/SyG8Ma8Ds1QbC1jWXpSPvJj1rhYtGb7M5MITH7fxUgrAq0/0Yc
   Q==;
X-CSE-ConnectionGUID: Cq9fDXwsQmG03tgRLsIveA==
X-CSE-MsgGUID: wKHDEdXiR4KO9quPZmffiA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5206720"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5206720"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 16:50:51 -0800
X-CSE-ConnectionGUID: bamLIxAiSzawsIsZlOA0tQ==
X-CSE-MsgGUID: 3SkHyMMxS2egH606lKec/A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="14191984"
Received: from anguy11-upstream.jf.intel.com ([10.166.9.133])
  by fmviesa001.fm.intel.com with ESMTP; 02 Dec 2026 16:50:50 -0800
From: Tony Nguyen <anthony.l.nguyen@intel.com>
To: davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	andrew+netdev@lunn.ch,
	willemb@google.com,
	netdev@vger.kernel.org
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	dima.ruinskiy@intel.com,
	paweldembicki@gmail.com,
	pavankumaryalagada@gmail.com
Subject: [PATCH net-next 0/4][pull request] Intel Wired LAN Driver Updates 2026-12-02 (igc, igb, e100)
Date: Wed,  2 Dec 2026 16:50:35 -0800
Message-ID: <20261203005042.348952-1-anthony.l.nguyen@intel.com>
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

Dima Ruinskiy adds support for setting of ACPI-based MAC passthrough for
I225/I226 controllers on igc.

Pawel Dembicki adds detection, and handling, of M88E1112 100BASE-FX SGMII
mode as well as reading SFP module EEPROM data through the SFP I2C
interface for igb.

Yalagada Pavan Kumar prevents invalid EEPROM address lengths in the
e100 driver.

The following are changes since commit c63b67b946fcd4efb24439f70ee081dfa485dc40:
  tools: ynl: reject missing regen path argument
and are available in the git repository at:
  git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/next-queue 1GbE

Dima Ruinskiy (1):
  igc: Support ACPI-based MAC passthrough

Pawel Dembicki (2):
  igb: detect M88E1112 100BASE-FX SGMII mode
  igb: read SFP module EEPROM through igb_read_sfp_data_byte

Yalagada Pavan Kumar (1):
  e100: prevent shift-out-of-bounds in EEPROM access

 drivers/net/ethernet/intel/e100.c             | 29 +++++++-
 drivers/net/ethernet/intel/igb/e1000_82575.c  | 12 +++-
 .../net/ethernet/intel/igb/e1000_defines.h    |  1 +
 drivers/net/ethernet/intel/igb/igb_ethtool.c  | 39 ++++-------
 drivers/net/ethernet/intel/igc/igc_main.c     | 70 +++++++++++++++++++
 5 files changed, 120 insertions(+), 31 deletions(-)

-- 
2.47.1

