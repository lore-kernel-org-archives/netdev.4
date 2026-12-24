Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078013;
	b=RtEXUeQPHowiGFtoEftYAt0ZuFPf3Q008SRhM+il8reY+gnZTyT9vckEwrgn25/CS/qJ
	 eQSk7daZc6sEADqfaWqZwd0bkcu1Iheb5MgxkHnOO8ofjNCptjKASyhV213P7sRRDa9JC
	 5MjpBBb7yh7D6vOZMbVQHS3Hx5MhlthiojaacG7joXZYGL77ll0XnTQzjiMMdbzrj7l+r
	 V+u8e2ihI+u/1+zJa6GNx7L/cijTmb61Yn4eeHp0sUVIMvlkRB0E6b1Lhnvy7eY1SQ7c1
	 HisZH2V0tskqTcnJKXF0eMU/qbI75HVMu/tBJCUI4SbHlU+wj1+5FAMVVKNGl4+yHSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078013;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=rFXpXssMIeMtBgmDqNhDM7A9R790CHXWU/MDyMoeK7Y=;
	b=VmgJdYyi8/ES0FGipKbyzSO5ZhgmD70QxaHf1J96JKaABZPFX2r8TF5qfLeFfvqSubOp
	 XjZ8v1yD+6aChjzyqWt1wkOQ8L6zetlZ1HCwHro1fv9A3lRGU6TRA5rosAV1wd62ljKDM
	 +ceC6raVtV7jafGDH9FChS/IPWC00+yUn5IxN3bYPs/S6yrcTGVYbzPxYgEwZxmaemJXQ
	 /oww1iwCH/eC2i6Jr3wbH51EXt0wLKUXPHUWoxUtsGJ14br0AglDEFps+Iq0UqEnYmDFf
	 c3pskKIURCCgrqwLuJMGjcdv5kBjsuWCd3/hBanCEAHwvkz8DilpJO72xCsJqA11RmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=imdOVQ9r;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E44606A31F
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 02:06:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05E44606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=imdOVQ9r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798078012; x=1829614012;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=rFXpXssMIeMtBgmDqNhDM7A9R790CHXWU/MDyMoeK7Y=;
  b=imdOVQ9rCP4liRV+M2eHMrNvsWTYBAPEVcMj3k4UPMz0m1Vz2ZEXVOvg
   /hVaxquBR+IEaF8/nJJ7a8KxWCKB77bsqI76l3XfAh4lHvBqy9hs3+AEE
   ZNjgf8fYdms7Oc+OlYyJ5UdoNw5vDg4pPmHkxUfo4MgX8+wql6C9aiDTP
   6k0kcBX9LJ8rTz2HeZP2zGaNC9je+Ycq1r6VE568K9gk7zYVqnvgxq+BF
   FXtZqhf6tVrSMGXBpzwvDtgWKJuGXnwwlv9CKhMBjOHhu2HlkyRfe5+mw
   0gZDMMLPZJNcroDX0CVs5qSYaM0fsFzGz05fe46FWMK4Q7kYyW6koOgJ9
   Q==;
X-CSE-ConnectionGUID: Ndchs9kPTI2IA0gRSGHtjQ==
X-CSE-MsgGUID: vlhI9BvOSDuuWLeH4VaYnQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7133060"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7133060"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 18:06:51 -0800
X-CSE-ConnectionGUID: JT6E43iHQMm3PNIqnOVfAg==
X-CSE-MsgGUID: B3UsncdNQkGUUpJI08tkZQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19756343"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 23 Dec 2026 18:06:49 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgYEA-000000001dD-2eWq;
	Thu, 24 Dec 2026 02:06:46 +0000
Date: Thu, 24 Dec 2026 03:06:27 +0100
From: kernel test robot <lkp@intel.com>
To: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	netdev@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
	horms@kernel.org, jhs@mojatatu.com, jiri@resnulli.us
Subject: Re: [PATCH net v3] net: gro: preserve TC CT and MRU metadata
Message-ID: <20261224025623.UayVHj2W-lkp@intel.com>
References: <20261217-gro-tc-meta-v3-1-de274b6c1a26@certik.com>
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
In-Reply-To: <20261217-gro-tc-meta-v3-1-de274b6c1a26@certik.com>

Hi Dickson,

kernel test robot noticed the following build errors:

[auto build test ERROR on 57f37cc793dcbf3dc40dd35493c128e2577eadd2]

url:    https://github.com/intel-lab-lkp/linux/commits/Dickson-Wu-via-B4-Relay/net-gro-preserve-TC-CT-and-MRU-metadata/20261217-055411
base:   57f37cc793dcbf3dc40dd35493c128e2577eadd2
patch link:    https://lore.kernel.org/r/20261217-gro-tc-meta-v3-1-de274b6c1a26%40certik.com
patch subject: [PATCH net v3] net: gro: preserve TC CT and MRU metadata
config: arm-netwinder_defconfig (https://download.01.org/0day-ci/archive/20261224/20261224025623.UayVHj2W-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224025623.UayVHj2W-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224025623.UayVHj2W-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from <command-line>:
   In function 'gro_complete',
       inlined from '__gro_flush_chain' at net/core/gro.c:360:3,
       inlined from '__gro_flush' at net/core/gro.c:381:3:
>> include/linux/compiler_types.h:702:45: error: call to '__compiletime_assert_859' declared with attribute error: BUILD_BUG_ON failed: offsetof(struct napi_gro_cb, csum) < offsetof(struct tc_skb_cb, qdisc_cb.ct_flags) + sizeof_field(struct tc_skb_cb, qdisc_cb.ct_flags) && offsetof(struct tc_skb_cb, qdisc_cb.ct_flags) < offsetof(struct napi_gro_cb, csum) + sizeof_field(struct napi_gro_cb, csum)
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |                                             ^
   include/linux/compiler_types.h:683:25: note: in definition of macro '__compiletime_assert'
     683 |                         prefix ## suffix();                             \
         |                         ^~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:40:37: note: in expansion of macro 'compiletime_assert'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), msg)
         |                                     ^~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:51:9: note: in expansion of macro 'BUILD_BUG_ON_MSG'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #condition)
         |         ^~~~~~~~~~~~~~~~
   net/core/gro.c:12:9: note: in expansion of macro 'BUILD_BUG_ON'
      12 |         BUILD_BUG_ON(offsetof(struct napi_gro_cb, gro_field) < \
         |         ^~~~~~~~~~~~
   net/core/gro.c:302:9: note: in expansion of macro 'GRO_TC_OVERLAP'
     302 |         GRO_TC_OVERLAP(csum, qdisc_cb.ct_flags);
         |         ^~~~~~~~~~~~~~
   In function 'gro_complete',
       inlined from 'dev_gro_receive' at net/core/gro.c:602:3:
>> include/linux/compiler_types.h:702:45: error: call to '__compiletime_assert_859' declared with attribute error: BUILD_BUG_ON failed: offsetof(struct napi_gro_cb, csum) < offsetof(struct tc_skb_cb, qdisc_cb.ct_flags) + sizeof_field(struct tc_skb_cb, qdisc_cb.ct_flags) && offsetof(struct tc_skb_cb, qdisc_cb.ct_flags) < offsetof(struct napi_gro_cb, csum) + sizeof_field(struct napi_gro_cb, csum)
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |                                             ^
   include/linux/compiler_types.h:683:25: note: in definition of macro '__compiletime_assert'
     683 |                         prefix ## suffix();                             \
         |                         ^~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:40:37: note: in expansion of macro 'compiletime_assert'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), msg)
         |                                     ^~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:51:9: note: in expansion of macro 'BUILD_BUG_ON_MSG'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #condition)
         |         ^~~~~~~~~~~~~~~~
   net/core/gro.c:12:9: note: in expansion of macro 'BUILD_BUG_ON'
      12 |         BUILD_BUG_ON(offsetof(struct napi_gro_cb, gro_field) < \
         |         ^~~~~~~~~~~~
   net/core/gro.c:302:9: note: in expansion of macro 'GRO_TC_OVERLAP'
     302 |         GRO_TC_OVERLAP(csum, qdisc_cb.ct_flags);
         |         ^~~~~~~~~~~~~~
   In function 'gro_complete',
       inlined from 'gro_flush_oldest' at net/core/gro.c:529:2,
       inlined from 'dev_gro_receive' at net/core/gro.c:619:3:
>> include/linux/compiler_types.h:702:45: error: call to '__compiletime_assert_859' declared with attribute error: BUILD_BUG_ON failed: offsetof(struct napi_gro_cb, csum) < offsetof(struct tc_skb_cb, qdisc_cb.ct_flags) + sizeof_field(struct tc_skb_cb, qdisc_cb.ct_flags) && offsetof(struct tc_skb_cb, qdisc_cb.ct_flags) < offsetof(struct napi_gro_cb, csum) + sizeof_field(struct napi_gro_cb, csum)
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |                                             ^
   include/linux/compiler_types.h:683:25: note: in definition of macro '__compiletime_assert'
     683 |                         prefix ## suffix();                             \
         |                         ^~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:40:37: note: in expansion of macro 'compiletime_assert'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), msg)
         |                                     ^~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:51:9: note: in expansion of macro 'BUILD_BUG_ON_MSG'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #condition)
         |         ^~~~~~~~~~~~~~~~
   net/core/gro.c:12:9: note: in expansion of macro 'BUILD_BUG_ON'
      12 |         BUILD_BUG_ON(offsetof(struct napi_gro_cb, gro_field) < \
         |         ^~~~~~~~~~~~
   net/core/gro.c:302:9: note: in expansion of macro 'GRO_TC_OVERLAP'
     302 |         GRO_TC_OVERLAP(csum, qdisc_cb.ct_flags);
         |         ^~~~~~~~~~~~~~


vim +/__compiletime_assert_859 +702 include/linux/compiler_types.h

eb5c2d4b45e3d2d Will Deacon 2020-07-21  688  
eb5c2d4b45e3d2d Will Deacon 2020-07-21  689  #define _compiletime_assert(condition, msg, prefix, suffix) \
eb5c2d4b45e3d2d Will Deacon 2020-07-21  690  	__compiletime_assert(condition, msg, prefix, suffix)
eb5c2d4b45e3d2d Will Deacon 2020-07-21  691  
eb5c2d4b45e3d2d Will Deacon 2020-07-21  692  /**
eb5c2d4b45e3d2d Will Deacon 2020-07-21  693   * compiletime_assert - break build and emit msg if condition is false
eb5c2d4b45e3d2d Will Deacon 2020-07-21  694   * @condition: a compile-time constant condition to check
eb5c2d4b45e3d2d Will Deacon 2020-07-21  695   * @msg:       a message to emit if condition is false
eb5c2d4b45e3d2d Will Deacon 2020-07-21  696   *
eb5c2d4b45e3d2d Will Deacon 2020-07-21  697   * In tradition of POSIX assert, this macro will break the build if the
eb5c2d4b45e3d2d Will Deacon 2020-07-21  698   * supplied condition is *false*, emitting the supplied error message if the
eb5c2d4b45e3d2d Will Deacon 2020-07-21  699   * compiler has support to do so.
eb5c2d4b45e3d2d Will Deacon 2020-07-21  700   */
eb5c2d4b45e3d2d Will Deacon 2020-07-21  701  #define compiletime_assert(condition, msg) \
eb5c2d4b45e3d2d Will Deacon 2020-07-21 @702  	_compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
eb5c2d4b45e3d2d Will Deacon 2020-07-21  703  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
