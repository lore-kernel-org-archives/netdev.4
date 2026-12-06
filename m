Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796565120;
	b=4FKDxfFmFcSQ7FGCbyLmbp/aZzdorcbziGBteP1bO9s1ob3uDWesrWohx/2lLLEKKwJg
	 0QWNh9t/Zin/pwjhHQ0koKr2miMKms1rAAvECaA7eqWQAoyBctcyKnxlNzHahnq949qpS
	 YJhrOI421KqhFFkEq1zVlAmIFRDRO9EPeQV5cCx0uSMsfFTKGQb6OjbveTLMSYl2oRBAe
	 rEvAT24IrmI7Xkjxf5GxqSLRvhPT3oJNIQM8NDLokU397Fan0RujvTrP538iN4p6Iedh6
	 TUEaSPyvuClEggjsZiOV89ez+cYj1buA1dJG5onUUi8tSSO4s/Gkafc8Z7fddyvR9vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565120;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=nX0XMR058o1QEbOLSbUKW0yl8yl48SkFQEywyZnVy5Q=;
	b=dU+LIn+eUx1QYeXCJV/fd+y1u8J5m+cwddy6ifS/JbITPu28jVhWlxy3djkXy8z6porA
	 LHmhHcPXidey7EziNHYEIjHBKOrBc7TuAi97vfYVaSabdUfANRy4fRfxcCnLQn+tY52tX
	 uZ33E6rcZT5OM3yvsEAordAGZSgXWyXAadBN2REVip1mBqcPr4Ynz0yIXIlc6Ev4lNO7l
	 4kNaZmCba73x18AvOpgHLrckKc+rOmJLE/2VjIffQlPZaECfNBVQLDBJpl5e5lRMpQOpv
	 HsyKj75UVu5XJyDhsBaZ8OZprZHcJJSQcnO90xTWWviSmPH51eC3mX6FhQJNK7eMkMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ItpKUxnJ;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF1B606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 13:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DF1B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ItpKUxnJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796565119; x=1828101119;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=nX0XMR058o1QEbOLSbUKW0yl8yl48SkFQEywyZnVy5Q=;
  b=ItpKUxnJZzukF02O7Emtw6HkRMAE3W1vITz9YVLoo3teeMSN+j2dAyos
   qKqmf0a4xOD5dmc13ukUEteQVaP8lVDq3/oJwhXK0Lg6p3wQh2sSTqP18
   76oMBSfvGFlJaM5Z4t6/E0TRpzdr79Hw2onKKJKbOLokjJVX2CBbbdJja
   tXaBfsKPybXnXXMA4lRENLqD0gErEk7pCAS9mNmfG9i8z1xusEy0GElDY
   +xixVCatFT6hxqF1jwGwXfiE/sUIAB6givO6DWudBxf8HKC0djkxRzI+G
   EUQVcm4yqNMOdnlkE6G6SCRXR1UUZsAWMcr68bT2M2tUZuyDQsvH2MJ58
   w==;
X-CSE-ConnectionGUID: hCa51nFCReaeKjYAiVUK6g==
X-CSE-MsgGUID: DCirKVg0RciIDVBBzkv3Hw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5494045"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5494045"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 05:51:58 -0800
X-CSE-ConnectionGUID: WblgEKFBSqGsWPw9+dkZ2Q==
X-CSE-MsgGUID: tfeoAzIAQOuN8+wrINWm/w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14943283"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa009.jf.intel.com with ESMTP; 06 Dec 2026 05:51:56 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaCef-00000001nun-3eb6;
	Sun, 06 Dec 2026 13:51:53 +0000
Date: Sun, 6 Dec 2026 21:51:12 +0800
From: kernel test robot <lkp@intel.com>
To: David Yang <mmyangfl@gmail.com>, netdev@vger.kernel.org
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	David Yang <mmyangfl@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Subject: Re: [PATCH net-next v5 7/7] net: dsa: motorcomm: Recompute redirect
 rules on bridge changes
Message-ID: <20261206214303.3mqK1s6q-lkp@intel.com>
References: <20261206022040.4020726-8-mmyangfl@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206022040.4020726-8-mmyangfl@gmail.com>

Hi David,

kernel test robot noticed the following build warnings:

[auto build test WARNING on net-next/main]

url:    https://github.com/intel-lab-lkp/linux/commits/David-Yang/net-dsa-motorcomm-Remove-local-cpu_ports_mask/20261206-102032
base:   net-next/main
patch link:    https://lore.kernel.org/r/20261206022040.4020726-8-mmyangfl%40gmail.com
patch subject: [PATCH net-next v5 7/7] net: dsa: motorcomm: Recompute redirect rules on bridge changes
config: loongarch-allmodconfig (https://download.01.org/0day-ci/archive/20261206/20261206214303.3mqK1s6q-lkp@intel.com/config)
compiler: clang version 19.1.7 (https://github.com/llvm/llvm-project cd708029e0b2869e80abe31ddb175f7c35361f90)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261206/20261206214303.3mqK1s6q-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261206214303.3mqK1s6q-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/net/dsa/motorcomm/chip.c:1520:3: warning: add explicit braces to avoid dangling else [-Wdangling-else]
    1520 |                 else
         |                 ^
   1 warning generated.


vim +1520 drivers/net/dsa/motorcomm/chip.c

  1498	
  1499	static void
  1500	yt921x_acl_refresh_extack(struct yt921x_priv *priv, int port, int res, int res2,
  1501				  struct netlink_ext_ack *extack)
  1502	{
  1503		struct device *dev = yt921x_priv_to_device(priv);
  1504	
  1505		if (!res || (res > 0 && res2 < 0))
  1506			res = res2;
  1507	
  1508		if (res < 0)
  1509			if (extack)
  1510				NL_SET_ERR_MSG_FMT_MOD(extack,
  1511						       "Failed to refresh ACL rules: %i",
  1512						       res);
  1513			else
  1514				dev_err(dev, "Failed to refresh ACL rules for port %d: %i\n",
  1515					port, res);
  1516		else if (res > 0)
  1517			if (extack)
  1518				NL_SET_ERR_MSG_MOD(extack,
  1519						   "Could not reload some redirect rules due to skip_sw, they no longer work as expected");
> 1520			else
  1521				dev_warn(dev, "Could not reload some redirect rules for port %d due to skip_sw, they no longer work as expected\n",
  1522					 port);
  1523	}
  1524	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
