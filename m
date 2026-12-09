Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.96.220.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812822;
	b=bkwpN+5cim7t6h4a89qMoK57sQ9DTYKE2ov7FsUC1+zQKpow0Sne4xV5gTEAtZU6WZij
	 uGK5SjvXsWZcYIdwZtEoua2KH3zdIh8lavok9pELKAPCMiZyX+w/yMzxx075fyA8LcqKA
	 38Pv9QQKUD3cj6Mu1rEvtxF/lNkXyxjwE+hLw/7qRmexQayYH9BRENjZFNg5KE4Y4A6a7
	 vLdRM9hNRzP19Edw4wAUVbi3dF/tg7cXRdvX6xbCBzPkdcWzwIZ+aIWrvx1Vhe6Ub7fd+
	 0uzMjrWunI/z6mESerBdBMSzkbc0xYVS6nry2fUDMztqa294VJYi1oNOcL8c+nPRf2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812822;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy;
	bh=fAVJfIc9EKN6LY/qoHyCNZVJH6Z7pR4wcgWSCJMU4h8=;
	b=RzN4ObpwtTAxe2wChVgxwduyBztWFOjezhc56b9xrvu7oETVPT63eRAWlnD5to8gdxRY
	 xu0OC7N84k7o24l9cAFuiIWo0X86vqRCLs2tVOtMyR/sGfw+2ZEVYLMNHG+CLJ17OvWUQ
	 It374O75uC9Q4cvVqukYVAxQZFEx1ctqyW+OhZRgjTVYXBdR/zX8zv4PD0bbDrN7wGBET
	 apeAyStNHn546GhHYeeWs1fEuLCzMsBBQSL6SHeB6ZJgwHNItWi1Wa2qshtgXLvil9oWq
	 Ev3Cs+wzmOgZ0p/y+/j1l64etELyILJbhQsl3/fIBXlvbOJon2H5I2jPq8Q7Liq3W/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=secunet.com;
	spf=pass smtp.mailfrom=secunet.com;
	dkim=pass header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=DCzo1zAl;
	arc=none smtp.remote-ip=62.96.220.36
Received: from mx1.secunet.com (mx1.secunet.com [62.96.220.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B0A606A6AB
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 10:40:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84B0A606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=secunet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=secunet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=DCzo1zAl
Received: from localhost (localhost [127.0.0.1])
	by mx1.secunet.com (Postfix) with ESMTP id CD1D02064C;
	Wed,  9 Dec 2026 11:40:19 +0100 (CET)
X-Virus-Scanned: by secunet
Received: from mx1.secunet.com ([127.0.0.1])
 by localhost (mx1.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id IeNv8M6rebdI; Wed,  9 Dec 2026 11:40:19 +0100 (CET)
Received: from EXCH-01.secunet.de (rl1.secunet.de [10.32.0.231])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.secunet.com (Postfix) with ESMTPS id 2832820049;
	Wed,  9 Dec 2026 11:40:19 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.secunet.com 2832820049
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secunet.com;
	s=202301; t=1796812819;
	bh=fAVJfIc9EKN6LY/qoHyCNZVJH6Z7pR4wcgWSCJMU4h8=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:From;
	b=DCzo1zAl4m3ADcLaGc+9sPtxHw6zUa8skeWyQ7zZv/DSmUtLp1A6u8pxoPITOlE53
	 /mm3Z3dlXqSyKqU8d8DF1vJmFFhhV9hZnndfiSQ/LDLvdeX5ekAXO5bgQCXAPQsYGp
	 6m3IuNcIg6oYbZ8yWCVOW1+VbViuhj5r1g9soZ3b66uMUtiY8HLKsLb8wZ1kBNfScC
	 mBbKxMXiDeMVxHHXp9DipDrq9QvvEHlw6b2sRYfHiU6yXKGEjnta9iCy3+4oOKEYjz
	 sSMFhvjLZEuvaIZSXbAKE4H6Pd32NK3MRgrQZ0kwvm61fRm3AXD6E9/SFzdn0/nDCo
	 ar1rPz5ESM/Kw==
Received: from gauss4 (10.182.7.102) by EXCH-01.secunet.de (10.32.0.171) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.49; Wed, 9 Dec
 2026 11:40:18 +0100
Received: (nullmailer pid 3199740 invoked by uid 1000);
	Wed, 09 Dec 2026 10:40:18 -0000
Date: Wed, 9 Dec 2026 11:40:17 +0100
From: Steffen Klassert <steffen.klassert@secunet.com>
To: Juan Agustin Niccolini <juanagusnicco@gmail.com>
CC: Herbert Xu <herbert@gondor.apana.org.au>, "David S . Miller"
	<davem@davemloft.net>, <netdev@vger.kernel.org>, <ipsec@lists.linux.dev>,
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon
 Horman <horms@kernel.org>, Christian Hopps <chopps@labn.net>, Antony Antony
	<antony.antony@secunet.com>, Sabrina Dubroca <sd@queasysnail.net>, Shaomin
 Chen <eeesssooo020@gmail.com>, Roshan Kumar <roshaen09@gmail.com>
Subject: Re: [PATCH ipsec 1/4] xfrm: iptfs: free held packets on SA delete to
 fix a netns UAF
Message-ID: <axkwEUulzQSXwg94@gauss4>
References: <20261201032200.37030-1-juanagusnicco@gmail.com>
 <20261201032200.37030-2-juanagusnicco@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261201032200.37030-2-juanagusnicco@gmail.com>
X-ClientProxiedBy: EXCH-02.secunet.de (10.32.0.172) To EXCH-01.secunet.de
 (10.32.0.171)

This is an AI-generated review of your patch. The human sending this
email has considered the AI review valid, or at least plausible.

If you believe none of the issues are legitimate, please reply to each
issue and explain why the AI is wrong.
---
Author: Juan Agustin Niccolini <juanagusnicco@gmail.com>

xfrm: iptfs: free held packets on SA delete to fix a netns UAF

This commit adds a delete_state mode callback to free packets held in the
IP-TFS reorder window and reassembly state when an SA is deleted, and
flushes SAs during network namespace pre_exit.

> diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
> index 76272b0a18296..0dde380eb16c4 100644
> --- a/net/xfrm/xfrm_iptfs.c
> +++ b/net/xfrm/xfrm_iptfs.c

[ ... ]

> @@ -1308,6 +1310,13 @@ static void iptfs_input_ordered(struct xfrm_state *x, struct sk_buff *skb)
>  		skb_abort_seq_read(&skbseq);
>  		kfree_skb(skb);
>  	}
> +
> +	if (unlikely(READ_ONCE(xtfs->dead))) {
> +		spin_lock(&xtfs->drop_lock);
> +		if (xtfs->ra_newskb)
> +			iptfs_reassem_abort(xtfs);
> +		spin_unlock(&xtfs->drop_lock);
> +	}
>  }

Can checking xtfs->dead after __input_process_payload() leave
xtfs->drop_timer armed or leak an overwritten xtfs->ra_newskb?

__input_process_payload() assigns xtfs->ra_newskb and starts
xtfs->drop_timer under xtfs->drop_lock without checking xtfs->dead:

net/xfrm/xfrm_iptfs.c:__input_process_payload() {
	...
		if (skb->len < iplen) {
			/* Start reassembly */
			spin_lock(&xtfs->drop_lock);

			xtfs->ra_newskb = skb;
			xtfs->ra_wantseq = seq + 1;
			if (!hrtimer_is_queued(&xtfs->drop_timer)) {
				/* softirq blocked lest the timer fire and interrupt us */
				hrtimer_start(&xtfs->drop_timer,
					      xtfs->drop_time_ns,
					      IPTFS_HRTIMER_MODE);
			}

			spin_unlock(&xtfs->drop_lock);
	...
}

When iptfs_drop_timer() runs and processes dequeued packets after
releasing xtfs->drop_lock, it can race with iptfs_delete_state():

CPU0                              CPU1
iptfs_drop_timer()
  spin_lock(&xtfs->drop_lock)
  ...
  spin_unlock(&xtfs->drop_lock)
                                  iptfs_delete_state()
                                    spin_lock(&xtfs->drop_lock)
                                    WRITE_ONCE(xtfs->dead, true)
                                    hrtimer_try_to_cancel(&xtfs->drop_timer)
                                      --> returns -1 (callback running)
                                    spin_unlock(&xtfs->drop_lock)
  iptfs_input_ordered()
    __input_process_payload()
      spin_lock(&xtfs->drop_lock)
      xtfs->ra_newskb = skb
      hrtimer_start(&xtfs->drop_timer, ...)
      spin_unlock(&xtfs->drop_lock)
    if (READ_ONCE(xtfs->dead))
      iptfs_reassem_abort()
        ...
          hrtimer_try_to_cancel(&xtfs->drop_timer)
            --> returns -1 (callback running)  <-- timer remains queued

Because hrtimer_callback_running(&xtfs->drop_timer) is true for the entire
duration of iptfs_drop_timer(), hrtimer_try_to_cancel() fails to remove
the re-armed timer, leaving xtfs->drop_timer active after the SA is
deleted.

In addition, because iptfs_input_ordered() runs without xtfs->drop_lock
(and iptfs_input() bypasses the xtfs->dead check when reorder_win_size is
0), two CPUs executing __input_process_payload() concurrently on partial
inner packets can both assign xtfs->ra_newskb = skb before reaching the
xtfs->dead check.  The second store overwrites the first skb pointer, so
iptfs_reassem_abort() only frees the last skb and leaks the overwritten
skb along with its secpath reference to the SA.

Checking xtfs->dead under xtfs->drop_lock before assigning xtfs->ra_newskb
or arming xtfs->drop_timer in __input_process_payload() and
iptfs_reassem_cont() (and before re-arming xtfs->drop_timer in
__reorder_drop()) would avoid both issues.
