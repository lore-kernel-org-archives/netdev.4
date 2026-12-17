Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506463;
	b=kc0QOxAMIrRhj78gJzEC/vnLDFLW5VuleyNxHZVz5mOTR+RyYPU0ls4737N2WzDz05rX
	 dTwNbEhiVzaOaf1bDEDJeyOfW01blkE990Xi/1HbR2aFTLGpeI111iT9bbkMQfDdciazs
	 cBPi/fMYC0O7ViFyx66mjr0b5tUgJz0DdPXXu/H+nEX9LzPuSNj0oebeLyXF8K84PxttJ
	 KOKzvV3JpqYl54ZAvFzM8AOh0ZarL8TgN5Cy8HD74DFY4f5ApO+XsK1omk+GcyauiliKb
	 fE40myxaGVd6s+rN13gxDAXGpw3g+JJFak+fSR49Kd6uQzSldZjTORp3k1f+VZSEckg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506463;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rHsanKHd/ISgHig8pB5Rb3ANIPiIBkUaEHyRkWOAxNg=;
	b=hIyqRhoVAc8lKNG9VCTK6L5w9xsGV23kckeHKoa8vQHuSjWcX9x8BkSWEoUk4Wo2qE6k
	 9aGJ1Ea+OEk7oRuIFg1raJ/NjkFwsxZ9h7HlDxX8P/ffhg3D7sc/veNG8uWPdVqo5hpYI
	 ywkcx/REyqWYTI4oahLcbptfWY+vg7TtOH70WwVM6AtXbnElN/rUq74JwRBRilzJIMauN
	 YNceHDiBAg/eU3DUSSgeyUy1ktjv719h6OV1KjzFsEhrsZjYB2N7rrCduQ5ejxTuGAUOD
	 O1MeysvGy3GDcrt59NvVuO5PpVdupsSi6YFqZ8raCcSNjOD9LeMit+A1XZDrkQ0UKdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CtFc4z5E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 367A4606A32C
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 11:21:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CtFc4z5E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04B191F00936;
	Thu, 17 Dec 2026 11:21:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506462;
	bh=rHsanKHd/ISgHig8pB5Rb3ANIPiIBkUaEHyRkWOAxNg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CtFc4z5EbTk8hVUWFH+GA/7iiR/I4h7tHjL7/bWdO5vNSy4n5warwpxrsLx0kZp7G
	 BWrjoyTesR9+YyIWJZ/mxFuAstdcSFHT5crrEYF2FelNlkykyEZriLBRxxA/yeDqVK
	 HX1bpYahAfXuvvfEijxNw/wIMkQvfMPvWiWO8yJ6nmxo9Bu03xeKtnjjNyBrJ2ChBf
	 dbxU97IV+eLw439RWNFasrGvgDSel6keizrqJikPRYY452akPJ99bGyNpnSJiY+7Ru
	 6ATjbXS9vzRnUQBMrH0JkaF4szPvp2T7nWMUV6HJhBgll4N75Hxugy07M3ITTD4+DU
	 ur00McB7hczMQ==
Date: Thu, 17 Dec 2026 11:20:58 +0000
From: Simon Horman <horms@kernel.org>
To: Anant Garg <anantxgarg@gmail.com>
Cc: netdev@vger.kernel.org, john.fastabend@gmail.com, kuba@kernel.org,
	sd@queasysnail.net, davem@davemloft.net, edumazet@kernel.org,
	pabeni@redhat.com, willemb@google.com, jiayuan.chen@linux.dev
Subject: Re: [PATCH net v3 0/3] net/tls: fix offload teardown on device
 shutdown
Message-ID: <20261217112058.GO192805@horms.kernel.org>
References: <20261210122938.75109-1-anantxgarg@gmail.com>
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
In-Reply-To: <20261210122938.75109-1-anantxgarg@gmail.com>

On Thu, Dec 10, 2026 at 05:59:35PM +0530, Anant Garg wrote:
> Thanks, Jiayuan. Patch 1 moves the fallback store into the locked
> loop. Patch 2 separates the TX and RX modes from the socket options
> and pairs RX mode publication with the lockless reader.
> 
> In QEMU/KVM with KASAN and lockdep, 8/8 netdevsim offload tests and
> 965/965 software TLS tests passed. Built with W=1, including net/tls
> with CONFIG_TLS_DEVICE disabled. The shutdown ordering was checked
> by source inspection.
> 
> The v3 revision was LLM-assisted.
> 
> v2: https://lore.kernel.org/netdev/20261208173113.144471-1-anantxgarg@gmail.com/
> 
> Anant Garg (3):
>   net/tls: update the TX fallback under tls_device_lock
>   net/tls: publish offload state inside device_offload_lock
>   net/tls: don't use the TX software fallback for RX-only sockets

For the series:

Reviewed-by: Simon Horman <horms@kernel.org>

