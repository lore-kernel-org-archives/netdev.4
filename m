Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798389321;
	b=Dxy/0B1d20LyGNTmKlYC31428AeaI0Bdu0PlDEvbYM3Rqljy8GH0FPOy37hOit0H4kTQ
	 LxSd8+H4NOct2+26j2XwLeecu4Pmqy0FuIN9fpeGQuALbHGs/ebcSyqWPzuExQRKLRDrI
	 dTYUh8us5d8UEEKPb6cmas98iD9rarcOgjLDn1Htph6lzJ6K7qO3A3lNz97EjM5mOrJ2R
	 zCjgzcz555GLBsQXo+oiYSG8Pw1sODO1yDKNX06ROYp47U+yu+eggZznIr54H0bDdghnX
	 6LxzYPj97jD4NGtYpGtjVU9W5fofXJp5tgYpjaS3UBQ8xCw7IP+tuUlsPaxZZaNGi/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798389321;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:Subject:Message-ID:MIME-Version:
	 Content-Type;
	bh=Zg9doiSiVGeTTMSzhsIl4VC6R90bxuHzWAPecs/7/Os=;
	b=4DrVkFapHzv0tA+y8s11qTEXVlm38hcruBD0YPpAXWvZkbBzYsGhIoIdyTe6/BvZHzJM
	 LSwLXKx8Tchhgc7jlVijK80bxGXPv8DVy43VhLO+sG/riGZQmoEJif68mNDPoWzMA8yXB
	 Kuu0CbeiZub9ge4i2wAGShZ/PNxmeyxVHESy9z5CiwG+Fk7tawaDGWlWKUC9cMILS+DdS
	 ajomaqztGmngK0UQPswolcFimHfKCYGmXK8ArLvHI7laDLSaKs13MH/bdISV4e7XPlhJg
	 lnLDbvBgPzSLckMh1hA+M5h7hD0VQv5AcNHZNKmpd0QEy2RipnOUC92FHD2CYrosm7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=EKAJFcE1;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6F42606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 16:35:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6F42606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=EKAJFcE1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:subject:message-id:mime-version;
  bh=Zg9doiSiVGeTTMSzhsIl4VC6R90bxuHzWAPecs/7/Os=;
  b=EKAJFcE1WdLnU7AJtOsb2peRGL4xwUWasxduByoYNkPfTVNSfWr9SBYQ
   t/DK10a8ctf6oF3iU4nHdoj7qYnuG/XlaE90FixmFEWBf5C5/LvAydA/W
   YM/Zo8ROJzcGValuQ1tnZy7UMURQ9yR3abOgx0R+2sw/ZbV8lPi1wgJCn
   s=;
X-CSE-ConnectionGUID: QkmpRuiZTwmV9jeTtO7afw==
X-CSE-MsgGUID: fgi4Ayd4S3en4lKEeYhhpg==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,130,1794870000"; 
   d="scan'208";a="166582178"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 17:35:17 +0100
Date: Sun, 27 Dec 2026 17:35:16 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Ahmad Byagowi <ahmadexp@gmail.com>, Jakub Kicinski <kuba@kernel.org>, 
    James Clark <jjc@jclark.com>, Vadim Fedorenko <vadim.fedorenko@linux.dev>, 
    netdev@vger.kernel.org, oe-kbuild-all@lists.linux.dev
Subject: [net:main 91/117] drivers/ptp/ptp_chardev.c:27:1-20: ptp_extts_enable()
 asserts &ptp->pincfg_mux is held but lacks __must_hold(&ptp->pincfg_mux) or
 __must_hold_shared(&ptp->pincfg_mux); check prototype (fwd)
Message-ID: <276f2d4-ee8f-83ab-b10-b568535c48a@inria.fr>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

Using __must_hold causes clang to check the call sites.

julia

---------- Forwarded message ----------
Date: Sun, 27 Dec 2026 17:26:08 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [net:main 91/117] drivers/ptp/ptp_chardev.c:27:1-20: ptp_extts_enable()
     asserts &ptp->pincfg_mux is held but lacks __must_hold(&ptp->pincfg_mux) or
     __must_hold_shared(&ptp->pincfg_mux); check prototype

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: netdev@vger.kernel.org
TO: Ahmad Byagowi <ahmadexp@gmail.com>
CC: Jakub Kicinski <kuba@kernel.org>
CC: James Clark <jjc@jclark.com>
CC: Vadim Fedorenko <vadim.fedorenko@linux.dev>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/davem/net.git main
head:   38541e1876059ae879107224d2e9e86d11bb7504
commit: 23f8efe639dd6bcae3097b6c66dadb43d7ab58b8 [91/117] ptp: shut down enabled unassigned EXTTS channels on unregister
:::::: branch date: 16 hours ago
:::::: commit date: 18 hours ago
config: csky-randconfig-r2103-20261227 (https://download.01.org/0day-ci/archive/20261227/20261227172245.sc1M5gsN-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 16.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261227172245.sc1M5gsN-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/ptp/ptp_chardev.c:27:1-20: ptp_extts_enable() asserts &ptp->pincfg_mux is held but lacks __must_hold(&ptp->pincfg_mux) or __must_hold_shared(&ptp->pincfg_mux); check prototype

vim +27 drivers/ptp/ptp_chardev.c

d94ba80ebbea17 Richard Cochran 2011-04-22  19
23f8efe639dd6b Ahmad Byagowi   2026-12-19  20  int ptp_extts_enable(struct ptp_clock *ptp, struct ptp_clock_request *req,
23f8efe639dd6b Ahmad Byagowi   2026-12-19  21  		     bool enable)
23f8efe639dd6b Ahmad Byagowi   2026-12-19  22  {
23f8efe639dd6b Ahmad Byagowi   2026-12-19  23  	struct ptp_clock_info *info = ptp->info;
23f8efe639dd6b Ahmad Byagowi   2026-12-19  24  	unsigned int chan = req->extts.index;
23f8efe639dd6b Ahmad Byagowi   2026-12-19  25  	int err;
23f8efe639dd6b Ahmad Byagowi   2026-12-19  26
23f8efe639dd6b Ahmad Byagowi   2026-12-19 @27  	lockdep_assert_held(&ptp->pincfg_mux);
23f8efe639dd6b Ahmad Byagowi   2026-12-19  28  	if (info->n_ext_ts <= 0 || chan >= info->n_ext_ts)
23f8efe639dd6b Ahmad Byagowi   2026-12-19  29  		return -EINVAL;
23f8efe639dd6b Ahmad Byagowi   2026-12-19  30
23f8efe639dd6b Ahmad Byagowi   2026-12-19  31  	err = info->enable(info, req, enable);
23f8efe639dd6b Ahmad Byagowi   2026-12-19  32  	if (!err)
23f8efe639dd6b Ahmad Byagowi   2026-12-19  33  		__assign_bit(chan, ptp->extts_enabled, enable);
23f8efe639dd6b Ahmad Byagowi   2026-12-19  34
23f8efe639dd6b Ahmad Byagowi   2026-12-19  35  	return err;
23f8efe639dd6b Ahmad Byagowi   2026-12-19  36  }
23f8efe639dd6b Ahmad Byagowi   2026-12-19  37

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
