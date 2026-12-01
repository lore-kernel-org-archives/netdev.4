Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132179;
	b=G6zIQB4x7SnC3SG4A0kodl+efEWF0E8XXRh8qQAZ8ueOVUo/AmTMIwnwDBfCRa88gsw/
	 n1jRILwyEGix3Cv/6PaZoxzllhyS9l6X0XcfqvRg3WH4AHfuOFj3c6tXdk7bJ0R6UKI1T
	 DhfhzU65BFObma4n0xAsB4j5HWpFZAJjWVxZpU57iahpkHz4thqvR80IdSCAvDYY9Q9Y9
	 GK/7/dqj1UKd1/gq7g43HD+CyGhNN5mySTdz+74y0gBU/w0vrdV6coDBOm/7voinP7ce6
	 EiMigpkxvXyqaOGbs0+GT47ox9Ga05m5RYiH/uTK2cHeB2UCpdtW1xto24K8xs8t5kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132179;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=suzDa/JbpE+uWfy1E0gS+drSz3rS4qWqe178WtS0PsU=;
	b=eL1c8sfM4dc4nRdA86i4YvlqHjRgug9Q883qM2OobA9+l1QCZbI1WgzO7UlAET9RNCJd
	 YLm2IeTAUIO6Yot+Df5X/THqStBtVxn3kWjNRuEwC0CrryLb8xIYLGdxvZ94ic9jDKCor
	 3XMWp6wGUKm0fKkAdUEWXIiirSfbZ3GPAqZ+vauOkotWHw3KvREPaygHApPRQzqiGFFFi
	 enioS+8SaVH3m6oJcppN8ikkYneN67P81my3CNiUY//A30PNSy+IaJ9+l8O/LluZ8rzlx
	 r4+8OVhuJBcloCCOWfIaKkkruGC81UnBtrmAEo918uBApiz+VGyDcsy9JRqTbe+gPQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Km/2lk6B";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A73606A327
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 13:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Km/2lk6B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC46C1F0089B;
	Tue,  1 Dec 2026 13:36:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796132179;
	bh=suzDa/JbpE+uWfy1E0gS+drSz3rS4qWqe178WtS0PsU=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=Km/2lk6BvY94yjDC16Kvh5Mekxcdar+Z65y+mazEZr61ihdDG9GU2Ij9qommNYYiU
	 l6WTwE+W8ae3mX3oxGGZvYg1Y9QLk9zRQeJ51nzvVWz78H/ph3eP1oxcrZkrJrodmr
	 Kbj38KTRXWRsFAFvggw7AH89Wju+p1DyyHOI2GXKsUjVkdv6dKIo0AI/RzuTmLpQUJ
	 nPvg/fA7ZwwkktVlz2J2HrIcp7RhwfLJNCDLrpVePsi4EpvYVv7N/iMQgyOupq2nUL
	 OAIedG8ZOlsO10DW95t85EgY3rGtbwUcGhWULNH/wsSYQ122eCCqESukcy/LdaIrbt
	 1qmlip6eJEGkw==
Content-Type: multipart/mixed; boundary="===============2487831420131990835=="
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <ad0cfc226ab54d097222963f0b8f1eb33a08b0406bd88dec1e763d137801cc5b@mail.kernel.org>
In-Reply-To: <20261201124252.1163254-14-steffen.klassert@secunet.com>
References: <20261201124252.1163254-14-steffen.klassert@secunet.com>
Subject: Re: [PATCH 13/22] xfrm: iptfs: force a dst reference before queueing an skb
From: bot+bpf-ci@kernel.org
To: steffen.klassert@secunet.com,davem@davemloft.net,kuba@kernel.org
Cc: herbert@gondor.apana.org.au,steffen.klassert@secunet.com,netdev@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 13:36:17 +0000 (UTC)

--===============2487831420131990835==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> xfrm: iptfs: force a dst reference before queueing an skb

TL;DR: Commit message only: the claim that iptfs_output_collect() always runs
under the caller's RCU read lock may be inaccurate, since the udp_sendmsg()
path has no RCU lock. The code change itself looks fine.

> iptfs_output_collect() is the dst->output hook and runs under the
> caller's RCU read lock. It queues the skb and sends it later from the
> iptfs hrtimer. The skb may still carry a noref dst, e.g. one set by
> __ip_queue_xmit() via skb_dst_set_noref(). Once the RCU section ends,
> nothing keeps that dst alive.

This isn't a bug, but is "runs under the caller's RCU read lock" accurate for
every caller?

The udp_sendmsg() -> udp_send_skb() -> ip_send_skb() -> ip_local_out() ->
dst_output() path reaches iptfs_output_collect() in process context without
rcu_read_lock(), although the dst there is already refcounted so
skb_dst_force() does nothing.

Would it be more precise to say that callers that attach a noref dst hold an
RCU read lock?

> diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
> --- a/net/xfrm/xfrm_iptfs.c
> +++ b/net/xfrm/xfrm_iptfs.c

[ ... ]

> @@ -1914,6 +1914,13 @@ static int iptfs_output_collect(struct net *net, struct sock *sk, struct sk_buff
>  			continue;
>  		}
>  
> +		/* The queued skb outlives our RCU section, so pin its dst. */
> +		if (!skb_dst_force(skb)) {
> +			XFRM_INC_STATS(net, LINUX_MIB_XFRMOUTERROR);
> +			kfree_skb(skb);
> +			continue;
> +		}
> +
>  		/* Enqueue to send in tunnel */
>  		ok = iptfs_enqueue(xtfs, skb);
>  		if (!ok)


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46652847109
--===============2487831420131990835==--
