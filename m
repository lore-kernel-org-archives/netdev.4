Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289571;
	b=CyE6RHi/TzAX0ey5XY3SqACK9SMjMSR5JN/AhuZjZe0qbGcwqOIOSiJDS/nDQUcH8AZ8
	 f7abTYbCqne7qQsAp8D1SbtfHsbpSBlf2RoyOSadO9Zm1gTRt5TBw6Ucrho+oJ/QfcZBo
	 L41VmudHoEbLqNR3b3IFsLFm75ScBTcAHflORKqvTzs26wFdHjUI5rZVaTD5qjlw8kyDU
	 owyKojIe/ua6sDB734/U8iDHkcVXkSz+IrmX0/aGCtsHuk/JCUEHDx+nYXuVP0gM8kgmY
	 dgIouvIEOjmF8HalMfLeBju8MtuX9gZM+dnhmjjuAJAAXMcWZg/us5lFXzTeUUe9Vtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289571;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Uq02kOquAOycfqIVscARqM081WFflsuSw0ASKz2tDkU=;
	b=pXGjNTXJ1mnKySlmNA7M5nOdBAsGwxmugMuajcPkWrcL4Q4DLhWTEwLEDum402IumMBH
	 4oKr8lf0U1woWytp2L7ybHFh+dK/+sqfp8gJa56iLNotuKyEj2H9n04tkIZq6/bXWRRq7
	 TnIxsoPRXClPFQZeObY6YztZ0xPtxQ3imFrwbOGTB90meZERqUEgrAiP7GlzNFeUCO+i8
	 HMMACgQD3BdTVuvj5YeZJ3VagBHLeBqEMyd9FqTjVm5fJojO6I7HRpAR5Q1wcWEIwHS0O
	 0YBzCeMC5ztjPUQiEFS0aQ4nQjE6KVWiWh/Jfw4gAblwNvfXNSOkYj+cDjgGwfrpbaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PpLMuy1m;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53447606A31F
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 23:06:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53447606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PpLMuy1m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797289571; x=1828825571;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Uq02kOquAOycfqIVscARqM081WFflsuSw0ASKz2tDkU=;
  b=PpLMuy1mg3jCZN12N0T6te0sXkWPYyOGK1ucmcoV9xH6dIIwhZJaAei1
   8jBJ0caZ99861YCL7V+52LkqSu3PNG7gW9YNp3xpUSUMLDoFF0JqV34RL
   X0kU4fVZwXiWodDZVEguQK44oGa2QC/spI2TRE9+Ar6zj8UzSgk+oDjJY
   BxoN6lQG0GRaLx6uxofMG2QHYDN4yWjDdM5/DMMT3StRscw/7xjT+nIXR
   6ADZ6u6vdQzeHmrBmkvm3cTiVeh3BtuMtyhy0CLvM5G+D96EJIYUZlv4m
   00H1YjnBaacnv7fKPqBYwbAsA1VLoZwXJ8M0uWUMZZkgbP6+L23P0kEOf
   g==;
X-CSE-ConnectionGUID: 8CXbESA4Q3m4wwb5Wu7B1A==
X-CSE-MsgGUID: 4NBQGEAvT72iF/amKr8AQQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6185880"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6185880"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 15:06:10 -0800
X-CSE-ConnectionGUID: /IfmPWUUQLqhhj2VlOXisg==
X-CSE-MsgGUID: s6M4mEhKSv+iP6/20WhLrg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16988930"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa009.fm.intel.com with ESMTP; 14 Dec 2026 15:06:08 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdF7M-00000000Hup-3fcj;
	Mon, 14 Dec 2026 23:06:04 +0000
Date: Tue, 15 Dec 2026 07:05:24 +0800
From: kernel test robot <lkp@intel.com>
To: carina.deaconu@ens-lyon.fr, netdev@vger.kernel.org
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	thomas.begin@ens-lyon.fr, jhs@mojatatu.com, jiri@resnulli.us,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com, horms@kernel.org
Subject: Re: [PATCH net-next v2] net/sched: fq_codel: choose random fat flow
 to drop from, if multiple are equal
Message-ID: <20261215070049.GGMUTIC4-lkp@intel.com>
References: <20261211181054.3255-1-carina.deaconu@ens-lyon.fr>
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
In-Reply-To: <20261211181054.3255-1-carina.deaconu@ens-lyon.fr>

Hi,

kernel test robot noticed the following build warnings:

[auto build test WARNING on net-next/main]

url:    https://github.com/intel-lab-lkp/linux/commits/carina-deaconu-ens-lyon-fr/net-sched-fq_codel-choose-random-fat-flow-to-drop-from-if-multiple-are-equal/20261211-191054
base:   net-next/main
patch link:    https://lore.kernel.org/r/20261211181054.3255-1-carina.deaconu%40ens-lyon.fr
patch subject: [PATCH net-next v2] net/sched: fq_codel: choose random fat flow to drop from, if multiple are equal
config: loongarch-allmodconfig (https://download.01.org/0day-ci/archive/20261215/20261215070049.GGMUTIC4-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 432a0c601f9dbe23e4409593f687fb4d472f7c53)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215070049.GGMUTIC4-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215070049.GGMUTIC4-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> net/sched/sch_fq_codel.c:169:23: warning: variable 'drop_idx' is used uninitialized whenever 'for' loop exits because its condition is false [-Wsometimes-uninitialized]
     169 |                 for (i = first_idx; i < q->flows_cnt; i++) {
         |                                     ^~~~~~~~~~~~~~~~
   net/sched/sch_fq_codel.c:183:19: note: uninitialized use occurs here
     183 |         flow = &q->flows[drop_idx];
         |                          ^~~~~~~~
   net/sched/sch_fq_codel.c:169:23: note: remove the condition if it is always true
     169 |                 for (i = first_idx; i < q->flows_cnt; i++) {
         |                                     ^~~~~~~~~~~~~~~~
   net/sched/sch_fq_codel.c:145:29: note: initialize the variable 'drop_idx' to silence this warning
     145 |         unsigned int pick, drop_idx, i, threshold, len;
         |                                    ^
         |                                     = 0
   1 warning generated.


vim +169 net/sched/sch_fq_codel.c

   137	
   138	static unsigned int fq_codel_drop(struct Qdisc *sch, unsigned int max_packets,
   139					  struct sk_buff **to_free)
   140	{
   141		struct fq_codel_sched_data *q = qdisc_priv(sch);
   142		struct sk_buff *skb;
   143		struct fq_codel_flow *flow;
   144		unsigned int maxbacklog = 0, first_idx = 0, ties = 0, pos = 0;
   145		unsigned int pick, drop_idx, i, threshold, len;
   146		unsigned int mem = 0;
   147	
   148		/* Queue is full! Find the fat flow and drop packet(s) from it.
   149		 * This might sound expensive, but with 1024 flows, we scan
   150		 * 4KB of memory, and we dont need to handle a complex tree
   151		 * in fast path (packet queue/enqueue) with many cache misses.
   152		 * In stress mode, we'll try to drop 64 packets from the flow,
   153		 * amortizing this linear lookup to one cache line per drop.
   154		 */
   155		for (i = 0; i < q->flows_cnt; i++) {
   156			if (q->backlogs[i] > maxbacklog) {
   157				maxbacklog = q->backlogs[i];
   158				first_idx = i;
   159				ties = 1;
   160			} else if (maxbacklog > 0 && q->backlogs[i] == maxbacklog) {
   161				ties++;
   162			}
   163		}
   164	
   165		if (ties <= 1) {
   166			drop_idx = first_idx;
   167		} else {
   168			pick = get_random_u32_below(ties);
 > 169			for (i = first_idx; i < q->flows_cnt; i++) {
   170				if (q->backlogs[i] == maxbacklog) {
   171					if (pos == pick) {
   172						drop_idx = i;
   173						break;
   174					}
   175					pos++;
   176				}
   177			}
   178		}
   179	
   180		/* Our goal is to drop half of this fat flow backlog */
   181		threshold = maxbacklog >> 1;
   182	
   183		flow = &q->flows[drop_idx];
   184		len = 0;
   185		i = 0;
   186		do {
   187			skb = dequeue_head(flow);
   188			len += qdisc_pkt_len(skb);
   189			mem += get_codel_cb(skb)->mem_usage;
   190			tcf_set_qdisc_drop_reason(skb, QDISC_DROP_OVERLIMIT);
   191			__qdisc_drop(skb, to_free);
   192		} while (++i < max_packets && len < threshold);
   193	
   194		/* Tell codel to increase its signal strength also */
   195		WRITE_ONCE(flow->cvars.count, flow->cvars.count + i);
   196		WRITE_ONCE(q->backlogs[drop_idx], q->backlogs[drop_idx] - len);
   197		q->memory_usage -= mem;
   198		__qdisc_qstats_drop(sch, i);
   199		qstats_backlog_sub(sch, len);
   200		WRITE_ONCE(sch->q.qlen, sch->q.qlen - i);
   201		return drop_idx;
   202	}
   203	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
