Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=61.135.153.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018603;
	b=vKfFAjl9aKBjNKQ3Hj6L7Bp2j0MPl9xM6JmYqmYT8uIhmXK5mBM8TISyMBAZfoLvtXfy
	 Am5WwX1qd9SBIV25QeycAWk49Ge/vdf/siBsdXSZ93hKx9+OkpDuHs4pjJfMNm4+eGhbG
	 jFnr9xnPN9Z6Nw/qtreXe5OmxBKkUec6ZUjgcwO/HcWiTyf0u1mMJtCBhLbRa43rrwNOF
	 v/t0+laucKLYqVQNBUyesPmPlgzGsGeRYzYu0ZFQvuLM9l+Nwiff4DL/yAI8UefYtSEcy
	 0dr0N/nxDDSKElP4bGVz3bYZzp8QtM08EgpQyuZF366kZFmXcBAD7A1XGnmsDbUezWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018603;
	h=DMARC-Filter:DKIM-Signature:X-SMAIL-HELO:Received:X-Sender:X-Auth-ID:
	 X-SMAIL-MID:X-SMAIL-UIID:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=D7yB4uK+pFpdYpEP7dnIogYRiumvdsPBxdPyh48MtkQ=;
	b=FofUK7Iuf38kKDy5Wol6modu8c/SFV8jV63SUeJrH8qTl0VqF0qhLUbfCdSWU4NOg+HH
	 jYvi1ysnGWXcrRhJQFwM+8znTdf/IelQzWbygCkHGEkzktRKh9qPQNMGCbCwMFCCGkRbL
	 dlJWUWGkvm1IW0/mX6e8/uNo4ypi7KyDDj6nXDjn+93tkLadC0ufpahI0a5f+jKvUqghB
	 1I7PV6CQmZknFLAU6U85f1E7NeFA7pZ129ztHIpB3E3x7F7bnPTBXvZceehW70MsYBYhh
	 J7nnXhuB6GShKkiWEAtxEQRM5QCxv1TP7FWf8v8Wf4cXnS1SypOg8bykJQ1y1dZlRyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sina.com;
	spf=pass smtp.mailfrom=sina.com;
	dkim=pass header.d=sina.com header.i=@sina.com header.a=rsa-sha256 header.s=201208 header.b=SJoYXbOL;
	arc=none smtp.remote-ip=61.135.153.162
Received: from smtp153-162.sina.com.cn (smtp153-162.sina.com.cn [61.135.153.162])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CFA5606A680
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 09:36:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CFA5606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sina.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sina.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=sina.com header.i=@sina.com header.a=rsa-sha256 header.s=201208 header.b=SJoYXbOL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sina.com; s=201208; t=1798018599;
	bh=D7yB4uK+pFpdYpEP7dnIogYRiumvdsPBxdPyh48MtkQ=;
	h=From:Subject:Date:Message-ID;
	b=SJoYXbOLbywPoa1l0d1mUuI3AqKAJdnOgsPx+qnHNNyg2U0U/CLv4GL39SumqLUzG
	 vF/RRXhFMn2o3zCaMYEfddBYv2B7TQM2B8tcXkTeIFY+l+IapKh8jLjKIToT5t25km
	 OX6VKFnsHOyc45qL+JN5PnT/TQ2GhqDkmYm3Xhp4=
X-SMAIL-HELO: localhost.localdomain
Received: from unknown (HELO localhost.localdomain)([124.64.22.164])
	by sina.com (10.54.253.31) with ESMTP
	id 6B2B961B0000330A; Wed, 23 Dec 2026 17:36:30 +0800 (CST)
X-Sender: hdanton@sina.com
X-Auth-ID: hdanton@sina.com
Authentication-Results: sina.com;
	 spf=none smtp.mailfrom=hdanton@sina.com;
	 dkim=none header.i=none;
	 dmarc=none action=none header.from=hdanton@sina.com
X-SMAIL-MID: 5135066816127
X-SMAIL-UIID: 3320B24B7BCE4A74910CD62CF2E57B3A-20261223-173630-1
From: Hillf Danton <hdanton@sina.com>
To: Francois Romieu <romieu@fr.zoreil.com>
Cc: Yang Wang <wangyang25@otcaix.iscas.ac.cn>,
	Jedrzej Jagielski <jedrzej.jagielski@intel.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] net: sis190: replace smp_rmb() with smp_mb__after_atomic()
Date: Wed, 23 Dec 2026 17:36:17 +0800
Message-ID: <20261223093617.666-1-hdanton@sina.com>
In-Reply-To: <20261222220132.GA762178@electric-eye.fr.zoreil.com>
References: 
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

On Tue, 22 Dec 2026 23:01:32 +0100 Francois Romieu wrote:
> Yang Wang <wangyang25@otcaix.iscas.ac.cn> :
> > In sis190_start_xmit(), the queue-stop check executes netif_stop_queue()
> > followed by smp_rmb() and a re-read of tp->dirty_tx. Because
> > netif_stop_queue() sets the stop bit via an atomic RMW while the
> > following read is ordinary memory, a store-load ordering barrier is
> > needed rather than smp_rmb().
> > 
> > Replace smp_rmb() with smp_mb__after_atomic() to match the standard
> > Dekker queue-stop protocol.
> > 
> > Found by static analysis and manual code review. Not triggered at
> > runtime and not tested on sis190 hardware.
> 
> I am not completely convinced.
> 
> Can one of your analysis tools send a sample of real world generated
> machine code exhibiting a plausible inversion of netif_stop_queue and
> netif_wake_queue ?
> 
> The barriers are here to sync the indexes read/write between different
> contexts.
> 
> smp_mb_after_atomic may be needed if some queue operation could be
> missed between different cpus but it would be a different problem.
> 
See NeilBrown's comment [11].

[11] Subject: Re: [PATCH] sunrpc: fix lost wakeups when stopping service threads
https://lore.kernel.org/lkml/179348338213.447095.12525891242476966502@noble.neil.brown.name/
