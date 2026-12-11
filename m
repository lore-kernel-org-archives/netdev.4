Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004849;
	b=WnrPCVc4ju7t6Zsms85CMSyKfLwvOG0DhXvrBP8VCCFui5x2ujsacpAWzeqc5scPWycE
	 TTSsnC5czBCuDaMGefhETcQ5Z7OJknUvMhamox0NAMkak/3e+7H9gqKDNQleVcuUfYMlO
	 YAwRJsGQtxZyh87XIKu0rS/0YKGNjIIFFGYo0ZJz2OOl6PyHxKNk1k/k5rJGzjkyOMY0B
	 QbIad8EUrF58TXZBMBQrrHZe4dO1yKLzy4L06f/SPKcFGhrYvd26Aq30UvYQfmoa2804X
	 RLJpJtpdY86oN6jSZUMiOmjuQR4NZBO2A4XKy/+rL4QWWq1H6tG6fE4+dTSru/6EJ3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004849;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=hn+Hw149XQ1ENYCxxC+0rKK7Fu9tZnjB5/DDvy8rwmU=;
	b=i6sdHn2ZdBDJ4DvOuUL7t62DGx/iipJV2CLRsDKhKHllSm/38eDw55GV5hi/Ga//o7Zp
	 bEISs0v3j0+7H2fHtmxueTjHFNO9rV39D0TuEowRY8xwSPAF34TbWSPJW+xE/aamiQm2v
	 tfGoL6Y9l4EDW09v9H2RMhm8QY2R7CSzxRtyEsaIu30U0MRJ5cQkjxhz/8mbh77tz5Yaf
	 SnX/4QTZ8+IxgcIdvkcHHiZ6HHHMqVif66e05qU87QBIjuWo4ffiMgkrmDLOqFHYaRJ8R
	 kq4pmCpxj/3qYRkiPCBuwxMCPisRnKQ70ZXBDNzqgvPzP62NBFfWaW85ucm5xQovZCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PTBjbUCJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6CA3606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 16:00:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PTBjbUCJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 426AA1F01565;
	Fri, 11 Dec 2026 16:00:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797004849;
	bh=hn+Hw149XQ1ENYCxxC+0rKK7Fu9tZnjB5/DDvy8rwmU=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=PTBjbUCJGMXvlIsH1WqKSdUCQmfrJ7M26I+3jMqx4XRgTPUMW1fWu4ULdSrYP7fyf
	 iOClarVAmEcYtsYgg4ckE44L/UjCyTOjqWCT9sO0eGbfIGE5Nc6MIm5LiRdddxT7pH
	 VzDb2s8UM1YGECfLWyhI/31TMsAMGCpTc25+pLC5wm6EJWvDEbfzpANz7EbD+3NB+d
	 k+Q0dYUX2OHk60drlQEHHIEezb/iOrliGC23DF9O/9AdaI5n/kYt3hagVtWUWyqfho
	 31L/KtGUGTUe9tukYJCLcGnwVqQi1lkjBSarka7ob81YM1j7lwNZu91JbTo4EzICBX
	 3evvskDyukOzQ==
Message-ID: <eb151948-d2b7-4962-aacb-96afcce856c6@kernel.org>
Date: Fri, 11 Dec 2026 09:00:48 -0700
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iproute2-next 0/3] tc: remove the ipt ematch and the
 xtables dependency
Content-Language: en-US
To: Stephen Hemminger <stephen@networkplumber.org>, netdev@vger.kernel.org
References: <20261208163548.25162-1-stephen@networkplumber.org>
From: David Ahern <dsahern@kernel.org>
In-Reply-To: <20261208163548.25162-1-stephen@networkplumber.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 10:35 AM, Stephen Hemminger wrote:
> While working on iproute2 cleanup, AI discovered a pre-existing bug in ipt
> ematch support. The ipt ematch aborts in free() on first use when linked
> against libxtables 1.8.11 or later (which is present in current mainline
> distributions). This means ipt ematch has been broken since 2024.
> 
> Rather than fix a feature nobody has noticed is broken, this series
> removes it, which also lets tc drop libxtables entirely.
> 
> What happens
> ------------
> 
> 	$ tc filter add dev lo parent ffff: protocol ip prio 1 \
> 	      basic match ipt\(-m limit\)
> 	free(): invalid size
> 	Aborted
> 
> em_ipt.c points both .orig_opts and .opts of its xtables_globals at
> the same static array, and xtables_set_params() hands that struct to
> libxtables as xt_params. xtables_merge_options() ends by calling
> xtables_free_opts(), so the first option merge frees a static array.
> 
> This worked originally: xtables_free_opts() used to skip the free
> when .opts and .orig_opts were equal. A fix for an ebtables memory
> leak dropped that test and took em_ipt with it:
> 
> 	commit 933e605154c439218f73f48b028abbeed336c3c5
> 	Author: Phil Sutter <phil@nwl.cc>
> 	Date:   Wed Jan 31 18:08:43 2024 +0100
> 
> 	    xshared: Fix for memleak in option merging with ebtables
> 
> That is in iptables v1.8.11, released Nov 6 2024. iptables itself
> only sets .orig_opts and leaves .opts NULL, so it was never affected.
> 
> Scope
> -----
> 
> The crash needs match->x6_options != NULL, otherwise merge_options
> returns early before the free. Of ten common matches surveyed, nine
> abort (limit, conntrack, policy, mark, udp, state, comment, addrtype,
> multiport). Only tcp survives the free, and it is then rejected for
> lacking x6_parse. There is no usable invocation on a current
> libxtables.
> 
> Why remove
> ----------
> 
> Fixing the free is a one-liner, but it would only expose the next
> untested layer. 1.8.11 came out in November 2024 and the distros
> carrying it shipped through 2025, so the ematch has been aborting on
> every new install for about a year with no bug reports. That is a
> fair signal there are no users left. 45dc1046 ("remove support for
> iptables action") already set the precedent for retiring the iptables
> integration.
> 
> Removing it has a payoff beyond deleting dead code: em_ipt was the
> only real consumer of libxtables, so tc stops linking it and the
> bundled include/xtables.h can go.
> 
> Patches
> -------
> 
> 1/3 removes the ematch: tc/em_ipt.c, its Makefile lines, the
>     ematch_map entry, and the tc-ematch.8 section and example.
>     TCF_EM_IPT stays in the uapi header, which is synced not edited.
> 
> 2/3 drops em_ipset.c's #include <xtables.h>. It uses nothing from it;
>     only the in-tree uapi headers ip_set.h and xt_set.h are needed.
> 
> 3/3 retires the dependency: deletes include/xtables.h, removes
>     check_xt() and TC_CONFIG_XT, and drops the now-dead IPT_LIB_DIR
>     conditional. Kept separate because it is a user-visible build
>     change: ./configure stops printing the IPT line.
> 
>     Note check_ipset() becomes unconditional. It was gated behind a
>     TC_CONFIG_XT grep, but it only compiles against the in-tree uapi
>     headers, so leaving that gate in place would have silently
>     disabled em_ipset along with the xtables probe.
> 
> Testing
> -------
> 
> Built with libxtables-dev 1.8.13 installed, so TC_CONFIG_XT:=y and
> em_ipt.o was genuinely compiled before the removal. Verified the abort
> first, then after the series: clean build with no warnings, ldd shows
> no libxtables, ipt is rejected with Unknown ematch "ipt", ipset still
> parses and reaches its runtime check, ./configure still reports IPSET
> yes, and tc-ematch.8 renders with no groff warnings.
> 
> Stephen Hemminger (3):
>   tc: remove the ipt ematch
>   tc: drop the unused xtables.h include from em_ipset
>   tc: retire the libxtables dependency
> 
>  configure               |  47 +---
>  etc/iproute2/ematch_map |   1 -
>  include/xtables.h       | 598 ----------------------------------------
>  man/man8/tc-ematch.8    |  15 -
>  tc/Makefile             |  18 +-
>  tc/em_ipset.c           |   1 -
>  tc/em_ipt.c             | 207 --------------
>  7 files changed, 4 insertions(+), 883 deletions(-)
>  delete mode 100644 include/xtables.h
>  delete mode 100644 tc/em_ipt.c
> 

applied to iproute2-next
