Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004789;
	b=ilIMrk7pxKLLTeKK0r2tgBmslMVG8FtFODxBEsExW17WHvA9puxNK3O4CjNdn5jpFKp4
	 7ucxrEj6z6XOfSfiB/tULa8jjvYeITSp3AiwDxRb/WaG8mfK5R2AS7OF8xo2Os0eu+VNB
	 rMY3TwDC7DUufk0c8Rog2X+TMIXc6hRuDTkZpDAWVopTOnnCaqCAnM2pScYgr5avJ/8BC
	 Jfz6jrL3ncj17qAMQb/mpLUug4ikO/izTBRgRrMdNuGDc1obgZ1YhvpQe/pSPOuy3o0Sr
	 f5T39GOVG7DIEDpfF1MQiT7aSjrvRbAP41BU8EEcB5wCammF4ryNrh4dFRl+vRa1WOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004789;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=l/ayxvwkCpChbHmVYB2jLmqzVI4YggiAWLh6lAJbhhc=;
	b=de0Sb3kOUeyzWJ/CL8B3j70hPoGihHOEka5tHQeVafHEIxfyVd3tbnCAwNkWCWfA1JtQ
	 FEv1k3iAHGlMBrohpARg/XKnByX5BFQ+FaxFrhPOpYV71LXW9gC/8CRnwZt1ht9QZ4xlx
	 J+47cLsU8rld270YhfXVfS7lsWWTR+Zom7Jj0UT6Z5rUn6CWDS9q9px/8sROsCXvCrBgh
	 oROJPtBXLVMRQVStvz+YywcUx2mdzrfqcInF24tkNy+f4UCP3+ZPOSKzzqT+5sg/rOwc4
	 Ai3U7rsAEwTDetRXC+7o0ao3Zk76hVEn29izr5H+IIfDndFdNmwJtK+opSULlGhOouQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L8xS7V3k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EC8B606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 15:59:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L8xS7V3k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8C861F01563;
	Fri, 11 Dec 2026 15:59:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797004789;
	bh=l/ayxvwkCpChbHmVYB2jLmqzVI4YggiAWLh6lAJbhhc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=L8xS7V3k0VpAYupAePP2cc17k4sgWURfQXzUBX3UYhJDTtvzuJYOQ/tMtAirdoEab
	 Akiu9b6Zv6rt9ntEOENT7Lx+qm+AGb+I20StOzcRMqjgT1KeQhc/La7GjWc712PBqs
	 du930dHlu9RIzHuIt+wxjI5p42yIDNt4P6qHytJP+Y74EkHbUlpCRyPnMF/zkQGMUC
	 nuGdmRsK4ElhfbaxSIAIPKF5LjQn5+gkG1NDFF2QmojiIbB/iqC+eZ5rx8ISF8GeWo
	 eFLjZUM4GzYjku5SgpU9/7krxI6M3I+PrD90SqC/8XCa4Ns9f5I2Hf3jUj7qt3DYWs
	 MSp62+vfbHfKQ==
Message-ID: <a52dda10-39bf-4000-b954-06090a793015@kernel.org>
Date: Fri, 11 Dec 2026 08:59:47 -0700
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
Subject: Re: [PATCH iproute2-next v2 0/9] refuse out-of-range parsed values
To: Andrii Tereshchenko <opensource@andrii.net>
Cc: Stephen Hemminger <stephen@networkplumber.org>, netdev@vger.kernel.org
References: <3c88d843-f74b-4982-88c6-2bcf648348e6@mid.andrii.net>
Content-Language: en-US
From: David Ahern <dsahern@kernel.org>
In-Reply-To: <3c88d843-f74b-4982-88c6-2bcf648348e6@mid.andrii.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/4/26 1:35 AM, Andrii Tereshchenko wrote:
> v1 was a single patch against main. This splits it per review and
> retargets iproute2-next; the arpd hunk is dropped, since arpd is gone
> there. Each patch refuses one out-of-range value instead of wrapping
> it.
> 
> v1: https://lore.kernel.org/netdev/690d7a60-d4d8-473e-84a2-31bfbd74ec01@mid.andrii.net/
> ---
> An AI coding assistant was used; I reviewed and tested the result.
> 
> Each commit builds warning-free; the v1 examples plus two
> percent cases rerun on next/main with the same before/after.
> 
> Andrii Tereshchenko (9):
>   lib: check time, rate and size after the unit is applied
>   lib: range-check get_time_rtt after scaling
>   ip: refuse overflowing rtt and rttvar
>   ip: fix the encaplimit check
>   tc: tbf: refuse a limit that does not fit
>   tc: sfb: refuse malformed probabilities
>   tc: refuse malformed percentages
>   tc: hfsc: fix overflow and divide-by-zero in umax scaling
>   tc: refuse an out-of-range classid
> 
>  ip/ip6tunnel.c   |  2 +-
>  ip/iproute.c     |  7 +++++--
>  ip/link_ip6tnl.c |  2 +-
>  lib/utils.c      | 39 +++++++++++++++------------------------
>  lib/utils_math.c | 46 ++++++++++++++++++----------------------------
>  tc/q_hfsc.c      |  7 ++++++-
>  tc/q_sfb.c       |  6 +++++-
>  tc/q_tbf.c       |  5 +++++
>  tc/tc_util.c     | 17 ++++++++++++++---
>  9 files changed, 70 insertions(+), 61 deletions(-)
> 
> base-commit: 06b62d179bbb5b62cba965dcda48a613dbc59416

applied to iproute2-next
