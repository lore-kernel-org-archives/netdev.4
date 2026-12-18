Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797553317;
	b=SB+wA6F91KAAt0Gz2otfDvbIvSimaYFyeMNAcyvcajv1Bg3j+zXaQAImWGP9JMDoHb8F
	 P2HGot23h2+dJ+hf+PLB+Ptv5YXRpvlPH6hoBR8ZBe843B8L5We7XFRa19VashekBDAnF
	 nNZePsmNmxCUnY74iApPli39IebmPdSEflnKz1LU0fLDf2hwkzUuTpcRrw9E1r3ZRz7sY
	 JSkd1kEPSGYTxl3knf8km/lShskTj3WhSs3v8lOMCQZWyFyaHFGNSzxA3MtGaC54BrGcD
	 v0EOBiXT5EE3/IzmG68V/IcexK7RYtGYLD/xAOsvsfLA5C0ahVND2K60CXdhGYicNiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553317;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dJXKBM8Z0GeHQfLSy6GDmFVYQIiJDyVrjxMQLY/tPxU=;
	b=gkkk6LHE7eTSnzvjdcEaGdgLTyN95A6eaNJNgU+mHipQFADNSwDS9ZgmFSziUz7m0ObP
	 MQfgy7AVM3Cq93Kbaz3gIjirucoV1tok3zAcncbR4Dp9I9ex3kRTO70zTLCSJOnDj1OZD
	 OSYykfyNaBlUPJIWAzLEq79OePKSsTELlFDMXhknugR6LqROGqteQHWhAwPE9IMG3PYFr
	 ANG3ZWWsvSO53TyXD8FWNyW+9wpeCzFrqzCszUZHgEmIM5eYAqre6wUzQh87+5N2Cf9gT
	 ZBWDrxmd9Yb5UZ7+tTXE5tfpzCYWWx95fcEja+jN9UAuAsjzdu+xBMssMtfYyoGKqxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZGgsud6/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCED5606A31D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 00:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGgsud6/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25ECC1F000D9;
	Fri, 18 Dec 2026 00:21:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797553317;
	bh=dJXKBM8Z0GeHQfLSy6GDmFVYQIiJDyVrjxMQLY/tPxU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ZGgsud6/29hDZxdTfckLmoe+Jjsq9FbcEhs4McYNERBHb3WBoQD/QHD0CAzaGAsJ4
	 e8BxP114rBByNRyMYSTV7ImeyFELNtmEUxOfYgIJTQ8WGiGTOMjRRWzF9sQWO/gYMn
	 cFq+slHuP9tryZGbexGUV9HoEYdqsNNYuXWYnhL9I4quNLdz9uWeoQBSgWGncWoWEd
	 1Z4qWnhlCC7RuDlIir7r9VEk5JV/pp/zjogN9uwUkFqdPYOWQisX6jbWiT2b5EuCxm
	 BsCb0pCC+kz8xH6p5LPcFOFdluszLmi2dZHLw5EBhgJfGStIVXB+d5GVXU0SBYR1hE
	 +Za1/biI4MYvA==
Date: Thu, 17 Dec 2026 16:21:56 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Paolo Abeni <pabeni@redhat.com>
Cc: davem@davemloft.net, michael.chan@broadcom.com, netdev@vger.kernel.org,
 edumazet@google.com, andrew+netdev@lunn.ch, horms@kernel.org,
 pavan.chebbi@broadcom.com, bjorn@kernel.org, joe@dama.to
Subject: Re: [PATCH net-next v2 7/7] eth: bnxt_en: restart Rx queues when
 their IRQ moves to another NUMA node
Message-ID: <20261217162156.56ecc402@kernel.org>
In-Reply-To: <4109a1a1-df55-4d9c-9d59-264c9243d9eb@redhat.com>
References: <20261120035214.369158-1-kuba@kernel.org>
	<20261120035214.369158-8-kuba@kernel.org>
	<3071ab77-670d-46d1-aa5b-f01274b5f7cf@redhat.com>
	<20261216160952.67f30cde@kernel.org>
	<4109a1a1-df55-4d9c-9d59-264c9243d9eb@redhat.com>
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

On Thu, 17 Dec 2026 09:50:13 +0100 Paolo Abeni wrote:
> >> On top of that, some systems (many?) have irqbalanced enabled by default,
> >> and that will move around NIC irqs routinely (!!!). I'm wondering if it
> >> make sense some flag private flag to make this behavior optional?  
> > 
> > irqbalanced still touches networking interrupts? I thought (tho no
> > idea where I got that from) that after decades of step 1 of networking
> > optimization guides being "disable irqbalance" they got their act
> > together?  
> 
> AFAIK yes. Also I think it's not the only case touched here. My
> understanding is that restarting the queue should increase chances of
> dropping packets when moving IRQs around. Some users may want to keep
> such drops to the minimum at the expense of performances after the
> move (RT/zero drop use-cases).

RT/zero drop use cases which move a queue to a different _NUMA node_
while the traffic is flowing? I'd assume such use cases are carefully
isolated and pinned.

TBH I had the same feeling as you when Broadcom folks added the
TPH-triggered restart. It's been a few years and nobody has complained.

I'd weakly prefer to defer adding uAPI to control the behavior until
someone actually asks for it. If we do add this uAPI I'd less weakly
prefer for the default to be to restart, because I think tossing IRQs
around is silly, and we should choose defaults for reasonable users.
