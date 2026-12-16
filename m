Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410365;
	b=guJqEeBeADc4h7NZT3Pvck9z+Khj1CdbAqVivwRaTOvLgbSRHnoesjTU8kZT51QASvaD
	 Ga4nUjfOBTgjpw7GseCarWCSVJ1c3TInq30HB40QcLj+s5fjpcQ8Di1tFrQPZeVgOqXX3
	 fAf/RYkTgqFY5kC/qEPMmZy3xeUj5PH34HfXTkB68Msg+vb5+UhG8rajALRgdlWz3sLdp
	 NDqpdv0NYu1ZfgaZ5gL1C27V6LsjYeMhygN50fARUR8Eipprj7id09TMnW5HelVrKD5rQ
	 Lj/nPNunWK/HQoL6pghFXqVJ7XZ4iYdrIMEDDp8E9y3+fcecsci3egBCGl0u34IXj9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410365;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DB07NsZsr0P+8PZexVIcA2vzrgWr6IhxBtVy8TG1XRQ=;
	b=ssUdG/SuLg7Iav65Sz9jdEYE1eCmO0u7hV3UEkaVxiD5cwkxpzaFDD53j05ab7i93sOF
	 Qoxt+3NMvLs9FPnQOTyUwfvODAnwwspAsZlWeeUeCjbsJNTeDv6Qo60jBJB7e0szU+9OS
	 rLcHD0H1T7kMtsKr3ibXFG/rqywFCmKRSxLQKsYi5kRWkYeZy74M1ihSrdUnaL48XT+sL
	 okNx/UTg3ax9ecnhxJsrZb8dJSWYu7UQ0ATIwIHMqaHPBwzbWfHVei+QIZlkG51FykX7C
	 imMoeGvoQJVm9uEEu6szdIjnDtyCwuUk6FIu5byb4FpIcM/GRfjriJ2ztZvgYE5iQow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V5KhK1Iy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F969606A31F
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 08:39:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V5KhK1Iy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 012681F00936;
	Wed, 16 Dec 2026 08:39:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410365;
	bh=DB07NsZsr0P+8PZexVIcA2vzrgWr6IhxBtVy8TG1XRQ=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=V5KhK1IyTsp6D97/SbKt3HRc7xr0FLt9Zsz78xcKZE2ml/quZMFxjP2RHNqlKkez3
	 w+gbeuzSIIyr4f/FZKWj1k8ZM1r40VazfnTp6/lJr5UXCHZbjAYIPCVm1KE3PVwvlO
	 BRcoGtGGvjMdIl7hNRJqSt6Dw3fytqCXwaMQrLXQz+/6WOmbJpWnbY4xGsnuhj6ecz
	 NR1ZjpRYSfekLH4QWWzjQeh6p7T6lDpsf2C0Adrh30S7F7bv3T+KhpKtkf5MqBKEZY
	 XjKva5tr15D39DZPgcCookBJJW1Xf1Yn2lIEP4uifZ4toHmCu9+Ve7XtgFgiiQ2Lf9
	 5+uGIK1xCKW/w==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: netdev-bot+sashiko@kernel.org, maciej.fijalkowski@intel.com
Cc: netdev@vger.kernel.org, magnus.karlsson@intel.com, stfomichev@gmail.com,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, matttbe@kernel.org
Subject: Re: [PATCH net] xsk: don't call virt_to_netmem() on vmapped UMEM
 addresses
In-Reply-To: <179648810161.3146.1743261122200853049@kernel.org>
References: <20261204160411.1167875-1-maciej.fijalkowski@intel.com>
 <179648810161.3146.1743261122200853049@kernel.org>
Date: Wed, 16 Dec 2026 09:39:22 +0100
Message-ID: <87ik0tr551.fsf@all.your.base.are.belong.to.us>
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
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@kernel.org writes:

> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 2 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>
> - [High] The fix's correctness argument, 'page_address() of the real page
>   points into the linear map', is false on 32-bit CONFIG_HIGHMEM kernels.
> - [Medium] xp_check_dma_contiguity() (net/xdp/xsk_buff_pool.c:462-478)
>   now sets XSK_NEXT_PG_CONTIG_MASK only when consecutive UMEM pages are=
=E2=80=A6
> - [Medium] xsk: PFN check in xp_check_dma_contiguity() ignores KASAN page
>   tags
> - [Low] The commit message understates the impact of the pre-patch bug on
>   architectures other than x86-64.

Maciej is on PTO, and this is causing failures on the NIPA HW CI, so
I'll give a v2 a try.

The highmem and KASAN cases are narrow, but the PFN check does not make
the frag safe to access through page_address(). It also answers my Tx
question: the shared DMA mask is the wrong place, since Tx and
single-buffer Rx only need DMA contiguity.

I'll try keeping the umem->pgs[] lookup, and dropping the
xp_check_dma_contiguity() change, and check CPU access in
xsk_buff_add_frag() instead.

This can't IMO not land as is, so:

pw-bot: cr


