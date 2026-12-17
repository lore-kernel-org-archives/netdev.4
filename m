Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466194;
	b=47a0EsQbakFwtQJOw6P33oXMEQciYek2laiBu37++ASX5NeBASRywGWQUhB5MyZr8Mz4
	 M1PW5i3wXBeoUC91dWBG9+qpuUyRzWkTu9R/+6UfBQazkFZ+MFIgf6psv4jT5UgMitWtz
	 vTy9d9P9u4DIQJQtX286IIm3QS1vLUuQNeD5A9b/xB3fgf+xca8DScF+5NmfGMK9jmLe1
	 vjx2WIBmZLwxuyf5McHJM2oHAWWeS3fY2uVG6t9Pt49JakPrkVdtJwwTOL5J1mGRaJ9wY
	 baE6WgB3RAKjdhCb+v5wMCpkjJfndLmmBFTXj4kU+C0OE4K1tFYiLbt0oW9LBjgH+Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466194;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=nr9zt6NMUBvIxp71Z0tKcog1IJfSs4WODMApRPobdRI=;
	b=opXMxiQFei/9oqdCWhNoSnLCVJLkVi66O/p6zluVCHTf8b5T9s+M9KCXwDo42DYMqajF
	 jyKcZD0MvqSXQ2t2kj8qwj8gLMMnJZLklFLRwUA4XoUskb/caArqc5mOuAL/K1dJrcbI8
	 DB50fgqKamRas+uyTlXPR1XUvQoK8Ic6ZhE6d27UB4XcUU++RZ6obfR+cHnyK4uAcwofz
	 kHrtu31truAqm0DuAYmxVOrNVCSrVpnao5SxY57d2kUZX+n83YuZn8OiZ/SwoCpqLu3bg
	 HvqXtIfQy/KLDRpQTzVRtcaGKuGGS0JNSvet9Mb2yypICm+bfHwaMcDUCtA+zgQuWDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RYRAo0oY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB4F960A2615
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 00:09:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RYRAo0oY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D9AD1F0156C;
	Thu, 17 Dec 2026 00:09:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797466193;
	bh=nr9zt6NMUBvIxp71Z0tKcog1IJfSs4WODMApRPobdRI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=RYRAo0oY5OMvaJfjA4Wx/nuBJOrwiSzfLWNA+vM1toqMP+HBmTJLpNQnLiyjrxh58
	 4jr7wLEPE0OWgBCRmJXvvfi9BvO9NenGR9mvL8JQUjTOYMBrRVk6ka/yY5TPOreFTZ
	 VQh2xmW/lzR3aQl8UB3Tl3QWJz9jh/+ENaVnehwSybQFooHC/qGHykBaYbsI3+sVRE
	 H00J1eEurjIbQyI3nm1BZHiBA3pvftWhWi1Zb0XZGwjoCpj9zSXbycrPXiQVW6EQ5p
	 5YT/URP3d/L+iqrNIlZX3hw8HtgwCXfO+2ZPwpt02FKJcT/tuTYMx12t6EpsihJ3xp
	 KaiYnos5krY1w==
Date: Wed, 16 Dec 2026 16:09:52 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Paolo Abeni <pabeni@redhat.com>
Cc: davem@davemloft.net, michael.chan@broadcom.com, netdev@vger.kernel.org,
 edumazet@google.com, andrew+netdev@lunn.ch, horms@kernel.org,
 pavan.chebbi@broadcom.com, bjorn@kernel.org, joe@dama.to
Subject: Re: [PATCH net-next v2 7/7] eth: bnxt_en: restart Rx queues when
 their IRQ moves to another NUMA node
Message-ID: <20261216160952.67f30cde@kernel.org>
In-Reply-To: <3071ab77-670d-46d1-aa5b-f01274b5f7cf@redhat.com>
References: <20261120035214.369158-1-kuba@kernel.org>
	<20261120035214.369158-8-kuba@kernel.org>
	<3071ab77-670d-46d1-aa5b-f01274b5f7cf@redhat.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 24 Nov 2026 11:02:31 +0100 Paolo Abeni wrote:
> Sashiko feedback looks relevant.

AFAICT all the Sashiko reports are pre-existing bugs.
Sashiko doesn't flag the as pre-existing because they used to only
trigger with TPH, and now trigger with on cross-NUMA moves as well.

AFAIU TPH on any moderately recent AMD system == an L3 cache
(which is <= than a NUMA node). So if restarting queues when IRQs
move is a problem the TPH logic will trigger a lot more of those
than NUMA tracking.

> On top of that, some systems (many?) have irqbalanced enabled by default,
> and that will move around NIC irqs routinely (!!!). I'm wondering if it
> make sense some flag private flag to make this behavior optional?

irqbalanced still touches networking interrupts? I thought (tho no 
idea where I got that from) that after decades of step 1 of networking
optimization guides being "disable irqbalance" they got their act
together?
