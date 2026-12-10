Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942227;
	b=GUyVnQ2DhJx/6Bh3V3Zgv+x5+Z7VTprIjMIU0cY+3bMOZjgPFv3cNtTvpYT+DPAW2CUp
	 9419LQ+K2zdX7U615sHf5nlFjPEtGG9sJGZnPeNM0djqZ6WxHLRMh4SI+4IwRWBPvVCXZ
	 kCHjKOs++hP8+3a4KGjee8S1L8l2A3Y3JOUvhsXp2KbZ6me9U661QzOt10C16c0Dkxss5
	 VAixbE9Ym7CQT6m3PHIL3UAoOjQOqmuWRoiy0r5CiBcz6WHXZ1AulSDN/+L/ISgDhn7Xy
	 2+c88Pf6LeiZcEx30FG5xXbwd6Y1zwqPXbcGZWCkSN3JtjMi6GuafK75HAQuCjE2b+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942227;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KbnZVxvqqXg6RZ//jXsRuvA1eQr7kusHuoE8qi0tA2s=;
	b=oU8xPJxmcWSYh5yG0Upj4T25JGS8Ii9EkegEBnoJqCdavCRMBQaH6NVIRMtl2jsFPpQ8
	 5dWnxCIVI30SRGCteGTLpNh/o4U0iHPwA7kzTbEDuyf6xnfoWP5DXVM8W+uIEbPdWF6oT
	 NaDG/WyK85a2L6TkKs3a+i2lP28Ogqd+uZmlmvj0c2r+Nztc2j0k6mqW4okhPw1vp9gtH
	 fzCDy1NB4EOAYl2VQ89CmadvzJM3h7bqV47qBJuCWkN0ULeCgRhGXtRU6LpVcAVPSnWI1
	 FiqAxNksH0qcIfk8lLuu5zjy9U0JgTZezcrwQybvwqU/Msx0Ge//GlzZ92+AIR7I6gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ay5YWDQB;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2432606A32D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 22:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2432606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ay5YWDQB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796942227; x=1828478227;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=KbnZVxvqqXg6RZ//jXsRuvA1eQr7kusHuoE8qi0tA2s=;
  b=Ay5YWDQBZcVtUqj+N/JSAEPhmdS4u1hz0xXSTGZHy1NrgCygycFfJw9o
   N27r/GHoBL5i+QjlMPQ9ACJw2D4CYi+rfQOyKDf7XU1VvwnhX5fQv4bRd
   RY9xmN/u1N0z79cTFT44A0V7Mql2/6E+U5eAJEp5dfO29ngkUturpMQR5
   YCBueEIkSCAYpsFkqbLEgUkD0ri62GDwyS4EGka/Xmk7TPTz05zqdhHjQ
   3e8doqhYt8zPhzZYWmHnvpUCGwlPVaEhmOrqmq1N+1eHS/U0n6+dh9t74
   riQH0e3xHgSfc14RwfWOM63XXb8ZverDvmeeUmHn/2vsAwgT9d8FpiN3a
   g==;
X-CSE-ConnectionGUID: 3c5s8lA0QlOH5sfwZulICw==
X-CSE-MsgGUID: 9EPiXeeYQiOAgPk5Jf81wA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5945655"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5945655"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 14:37:05 -0800
X-CSE-ConnectionGUID: 9XyIFokLSeGFiUVwDFRT6Q==
X-CSE-MsgGUID: EMSxBd1eQougTAyBfrnXjg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15817234"
Received: from anguy11-upstream.jf.intel.com ([10.166.9.133])
  by fmviesa007.fm.intel.com with ESMTP; 10 Dec 2026 14:37:05 -0800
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
Subject: [PATCH net 3/6] MAINTAINERS: update Patchwork link
Date: Thu, 10 Dec 2026 14:36:48 -0800
Message-ID: <20261210223652.891049-4-anthony.l.nguyen@intel.com>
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

We are migrating off of ozlabs and moving to kernel.org. Update the link
accordingly.

Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
---
 MAINTAINERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index c40e4cf0aa49..47a13170991d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -13410,7 +13410,7 @@ R:	Maciej Fijalkowski <maciej.fijalkowski@intel.com>
 L:	intel-wired-lan@lists.osuosl.org (moderated for non-subscribers)
 S:	Maintained
 W:	https://www.intel.com/content/www/us/en/support.html
-Q:	https://patchwork.ozlabs.org/project/intel-wired-lan/list/
+Q:	https://patchwork.kernel.org/project/intel-wired-lan/list/
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/net-queue.git
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/next-queue.git
 F:	Documentation/networking/device_drivers/ethernet/intel/
-- 
2.47.1

