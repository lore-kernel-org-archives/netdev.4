Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798505296;
	b=JCZ8lh4ZilSrmF2ghhqTL7ruHf3cnzWz5+rfsBFb72RIrszkHioPj4WqSZGaH81myoxg
	 ngQQEt+IujTodWp+lHBJYY2viEiXxLty3rYR490f3dA6CrarIZRhHHmEExKFT0H9YuedZ
	 OsGwdSRsSFdhM5fRW8hgjb2+tabx2U8s2DCIg08L6ndnABVlCunvA2AnVnnNFHUci8gz6
	 FF/ZFGrTqqWgxYSJ7hT1QYjYpyjdmHJtd7vyLcWtxh3e9T68p7Jeylmf+JiZTOHVb7lR2
	 qE3d41LdIojSHcOXejTwbmS5Jk3J0GYtknFxqIEKcKqXiLHoZKvv3rbskzMV5KgIPDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798505296;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zINY+qYE7dShIGwHxdywrioCISh0OGE9TKQnPj+xFss=;
	b=YWhgJb/XFNmTEjpE1YjppYu+Zs5Nmq851aXvB1dOz3B+KpV8i7feUeCZtF/rk/VhXBhE
	 yG89CEJYAjFH6rWSnsLnkeA0JG4KQ43DRw/DOrz8BWHWaWACaZMnwVTFOiS2ItWCkSenm
	 w414FDgGhAsGtCbePrGkDdOB60P7GqttwV1f+JuepMaZpOQkwAZD8IFeY7Lo8YlAS3Z6z
	 PKFaG1Cut8+hBX9QmT5MS9h3xcDV8qK5XZCvbcjzkHJItu1zngAEfduGq/RLxPkyNMF5K
	 B0ff+y65YBFyuVt062y7AlkUHANh3lJ2owrN1diKjWT+97b3J3er9CenQhNkYlGJL4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HnW7yQ7J;
	arc=none smtp.remote-ip=95.215.58.47
Received: from out-47.mta1.migadu.com (out-47.mta1.migadu.com [95.215.58.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1991A606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 00:48:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1991A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HnW7yQ7J
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Krzgyd4aL+rAY413skKhTpJzTtbPw/g5pMFyiORe2vc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798505293; v=1; x=1799110093;
 b=HnW7yQ7JF+zuSAL1bKH0/v1LAAwkkeEu8H3nBVO1jERQM3dF0goGmtZTiazebHW0NLzGi0Kt
 OYT7RJOgfZVPyu9bAWCucRaiIbanbQyoTBKjEeIBZhvZMoGc4ZGu41oSS9X2mh/izqhKQIT8hQG
 jwqYbG8O1G53IIEzFY8znZYc=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 6be68e48f14018cf;
	Tue, 29 Dec 2026 00:48:13 +0000
X-Mizu-Trace-ID: 6be68e48f14018cf
X-Migadu-Flow: FLOW_OUT
Date: Tue, 29 Dec 2026 08:47:58 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Lee Keon-Hyeong <leegun25@proton.me>, netdev@vger.kernel.org,
	bpf@vger.kernel.org, Andrea Mayer <andrea.mayer@uniroma2.it>,
	"David S.Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Stefano Salsano <stefano.salsano@uniroma2.it>
Subject: Re: [PATCH net v3 2/3] seg6: fix transport header after End.BPF
 decapsulation
Message-ID: <azMDPiCKCK1e5NFb@fedora>
References: <20261228163024.2263747-0-leegun25@proton.me>
 <20261228163024.2263747-2-leegun25@proton.me>
 <azIeL5JlHHRAHGet@fedora>
 <20261228142409.4364e851@kernel.org>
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
In-Reply-To: <20261228142409.4364e851@kernel.org>

Hi Jakub,
On Mon, Dec 28, 2026 at 02:24:09PM -0800, Jakub Kicinski wrote:
> On Mon, 28 Dec 2026 16:30:39 +0800 Hangbin Liu wrote:
> > > Fixes: 486cdf21583e ("bpf: add End.DT6 action to bpf_lwt_seg6_action helper")
> > > Link: https://lore.kernel.org/r/179789762672.3133.8399021972368326013@kernel.org  
> > 
> > Please use the `Closes` tag for the report link. The `Link` tag is added
> > by the bot for your patch link.
> 
> I don't think there's a hard rule like that, Link is fine. 
> Closes is a pre-AI attempt to automatically track when fixes
> appear in the tree. IMO it's unnecessary burden on developers.

I got the info from Documentation/process/submitting-patches.rst

```
In case your patch fixes a bug, use the 'Closes:' tag with a URL referencing
the report in the mailing list archives or a public bug tracker.
```

But there is also a paragraph about using Reported-by,
```
The tag should be
followed by a Closes: tag pointing to the report, unless the report is not
available on the web. The Link: tag can be used instead of Closes: if the patch
fixes a part of the issue(s) being reported.
```

So yes, looks Link is also acceptable.

Thanks
Hangbin
