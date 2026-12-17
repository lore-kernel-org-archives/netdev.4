Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.207
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797469937;
	b=wUUbP2cLJMy53Ms/XSCxO8Wz3NYrWUdgiPP7l6PL9qqdll1uvP4Ii7UY8HN9oEnC4ZDg
	 q8+tzCdPBBeIJO638Cvzrbs2Y7KYHBv9f1d0LvvxZpvk+qmmLoiAACswIn6Ir/fYr9tor
	 hICdkcq8bGROlFp5VBmQCF9TayAgP9umb+mqyavlftCs0gzwAirfXhjYxaJ3yRa3ra6zB
	 nm7RWP5FkhS9/Ax4+h5To0rP5fXNjWYsvmg3Q0ViCUc/qMwx8lyu+X1PojuIRB3U1Yp/X
	 fyTlwuO5B4T0OFyqCKmyNivCjWbkjOqrpV5xHbyz+aqP1/np/HIzj8Dmjq1vmnyhOyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797469937;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=l6SIky73d1Xd478bCWQBaqKlP5FtVgupeCHWRHQIe3s=;
	b=YHHZZ16quoPAW1m1kiVNTwEYWzIAiobFMD39DuTHc3umbgDngHmGCFJV43pKYJ8mD4pO
	 2fiuMhDTr0KkXGGUMmioeQk04VJqEXGsCzzs9VjwIZQ1s4aDuwWflcI81Wp6zcB8nb5OW
	 ycOPxBPWEKxfwsCiI35i8inTpRj3BB6QHk1giz5GF0VciOrwd5UNjq6bJNKj+VTV+vxg7
	 uda8yuyRAKSi1XThOuf4U+XXRNH+Hun7NnXajB/DOrAdtOz4US4WO6R3QLnFcjQFbSMCs
	 VemNPlYXciaZOiHZAUyBbZ5kdj8Pcyksz777pZ/bLmlcDRvQktRxUscjeCqzAx0R5gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=r3sNguum;
	arc=none smtp.remote-ip=95.215.58.207
Received: from mta1.migadu.com (out-207.mta1.migadu.com [95.215.58.207])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28E14606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 01:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28E14606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=r3sNguum
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Gkbds1R42j9EzR7ZYpLRwOAUqhDm4SEZqsuNf5+5qyc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797469935; v=1; x=1798074735;
 b=r3sNguumPtmX4w/NZK57tdkvGy8uJOqw2YHlouA8CHyfe19ielMf49xfynwQJRLDrYWmoNTn
 pyjUJjkRKtT7Vo1tylkYuEOSMXL4ko4DLNebTbDQ4rXW/SSWV+f02p7r0lT0NSS34fNIncDROkw
 ZhKc5seu/ES77SpUGhti1d0o=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 5c0b27713816e7d9;
	Thu, 17 Dec 2026 01:12:15 +0000
X-Mizu-Trace-ID: 5c0b27713816e7d9
X-Migadu-Flow: FLOW_OUT
Date: Thu, 17 Dec 2026 09:12:07 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: netdev-bot+sashiko@kernel.org
Cc: sstamou@redhat.com, davem@davemloft.net, edumazet@kernel.org,
	horms@kernel.org, kuba@kernel.org, linux-kselftest@vger.kernel.org,
	netdev@vger.kernel.org, pabeni@redhat.com, shuah@kernel.org,
	willemb@google.com, liuhangbin@kylinos.cn
Subject: Re: [PATCH net-next v3] selftests: net: nat6to4.sh: clean up network
 namespace on exit
Message-ID: <ayM256VCGvU11Rde@fedora>
References: <20261215110149.39630-2-sstamou@redhat.com>
 <179742154379.3136.8403880183898524793@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179742154379.3136.8403880183898524793@kernel.org>

On Wed, Dec 16, 2026 at 11:45:43AM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The EXIT trap is installed even when `ip netns add` fails,
>   which contradicts the patch's own v3 changelog.
> - [Low] The patch fixes a real, user-visible bug: every run of
>   tools/testing/selftests/net/nat6to4.sh leaves a 'ns-peer-XXXXXX'…
> 
> --
> 
> selftests: net: nat6to4.sh: clean up network namespace on exit
> 
> This patch adds a cleanup() function and an EXIT trap to nat6to4.sh. The
> ns-peer-XXXXXX network namespace that the test creates is then deleted
> when the script exits.
> 
> > Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
> > Signed-off-by: Stella Stamou <sstamou@redhat.com>
> 
> [Severity: Low]
> Should this patch carry a Fixes: tag?
> 
> All lines of nat6to4.sh at the baseline come from the commit that added
> the test. That version ran ip netns add "${NS}" and never deleted the
> namespace. The script is listed in TEST_PROGS in
> tools/testing/selftests/net/Makefile, so every run of the net selftests
> leaves a namespace behind.
> 
> Something like this would help route the fix to net and stable:
> 
> Fixes: 567766954b2d ("selftests: net: add test case for NAT46 looping back dst")
> 
> > diff --git a/tools/testing/selftests/net/nat6to4.sh b/tools/testing/selftests/net/nat6to4.sh
> > index 0ee859b622a4b..8d275b6d78a61 100755
> > --- a/tools/testing/selftests/net/nat6to4.sh
> > +++ b/tools/testing/selftests/net/nat6to4.sh
> > @@ -1,9 +1,15 @@
> >  #!/bin/bash
> >  # SPDX-License-Identifier: GPL-2.0
> >  
> > +cleanup() {
> > +   ip netns delete "${NS}"
> > +}
> > +
> >  NS="ns-peer-$(mktemp -u XXXXXX)"
> >  
> >  ip netns add "${NS}"
> > +trap cleanup EXIT
> 
> [Severity: Medium]
> The v3 changelog says:
> 
>   v3: Set the trap after "ip netns add" succeeds, so a failed
>   namespace creation doesn't try to delete a namespace that was
>   never created.
> 
> Does the code do that?
> 
> The return status of ip netns add is not checked, and the script has no
> set -e. So trap cleanup EXIT is installed whether or not the namespace
> was created.

OK, set -e looks a good choice.

> 
> If ip netns add fails, for example with EPERM when run without root, the
> script keeps going. At exit, cleanup() runs ip netns delete "${NS}" and
> prints a spurious error.
> 
> If ip netns add fails with EEXIST because a namespace with the same
> mktemp -u name already exists, can cleanup() delete a namespace that
> this script did not create?
> 
> Would something like this match the changelog?
> 
>     ip netns add "${NS}" || exit 1
>     trap cleanup EXIT

And with this change.

Thanks
Hangbin
> 
> If a skip code is preferred instead, note that this script does not
> source lib.sh, so ksft_skip is not defined here.
> 
> [ ... ]
> 
> -- 
> Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215110149.39630-2-sstamou%40redhat.com
