Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038622;
	b=fAmn/wTrYvRIvezRt2VlJgAw4urXiwVIeroMwbE2OeP3u7/RXVgwhxZA+2Er9jcAZlJK
	 X3WXtqfsGFX84eXy61VyhzRHXFsHtz5fNkNwH1x9QpxIdiZEm77mnPd5f4rYYDwvvMkfT
	 +vAVd/D/J2BJdaEp+Hk1eoC20BbXuLPdjMrPkqj1ViqYqStxd0bXhVz3O6+PpBzw0TZjc
	 mOxj3VwW+aUw+yBHlDIhJ0ORilSyNMJaZhHFvJ0V8n/QhCgTfH/WNfcSkAbMfoK7SPuOQ
	 8fum0KzeFsTHBaE2crTcq1AGxUNOANnDyYYKgxl6a7dXpG+NgIcI3aotLwgJoyZS7mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038622;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zsdYTXMHYWa8KDqh6yZTYpWNJIP4TuExjIp1f9Zc6Ns=;
	b=sieJnckPfRG4Xc2Sh/GPklATA9HUvBMkY58ExsFq1GpsWVP2G4MSXIpd6VJ2GUDizusb
	 2AJcwK3Is4llJnyAl7793rlPKKRtm119kJLK7az4LlB50XgNp9QFlHFAkADZT2SUT+/p0
	 DpIn9qMISufthmbP/LFxqgTOmb5iHdXookpDLinApFWW94xuclIlHuK7E2Hn0yIEV25CS
	 HemFOT3zEZZ3Ma3M4F4qnkLlaxaxAyHpmVdRqPWGLJPkKhGJAV+rm8mzazdYJjPvqdHOp
	 cVYmf0JiOyt8m2IAk/ZgUfEsi+cudZ4Uv/3e/o1Q/81pfKhyoDliZ/Naeo31U3C289Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Kmm/fzAx";
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D894606A33B
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:37:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D894606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Kmm/fzAx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796038622; x=1827574622;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=zsdYTXMHYWa8KDqh6yZTYpWNJIP4TuExjIp1f9Zc6Ns=;
  b=Kmm/fzAxGCLqQHKGDXtpMDRt9jOMrv1MASVdPu0wi1vlmvR+YcRSEgIZ
   99drqnLBZzmc6NT0eB+S0PrpBcX3XrMxqwJvN6DZth4C+/o1WtEnIzclE
   SzM0CE3isb/3NonQ0a26Fwpd+PCCOT9frmiONq8If+NBD0a0QqFvnz0tL
   QSsz9vUuVejIld3lxTYs60Mr5hkJfnnZoMOmzsx4GLDG8daZBvJsvnJtb
   ZD6IrXdeTHHtjey3pZm5Q7sUaYB5qwEY9uUK1QJCmFCgWBcTOg1+ksEPD
   toL15Q9vV0oU0loZsWkxCW8jqHICSC/UptLEqwMihYuKQoifOupd94rvO
   w==;
X-CSE-ConnectionGUID: tre9ZrWKTK+ZAu9NnwnegQ==
X-CSE-MsgGUID: uizrRthjTvCea3I3+Vq9jQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4713894"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4713894"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 03:37:01 -0800
X-CSE-ConnectionGUID: v1hb9DTwQUuo9KOku+Xo2A==
X-CSE-MsgGUID: WDKWrE75R7OhA5b9Vsqyqg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="13225431"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa008.fm.intel.com with ESMTP; 30 Nov 2026 03:36:59 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 9D36498; Mon, 30 Nov 2026 12:36:57 +0100 (CET)
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: netdev@vger.kernel.org
Cc: Yehezkel Bernat <YehezkelShB@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Mika Westerberg <westeri@kernel.org>
Subject: [PATCH v3 0/4] net: thunderbolt: Various fixes
Date: Mon, 30 Nov 2026 12:36:53 +0100
Message-ID: <20261130113657.3440005-1-mika.westerberg@linux.intel.com>
X-Mailer: git-send-email 2.50.1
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

Hi all,

This series fixes various issues. Tree of them was pointed out by Sashiko
during code review, one was found during development of those fixes.

The previous versions of the series can be found:

  v2: https://lore.kernel.org/netdev/20261116142613.876208-1-mika.westerberg@linux.intel.com/
  v1: https://lore.kernel.org/netdev/20261103125621.1111198-1-mika.westerberg@linux.intel.com/

Changes from v2:

  - Release partially completed skb also on the error path.
  - New patch fixing race condition between tbnet_tear_down() and
    tbnet_connected_work().

Changes from v1:

  - Prevent unintended refilling the Rx ring if poll triggers during
    tear down.
  - Keep polling if we fail to allocate new Rx descriptors to avoid
    permanent stop.
  - New patch that releases partially completed skb.

Mika Westerberg (Intel) (4):
  net: thunderbolt: Fix race condition when the link is torn down
  net: thunderbolt: Stop queueing Rx buffers if allocation fails
  net: thunderbolt: Prevent Tx descriptor leak in tbnet_start_xmit()
  net: thunderbolt: Free partially completed skb when the link is torn down

 drivers/net/thunderbolt/main.c | 108 ++++++++++++++++++++++++---------
 1 file changed, 79 insertions(+), 29 deletions(-)

-- 
2.50.1

