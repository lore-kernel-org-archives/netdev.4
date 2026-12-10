Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942227;
	b=RgF+5VzStJ39y2HH5yBDALO0xhOL5hoArcnorgmRHYBqvNyeNwgssSJNRiaDIhWH04Z6
	 Os2MRu3xBJ6zTlQFeQr8JcRQBRRsUlDPIBZaNRy6x4E6FApdWGN/d3qwl9QGSMOe+VDlx
	 xzbxzkjLmTQA133qoUcR1Q6Nsdfm2YabTK3ZrPUWZ+evGElB5RvR5A7howkRR6UgtTzz/
	 +uwbgwjoACn4+bSht6MVdD3JGf3KbOTbvxkgJ9ZeZgPENqaFIBWP+2+GnvDM4C4jUcQk4
	 ojch7G2QOGmnBQpiiZyLscLwlTL/2xHSGLtuafjVlD6Te1WJWFUl04PXZaLQfMLcsdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942227;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jsk8rawESdAAhIqQsXtoT4sz7uBb03KjATBmsrCI1l8=;
	b=10Nqqa6Gg/EnhDxsQkbR2eDJDmwaf391FQBcn4Xn3EmQiCpAKE3BmmldlZKg8gDbCDcA
	 6TbLwNH6dF8OeYnl5mKc6AP5CdhGirCs41+7cnBlu8cJJsOFH+WNGdwfnATWbyl135MNs
	 XeyycUQXs7ojXLs0eIRSYh3qRxG1LFz4QWEIedrlyR3qOg90BAPYQdBi6XA1Mmgytfuvu
	 RZ1NGN0VcA8zlMOfNsEIrwKf3FbLZsvqmRxBKjva6B5xeGlrJwg/qvkcxioLw8eQnBlZx
	 kZA6wCdpt+E23j+etBfOJgcJM84AVKXibPgwXC7oi8BtmytDpI3Hx6DvlMn67RiZe9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DPWtoXkj;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC33B606A330
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 22:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC33B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DPWtoXkj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796942227; x=1828478227;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=jsk8rawESdAAhIqQsXtoT4sz7uBb03KjATBmsrCI1l8=;
  b=DPWtoXkjkJagHtCGm1d/BMOPp51rySknnOnOksZHZw4i1JxSr4Of4sus
   Lz1vdEKO8hf4QfTfvv5S/ctLAy8cAprF375w3Z0jWUPLPObxddbWkgyeS
   Y+7bFHWRvVP4Jc/YRiCZLuVhCi+Qp11MMscCbrhPWAFWpnXnVS01u8Gat
   c+cLZjKJNMmqsJjKzT/f8DkB36htAPgyWZr01iOPUPCbK50WtOaiGyOdW
   f1ox/wCH83XUKD+uWcbXkkGHz/FU0bX+tTwzuhpVYbcah+6RoSXcruc0C
   w4vm75kuDhTLrSzYKx3zDLGrrIHAgzK7qpHp97P4Pnr2IDhKYmAweFq/C
   g==;
X-CSE-ConnectionGUID: fHwUzcf2Qa6AaQ0EEpCtnQ==
X-CSE-MsgGUID: 5BMyGazgSnyRNM/7xBGsRg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5945649"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5945649"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 14:37:05 -0800
X-CSE-ConnectionGUID: fFNBnp1dTNy+r5g3V+68ig==
X-CSE-MsgGUID: dfpWsdeFQuKgA5EjhsC8Hg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15817231"
Received: from anguy11-upstream.jf.intel.com ([10.166.9.133])
  by fmviesa007.fm.intel.com with ESMTP; 10 Dec 2026 14:37:04 -0800
From: Tony Nguyen <anthony.l.nguyen@intel.com>
To: davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	andrew+netdev@lunn.ch,
	willemb@google.com,
	netdev@vger.kernel.org
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	przemyslaw.kitszel@intel.com,
	jacob.e.keller@intel.com,
	emil.s.tantilov@intel.com,
	dima.ruinskiy@intel.com,
	aleksander.lobakin@intel.com,
	maciej.fijalkowski@intel.com,
	poros@redhat.com
Subject: [PATCH net 2/6] MAINTAINERS: add additional reviewers for Intel ethernet drivers
Date: Thu, 10 Dec 2026 14:36:47 -0800
Message-ID: <20261210223652.891049-3-anthony.l.nguyen@intel.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <20261210223652.891049-1-anthony.l.nguyen@intel.com>
References: <20261210223652.891049-1-anthony.l.nguyen@intel.com>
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

Add Olek and Maciej to the list as reviewers.

Acked-by: Alexander Lobakin <aleksander.lobakin@intel.com>
Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
---
 MAINTAINERS | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 1c4c8966de95..c40e4cf0aa49 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -13405,6 +13405,8 @@ INTEL ETHERNET DRIVERS
 M:	Tony Nguyen <anthony.l.nguyen@intel.com>
 M:	Przemek Kitszel <przemyslaw.kitszel@intel.com>
 M:	Jacob Keller <jacob.e.keller@intel.com>
+R:	Alexander Lobakin <aleksander.lobakin@intel.com>
+R:	Maciej Fijalkowski <maciej.fijalkowski@intel.com>
 L:	intel-wired-lan@lists.osuosl.org (moderated for non-subscribers)
 S:	Maintained
 W:	https://www.intel.com/content/www/us/en/support.html
-- 
2.47.1

