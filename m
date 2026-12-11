Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004956;
	b=OAwDaPaYIcr3vZqdKfOdD9jgsJOySXhAYMEaCPyOfWAeaojYSKa9sgEBbx7TbDfpU2oZ
	 hmxNdTL2KL1E7fibKYM7HxoUs9BhCN3CjDxwXyBq40fZJaUJI2w26bSNR+v9aZOf02nQT
	 c0VPina3FrcXWWJ/8BhGzU/31ydw3yZGFG03YqXFtX3gOSTqK2wBVYN02D/EYVgD8+2L7
	 tkhQOB6Hn2RvnqvF3kXi8ILaitjeClpbP2HtDDO2tBO031s6vPauDpKaXny+g2GBDes04
	 HlQ3Bn4Dx1bZyHXIdu31+OK89nX2qfhFxhvc2ihWNV08t3dZrYs4EH+23cgeixXrPFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004956;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=rngExLgwDYFh8L1cwbI4J9ZJgaSW5QGiPmHTBt5R5c8=;
	b=PwD91E2w529XZOY4X7EIgIxFnxsk6FzqZzf4scrqOP12zqJbMps4W6gSOZbKBooiWy9u
	 0YxEmfxjlWas+ewrUBCIG0lOgUWajb/ElGu3uaJxE1MZi3hFA2fVecgiDKsZK+cO3rl2t
	 mnep2pha4s4X3TWM6LhfFLmZGyvWORuY9Jw8dCDX8ni9MMZ/mGmU8kVp3iWseIKl/+s+0
	 rqbjTLgfBbE6dWv769w1b593wWy6e7jhH699ewhsx7oCRq56upaSA57hgb1kAMnKyJOlK
	 AgiQcnMDzfCNBW3MKYaexQ8zruGpcJUi+o6dREbnak3uk0qRHAn3dT8njc39R4AKm0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oPei8CM6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE360606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 16:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oPei8CM6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37BC91F01563;
	Fri, 11 Dec 2026 16:02:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797004955;
	bh=rngExLgwDYFh8L1cwbI4J9ZJgaSW5QGiPmHTBt5R5c8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=oPei8CM6M4R9jcHqz0t5aYM/P75svqrjAGWSMYLpnuBTelu4cSzosN0T78qeqUqpE
	 i7W8ryy/CLkvvsRamiszrkU/MtG26OH6IGgZhPnsBFXqdoOILya1CQ3SRhyknuYjO+
	 lqZPRE0y2YRfqBHsVDol0+eSqbo5H4R6aljh8aV7+0x6/HHUFlursY6rfB9+5BFt0+
	 yQg9b9oP0Bjqzyh4RyV61XtiiOAwIpqNPTD+NZ5jW0JZw1Vf4IE+M4264NxOQZetYE
	 PcQ8uNHxae0q9i80iqLuuoTeklxlHezHwJiGQjLJ65OGcHhl5z5oGoTtXOVUdAjGJI
	 ox4B3dGzYsmmQ==
Message-ID: <d2d2abfa-1c42-4261-9604-f75f378ed909@kernel.org>
Date: Fri, 11 Dec 2026 09:02:34 -0700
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
Subject: Re: [PATCH iproute2 0/5] reject rates, sizes and times that overflow
 or are NaN
Content-Language: en-US
To: Dave Seddon <dave.seddon.ca@gmail.com>, netdev@vger.kernel.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Jamal Hadi Salim <jhs@mojatatu.com>, Eric Dumazet <edumazet@kernel.org>,
 Odin Ugedal <odin@uged.al>, Jay Vosburgh <jay.vosburgh@canonical.com>
References: <20261203064014.2272012-1-dave.seddon.ca@gmail.com>
From: David Ahern <dsahern@kernel.org>
In-Reply-To: <20261203064014.2272012-1-dave.seddon.ca@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/2/26 12:40 AM, Dave Seddon wrote:
> get_rate64(), get_time(), get_time64() and get_time_rtt() convert a
> parsed double to an integer with no range check, and the first three
> also accept NaN. get_rate() and get_size64() have a check, but after
> the conversion. Test before converting in each (patches 1, 3 and 4).
> 
> Patch 2 stops get_size() reading the size after get_size64() fails.
> Patch 5 checks rtt and rttvar in ip route, which are scaled after the
> parse.
> 
> Patches 1, 4 and 5 have a command that shows the problem on current
> main; the one in patch 3 needs a sanitizer build. The read in patch 2
> has no visible effect, as every caller tests the return value; clang's
> static analyzer reports it.
> 
> Every command in the commit messages was run as written on current
> main. A build with -fsanitize=undefined,float-cast-overflow reports
> all six conversions on current main and none with the series applied.
> The seven parsers were also compared with an independent model on
> 29094 generated inputs, on x86-64 and on arm64 (qemu-user): with the
> series they agree on every input.
> 
> clang-tidy, the clang static analyzer, cppcheck and gcc -fanalyzer
> report nothing new on the three files changed. With the series, the
> parsers also ran clean under MemorySanitizer and libFuzzer.
> 
> Dave Seddon (5):
>   lib: get_rate64: reject overflow and NaN
>   lib: get_size: do not copy the size out when get_size64() fails
>   lib: test for overflow before converting a rate or size
>   lib: reject a time that does not fit the result type
>   ip route: reject an rtt or rttvar that overflows when scaled
> 
>  ip/iproute.c     |  6 ++++--
>  lib/utils.c      |  9 +++++++++
>  lib/utils_math.c | 18 +++++++++---------
>  3 files changed, 22 insertions(+), 11 deletions(-)
> 

these no longer apply to iproute2-next. please rebase. thanks
