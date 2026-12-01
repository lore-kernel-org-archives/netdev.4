Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796110499;
	b=QVnOGEr506LSZhXr3xT9oa7G6QJpOpA34icF8sMe2dDvROtJloVeXLezJBz1XSevOdQ9
	 PwH7srs0maksKZJIqjWiH9dSdD34cVyldoOLAA9qZk/Ac21wSsYHRDhcXD9YQ/h6+MiOo
	 iGfwANQ9xAxpjz45B03NLXmDYor8yj7WAImG/y7OQdijUgGTOSx7R2/xwC1XaEBf/QlFu
	 pNx1JyrIhK7YgyvmM4rTVR1HtacqL5b7uFS9Q2ocZdPjWWIYISjxNGzGUsijzkoe0mtn3
	 olEOEaAg8Z9vBeZRH+tazn5AooMVmAmnmYHRxaesp6OaOA74Z9+xwYVWxMwPiv8AYYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110499;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=2s+aiy13sErwTsiex2cSfDyI2AiSbBzjfmq/yJogFjQ=;
	b=nCSx8BHYJgSes9iPBQOXA5JZgjbOYxWvGNzf477pued9De0P5ICpTtqeftFVyHjBKl51
	 ks7hX5z/0TSUzNqkdhzIvAvQ4EBLtr9ii/YC3SyVGS0LSAMeM4pro3KNl+DzQqOjD9ufY
	 Vu4tQh18FxX+mY2JWKjSAP5ocAI+ICHQNQQvp7ky5GlrWKocznqgvK9N5NAILtkoUjsz2
	 ZoMTvSfrgqNiLw1rDdW5O1qg9iVP1PfBwvmbMd0SjzLggxWa8AC21lLQhI19MHWrHTTpf
	 y57hcdAaIwbDpATDtF7SAqWOvAjtmFf3g0sFzkF9gHVvfJOFB4HBN2ZVbDYUUmvaCeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UShOoKOz;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 108B8606A695
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 07:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 108B8606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UShOoKOz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796110498; x=1827646498;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=2s+aiy13sErwTsiex2cSfDyI2AiSbBzjfmq/yJogFjQ=;
  b=UShOoKOziR7keUjFv0YPJbFSUb8UL5DByJ86KJYe1PCNUQXAq6yuX8tJ
   7fBcJop9UAt+yoAF0QdQqxKeQ+CuKhWYP4e/1wUsD1olrIWlKI8cMxZIa
   qwgRzWQIn4fGy6jutUDIUpzwbPoY3FxAVytUQRsPFbzJFv8kiARmU/avW
   KSZw+V29rStm26C423Few3QKnJxpEY+/ewrqJ7PdPHb9kVqX680ualbiN
   H1vI7cNk6yqW+WHdFhz1PlYqwsAdswHV4h4sWLhJG0WtjlP3x+4rHRPtk
   nAMT61OSOhar4JYsRtnVfnOmG9T2KpP/XHVsBVJEr3GHR6dOCkJy19dNg
   A==;
X-CSE-ConnectionGUID: puv+UVk6QrysAhf3yTGMrg==
X-CSE-MsgGUID: udFQYy1dSh+lY2c9n3KpXQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4974490"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4974490"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 23:34:57 -0800
X-CSE-ConnectionGUID: 5msoRRtnTsS/7L5eovC/Mw==
X-CSE-MsgGUID: //hLpuJzQ3SzQFiXaahVvA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="15146390"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 30 Nov 2026 23:34:54 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYIO3-000000001b4-2tuF;
	Tue, 01 Dec 2026 07:34:51 +0000
Date: Tue, 1 Dec 2026 08:34:36 +0100
From: kernel test robot <lkp@intel.com>
To: Fernando Fernandez Mancera <fmancera@suse.de>, netdev@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, davem@davemloft.net, kuba@kernel.org,
	edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org,
	Fernando Fernandez Mancera <fmancera@suse.de>,
	Willem de Bruijn <willemb@google.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Tim Fuechsel <t.fuechsel@gmx.de>
Subject: Re: [PATCH net-next v4 16/16] ipv4: make CONFIG_IPV4 boolean
Message-ID: <20261201082901.sP3TOdfP-lkp@intel.com>
References: <20261127171824.27362-17-fmancera@suse.de>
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
In-Reply-To: <20261127171824.27362-17-fmancera@suse.de>

Hi Fernando,

kernel test robot noticed the following build errors:

[auto build test ERROR on net-next/main]

url:    https://github.com/intel-lab-lkp/linux/commits/Fernando-Fernandez-Mancera/ipv4-introduce-CONFIG_IPV4-to-decouple-the-IPv4-stack/20261127-181746
base:   net-next/main
patch link:    https://lore.kernel.org/r/20261127171824.27362-17-fmancera%40suse.de
patch subject: [PATCH net-next v4 16/16] ipv4: make CONFIG_IPV4 boolean
config: um-randconfig-r2303-20261201 (https://download.01.org/0day-ci/archive/20261201/20261201082901.sP3TOdfP-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-21-g84ec0658
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201082901.sP3TOdfP-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261201082901.sP3TOdfP-lkp@intel.com/

All errors (new ones prefixed by >>):

   /usr/bin/ld: arch/um/drivers/vector_kern.o: in function `inet_register':
>> arch/um/drivers/vector_kern.c:1762:(.text+0xb0b): undefined reference to `register_inetaddr_notifier'
   collect2: error: ld returned 1 exit status


vim +1762 arch/um/drivers/vector_kern.c

49da7e64f33e80 Anton Ivanov 2017-11-20  1759  
49da7e64f33e80 Anton Ivanov 2017-11-20  1760  static void inet_register(void)
49da7e64f33e80 Anton Ivanov 2017-11-20  1761  {
49da7e64f33e80 Anton Ivanov 2017-11-20 @1762  	register_inetaddr_notifier(&vector_inetaddr_notifier);
49da7e64f33e80 Anton Ivanov 2017-11-20  1763  }
49da7e64f33e80 Anton Ivanov 2017-11-20  1764  #else
49da7e64f33e80 Anton Ivanov 2017-11-20  1765  static inline void inet_register(void)
49da7e64f33e80 Anton Ivanov 2017-11-20  1766  {
49da7e64f33e80 Anton Ivanov 2017-11-20  1767  }
49da7e64f33e80 Anton Ivanov 2017-11-20  1768  #endif
49da7e64f33e80 Anton Ivanov 2017-11-20  1769  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
