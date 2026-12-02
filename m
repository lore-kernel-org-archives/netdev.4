Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223954;
	b=3bmAb9cj+ytozwCWcK1jQFHsZJM76CCZ1FT2+PYq79Q5k4raHommm997L1Uh68Iuipnz
	 BRCekUi4xoF8d7s5ZeIKuuirqCFKtNB2N6kQHI2KM4JwgvvDUyoFDPWMxKzpXTqAD9WFp
	 MHlPoQS1nuZS1sZJwwJMiWcBmzjJVdSKGViWa+e1NSTphn+W7vFLOmRJXFQRolSqOIDeV
	 yp2WU83EUj9aPBWAEUw6j5kqb3gMRqVbyN2j98lgKzMSapU46Fru1SivtPGitSbRU/6+3
	 YpRVxbY9s4impkmJd7OOkQkgBtxLr3BqiRORDji6lq78ptMDnpPr57d4fC3WKk7i1MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223954;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=oD+grjk4bSiIfUKGcr0Mjx3zIoK3W6ULCMvVnHbwYCo=;
	b=kgRcw5SeIuUkYnB5K1yq07hd9hZc99c3rwQU0gj+S6PbFmkrj7DOmPxSTZAsuzdAA+dI
	 97c6s0C2HaCENWAXHHyMwEH8VjgQcqbWRg6XVbA2QFW4gEgaw0/yphRsfuBssqseTciE0
	 wCyvTJ/3FMftuFtcEGnaKW5HrKqnlbzBxSGDNAeprozfDGPFpl7XzpNnbvMs27r0jxbNG
	 o4T0Oijddcy2sqLver0xtxe5tgJlKZhaNC1FvHYzIN+E7U7p/M6dXbO/krrfR0AROf+ez
	 ls+ag4W3hbm0lXEekOr6Wf9jsAk3Cw+X+Cvhbn+pjZTA5hdempbw0MW88DYvRYhPm9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RleQ3QF1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D269B606A31A
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 15:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RleQ3QF1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CBB01F0089A;
	Wed,  2 Dec 2026 15:05:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796223954;
	bh=oD+grjk4bSiIfUKGcr0Mjx3zIoK3W6ULCMvVnHbwYCo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RleQ3QF137xka0jEoXlmEYgw+uygUBfWzWtrNGaPwmKGXlNd/k+DqVm1pf01b+Sz6
	 SzWM1ddYheJyOPpYApYi3VVoKWMFFv8yJgCqfTOjOqy3OzcZ8s70h3u9XATbaFpkn2
	 pQiivPccMRxVjzS6zVNBsr+PcPkAcyF7AtDkpK22goQzA0ctn1Xb8ycqwiPMvKiYjf
	 Lq+3011TOddv5Q9mRDqbU2MdAUwYNBM/Cr2NoCTQ8YsABzWGN2F906Q8lCXOBR1jfX
	 CzWrZ6Sqp/BVNf3aAOX+SpHDfdz0Xeeen86ABDdq2V6aARhUvCtnyWxZk8Dwe3F0E0
	 J9/ywtmaBwMiA==
Date: Wed, 2 Dec 2026 15:05:49 +0000
From: Simon Horman <horms@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: 3596417740@qq.com, netdev@vger.kernel.org, davem@davemloft.net,
	kuba@kernel.org, edumazet@google.com, pabeni@redhat.com
Subject: Re: [PATCH] ipv6: reject datagrams that leave no room past the
 fragment header
Message-ID: <20261202150549.GA36956@horms.kernel.org>
References: <tencent_BE8DC9842FFF55349D2FCCDE456B9C6EB709@qq.com>
 <179559005040.3135.16330539313126668995@kernel.org>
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
In-Reply-To: <179559005040.3135.16330539313126668995@kernel.org>

On Wed, Nov 25, 2026 at 07:00:50AM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 1 · Medium: 2 · Low: 2
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] The fix is incomplete.
> - [Medium] The new rejection in __ip6_append_data() (`room <= trailer ||
>   room - trailer < need`) is stricter than the non-paged path needs, and…
> - [Medium] The commit message says 'The non-paged path is not affected:
>   pagedlen is zero there and the existing copy < 0 check returns…

Hi Dan,

The above appear to be legitimate concerns and I would appreciate if you
could provide some clarification.

> - [Low] The patch fixes a user-triggerable resource-exhaustion loop in
>   __ip6_append_data() (net/ipv6/ip6_output.c) that the author reproduced…
> - [Low] The new -EMSGSIZE rejection in __ip6_append_data() exits through
>   the generic `error:` label, not `emsgsize:`.

...
