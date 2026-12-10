Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942227;
	b=Hakh40noshuxdz5yiHO2BMDfu5Ub2czdtflw4SJTX2JgDRsrXBkKiTMVAN3kAwtlbPvy
	 JUchfOtqF8ceUEOB0ZULHKibC594K8TpZwOuPRs2cjt9hnttAruH/HJy/X49pV01qWe60
	 pake3byOY+WM/0XGTNaPRLaPSxUfWRBPc9bh46Oj8A27fi+uFTPRoBloMjoMaNyEjW8wW
	 c/1QkX713f2ViW2XQ7M04U+INpYcLcsFMzaU3VIbcoB/MPt4wp/3ZzR6MzZf5XVE+qY3S
	 sZNDK57gDVhdTYThF8ESK0eqpAg/kFV+g9MmGT/xJxPcFw7M9z4NSwENY485zV2KF6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942227;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aNyu9Cs/Q8l2VDl9bDxl0ZEUOqrrI/c/q+CKILt2iUI=;
	b=dPptWduMR2Nk2VjYDLE4Zg4PcYaRh3Aqp1zRApQ/1VPKaAUGpzgW9yGsV2IZ0Y+5kWlF
	 CtuV3fngnUMDZXK874uMZ0ts9aeUtRYyDTuK2B1iK265AGfFyoLisVubpuQ20O/gYCt9+
	 aNXP0mBxeTTl2odOJz8i5DIKKqYuWnHV8bJAYbxsNXySwpUJwTDVzB+c40ISLiQhtUojt
	 ei/sraDdfIR2oaffpLPxUC3D+prO/zAhAzRHVl1NK3KJPh6C7FbmwIqgRE2JpSrA2O5+e
	 xagwIQntHIaXm/8pnqRaECpcTQmal9FDX2dc+W0xnSvL9opvzgwACqDEsGpXk4QSR4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YrGwNqLF;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE98606A33C
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 22:37:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CE98606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YrGwNqLF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796942227; x=1828478227;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=aNyu9Cs/Q8l2VDl9bDxl0ZEUOqrrI/c/q+CKILt2iUI=;
  b=YrGwNqLFkX+CiXwfn400IG3JiBf1VdochXXh3pVyKh1qcZfbRki9O9o4
   VY130kG1H53OFGU37rAY8PKC/kZZ+LDpVZDEMf06JX2PUJwKJN8V8ugBZ
   XXotZZOSLSH28oRCdsT+j2WUPK5HHoZcqDkAl51ThjRqEKcas4HkQxB5Q
   G2RWf5HMedKZSG8ijE4+20Kyn6+iZCFacJCcRmb3mauV0EBGqiQrwYs0C
   TYAXJfhq/icUNqV69qVWrB/za0XYCZYeqz8JJmdyuxOaQdxlziWkxKGim
   Q5s4Keg4F6hWqoVljY5BABQjnJyFZ6RCmD00MS7ArD1rEjCCpAIvhaOXG
   Q==;
X-CSE-ConnectionGUID: fbhtCZ01Q065wxqAfAosSg==
X-CSE-MsgGUID: Z4DPce86QYWHnLRo7njWlw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5945667"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5945667"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 14:37:06 -0800
X-CSE-ConnectionGUID: 73ZTG0fqRryX2L0LE1ktKw==
X-CSE-MsgGUID: KpWOScOgRz2TKVADJmKg/Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15817240"
Received: from anguy11-upstream.jf.intel.com ([10.166.9.133])
  by fmviesa007.fm.intel.com with ESMTP; 10 Dec 2026 14:37:06 -0800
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
Subject: [PATCH net 5/6] MAINTAINERS: add entry for ethernet client drivers
Date: Thu, 10 Dec 2026 14:36:50 -0800
Message-ID: <20261210223652.891049-6-anthony.l.nguyen@intel.com>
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

Add an entry for the ethernet client drivers, e1000e and igc. Add
Dima as a reviewer for them.

Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
---
 MAINTAINERS | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index bd939b563ba2..dfe02bea4c38 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -13401,6 +13401,16 @@ S:	Supported
 F:	drivers/platform/x86/intel/ehl_pse_io.c
 F:	include/linux/ehl_pse_io_aux.h
 
+INTEL ETHERNET CLIENT DRIVERS
+M:	Tony Nguyen <anthony.l.nguyen@intel.com>
+M:	Przemek Kitszel <przemyslaw.kitszel@intel.com>
+M:	Jacob Keller <jacob.e.keller@intel.com>
+R:	Dima Ruinskiy <dima.ruinskiy@intel.com>
+L:	intel-wired-lan@lists.osuosl.org (moderated for non-subscribers)
+S:	Maintained
+F:	drivers/net/ethernet/intel/e1000e/
+F:	drivers/net/ethernet/intel/igc/
+
 INTEL ETHERNET DRIVERS
 M:	Tony Nguyen <anthony.l.nguyen@intel.com>
 M:	Przemek Kitszel <przemyslaw.kitszel@intel.com>
-- 
2.47.1

