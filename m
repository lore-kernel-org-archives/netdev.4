Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556056;
	b=I3MUvBMBiVfwZoqA1tewAAlMYlIcWg+FmAlhSDVk7FaFAyPmRTh4g+hv+eMoQOE9scld
	 ObdxNy4YgIMZHSaZX3Jm9KL5+AIqci8v+ZhBFaxNxKPU3gKUM4GAS79fZmogSCJHX1Hl1
	 OwiwTs3wERh7cWDROVxtrjaxF6b3eMM/baMsvXaD2I+zsSvX6hlK3IBk2vRr2xmymg8Du
	 ToOGywbuHZQ0xyvj8oBqhZt/0cYi0KygRYM2IZKDyuVSmoFF8+yKYjlrzyCS8kItkiAZz
	 d44I9rx+Yb9n5R16SEhE2Rcj0sgvZUcHYLHdHkBZ66xKK73Awxz2X2XlCb69OKpd15w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556056;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=KbmD2DAEjI6t/N6ETjbXfepgd+wKzve69e1OxLNiTUw=;
	b=i0e/gcNxCJshD3ocogx9JF1bFuQCqDQwSX5f9OxHPO25S4xlBOgPfJz7Ow0X8yfL6y/m
	 RP05oXmVI6ViNk1MNA1QCnRDBM6/H+l7cyS5cd64vdBD4zZr5SUdXfSajAlV/3okcfnUu
	 LcRQbGEkhUHeyxadQVOit9tgEbZdOIoJzJSxBPuFU7djFvOnsEjuSoYGZCIOj91fF15on
	 dGffMI8FqNGPwG4FoGW/C6Nf2OliEYp1OG/rJ2EUnWlMzp+ZUPI37zjM7lOhv8do6UQG0
	 qwPBV17TM0zi0wEtgjxzyy6KCGJlZrE8Czi3KM1wReUpHUHduL0BA1/HuUYcC4CIhBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lwG9FtfY;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C6D606A321
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 11:20:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2C6D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lwG9FtfY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556055; x=1828092055;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=KbmD2DAEjI6t/N6ETjbXfepgd+wKzve69e1OxLNiTUw=;
  b=lwG9FtfYml/79SC2BXMHBdNo3Rus3/9EViYTDyrzuBqWtyrzNh3e9rnZ
   mGqlz7OzEhORTrF1h3V+Z7HQHnzh4SNSsKpvvNDCkuljvL9toP582Max4
   HnbqE+10OQKqmhGTt2HgkuaEs7NaCnLsaU4pl0gb0DHdXUwD48cuon62H
   uJMZXeJuQzCneKC9GsZsv1v97hyi8LoawgKhFpUHRTsDVxNMrMijiETSf
   66hleeCPemD4UZliBmRyfjdnmeuFiTaCN2g6zUTWUFGqElmaW+O7k0hy3
   UuZW0KM7EkVvIlAnqJcWDVoS0iugnGE0IzByNFcF1nVcTFEqA8kjg8u3E
   Q==;
X-CSE-ConnectionGUID: drJOXAUMRw2tMfSlbWv89g==
X-CSE-MsgGUID: tA5JiGuSTm6ghFisJ2/OtA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5458119"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5458119"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:20:54 -0800
X-CSE-ConnectionGUID: EsF63sKkRgqX1OaBH8roiA==
X-CSE-MsgGUID: 9k2jmSG8TEy8s2eqVkAuTA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="16098431"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa012.fm.intel.com with ESMTP; 06 Dec 2026 03:20:52 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAIT-00000001nlx-0NWV;
	Sun, 06 Dec 2026 11:20:49 +0000
Date: Sun, 6 Dec 2026 19:19:53 +0800
From: kernel test robot <lkp@intel.com>
To: David Yang <mmyangfl@gmail.com>, netdev@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Subject: Re: [PATCH net-next v5 7/7] net: dsa: motorcomm: Recompute redirect
 rules on bridge changes
Message-ID: <20261206191337.dwvguvoV-lkp@intel.com>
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
config: parisc-randconfig-1000-20261206 (https://download.01.org/0day-ci/archive/20261206/20261206191337.dwvguvoV-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 12.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261206/20261206191337.dwvguvoV-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261206191337.dwvguvoV-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/net/dsa/motorcomm/chip.c: In function 'yt921x_acl_refresh_extack':
>> drivers/net/dsa/motorcomm/chip.c:1516:17: warning: suggest explicit braces to avoid ambiguous 'else' [-Wdangling-else]
    1516 |         else if (res > 0)
         |                 ^


vim +/else +1516 drivers/net/dsa/motorcomm/chip.c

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
> 1516		else if (res > 0)
  1517			if (extack)
  1518				NL_SET_ERR_MSG_MOD(extack,
  1519						   "Could not reload some redirect rules due to skip_sw, they no longer work as expected");
  1520			else
  1521				dev_warn(dev, "Could not reload some redirect rules for port %d due to skip_sw, they no longer work as expected\n",
  1522					 port);
  1523	}
  1524	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
