Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798654557;
	b=q+qpHwFCIImVL7b0jW63CiBK0iFJMn0dOh6Dn1wZklT+C7mBdQL6JiY15+2yKTxv8KDn
	 xaCZaN6JGbSMkFjUc6b0zuCuWKq7J3ZimRl1ytAQiMmajrZGskPDvY7ho0m5iF0KV8I8g
	 Gyx6HUsgDX7AMitTwoQt1aFtHiSlbWIK9HYvHXRSsMyY85UeEtA0RwGSxBqijScgXNwhy
	 /XAVJV1YrDQBazUTU48Iw0YYgRNrHINte5XtOHX+NKz/5yUHSt9LkoAWyLZmUjo3/SRTT
	 JSmwz0eSqbrxGCKIseEHZlFvyR7DEVv6uvXaieA9q0Wx28dEOoQIQrzuEHCaJlQPbIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Y2Wl8qxaiJ88+7UvsYq7EHAOk6OmgRPf6V/D6h5yKm0=;
	b=sspK1Lq2tpUPFyO3noFKGxib7Q7ecGd+WqweMv99DXevQ9u8oWnrFwB4j4IsPiRXv96i
	 p6koNrA+lebi53O/I1+SWXXx+xbI5E3qTfcS6IxuVyS+ljbUUFYTgcvosc/5owyYnzRdv
	 B2MwsBYgw2ybUYiaadQTmbY53nkXp1vCFhdFVx6OMV2l5dTu2VJij8T2/SiaEyn8iBB0t
	 y59mmwInEiYRoR+lgb+x56Olfop1iGNFMNlw/fj8C5Fbr7zi3rAS6oxl5YQqbjIKFQtFF
	 zy7T5CPnj7d8nhu7D4jatuKZMQSZ6/kFLy36fnD7Dha+5QRkbFElho6Yg5HA3JkW17g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CLz3YN25;
	arc=none smtp.remote-ip=209.85.219.69
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE949606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 18:15:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE949606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CLz3YN25
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92665ff6e26so27914196d6.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 10:15:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798654556; x=1799259356; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y2Wl8qxaiJ88+7UvsYq7EHAOk6OmgRPf6V/D6h5yKm0=;
        b=CLz3YN25PVODo4hGvgwl5Eu4B1DIzvVGSaw4CDek1a4fTEDFUPD74lPwizENetBd2y
         sf0d1pkCkpId4JxIL7Xhb8LNcFeG9AGeymh+y6I/4DrPRdjYsLzYztjZMO81kPk4A4CB
         yQ8Tdt5DvohvVZQHqjehyFIRG9ZeFRPjsZvoA9RiwMvf8HVmrfHI/jQ5OxOF2U7Oz/FV
         L4tBfTPhG5gt+qIZff2fySxtJu2HPVNiaU8Yb2JjOCqoNHMm4TITnQQudQqZ8x/RWY27
         T9GQwGcVm5+KrD8F6oiLQREXlibfhfFkeQ75q6mfWb4YX1P99MOo/Vx2WlmI7lUm3Auh
         W/Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798654556; x=1799259356;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y2Wl8qxaiJ88+7UvsYq7EHAOk6OmgRPf6V/D6h5yKm0=;
        b=r2c4nQ6tHNGOSg+a4/E1XKQgM+uhg2TgwQpB/aj/YGv2jhdogI2pq7Y1wTMDw6ZN2Y
         ZlKmoyixFckZS2aOgZDptFTRkwYqiGOGozKXA5syiqzsABX5LiHpMQE4fsBhZRfNf7O6
         hjYTL1T/mFdrsmDD62gx7LOcFuU3xS46y/bcItlw8TwkJXouO8QkvNpzkP34qUTWMHZ2
         2aEG+i8gMx7SnfsLIIGVPleZn+QTfAOK6++Zqk3Qy1GUsizzz+1OMXMyj69uAgq2IfOE
         0mhoEajt+rLL+XcfODd/PCj4Mz6trQ5zLkmXKmbK0G4QakTVMTZnAUt/Mermf5kk/Y/m
         dsEg==
X-Gm-Message-State: AB4q+uE7SLPRsY18JLLd+XzaFkFPoRBJod7O1BxnnlvkpeFwozDswsoO
	L9kZGmOzh3YAgq2xdbna6+mB0JvNSQM7qnzMcUrZWbef/EKARj4Tl9MkCLTD0o2FAsjKtQ4v2s7
	mIZURliv8PA==
X-Received: from qtcqd12-n1.prod.google.com ([2002:a05:622a:e38c:10b0:55e:da8f:251c])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ac8:5d0e:0:b0:562:3e8b:203e
 with SMTP id d75a77b69052e-5623e8b21d7mr146851201cf.7.1798654555504; Wed, 30
 Dec 2026 10:15:55 -0800 (PST)
Date: Wed, 30 Dec 2026 13:15:54 -0500
In-Reply-To: <azLqtlcInMGYCAN2@devvm16445.scu0.facebook.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261223001347.691421-1-almasrymina@google.com> <azLqtlcInMGYCAN2@devvm16445.scu0.facebook.com>
Message-ID: <willemb.3826835389d4b@google.com>
Subject: Re: [PATCH net v2] net: fix skb->unreadable propagation in
 skb_split() and skb_shift()
From: Willem de Bruijn <willemb@google.com>
To: Stanislav Fomichev <sdf.kernel@gmail.com>, Mina Almasry <almasrymina@google.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Josef Bacik <josef@toxicpanda.com>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Stanislav Fomichev <sdf@fomichev.me>
Content-Type: text/plain; charset="utf-8"

Stanislav Fomichev wrote:
> On 12/23, Mina Almasry wrote:
> > skb_split() and skb_shift() do not accurately maintain skb->unreadable
> > when moving fragments between skbs:
> > 
> > - skb_split_inside_header() moves all fragments out of skb into skb1
> >   (leaving skb with nr_frags == 0 and only host-readable linear memory),
> >   but leaves skb->unreadable set on skb.
> > - skb_split_no_header() unconditionally copies skb->unreadable to skb1
> >   even if 0 fragments were moved to skb1 (k == 0), and leaves
> >   skb->unreadable set on skb when splitting at skb_headlen(skb) moves
> >   all fragments into skb1 (!skb_shinfo(skb)->nr_frags).
> > - skb_shift() neither guards against mixing readable and unreadable
> >   fragments nor propagates skb->unreadable to a fragmentless tgt, and
> >   does not clear skb->unreadable after all fragments are shifted out
> >   of skb.
> > 
> > Leaving skb->unreadable set on a fragmentless skb causes readable linear
> > skbs to be erroneously rejected or dropped by paths checking
> > skb_frags_readable() (such as validate_xmit_unreadable_skb(), skb_copy(),
> > or coalescing), while leaving tgt->unreadable clear or mixing readable
> > and unreadable fragments in tgt causes CPU accesses to unreadable
> > net_iov fragments or violates the single-source netmem invariant.
> > 
> > Fix all three paths so skb->unreadable accurately tracks whether each
> > skb holds unreadable fragments and skb_shift() refuses shifting across
> > mismatched readability when tgt is already unreadable or holds existing
> > fragments.
> > 
> > This issue is theoretical and was found by manual code inspection and
> > LLM review; it was not triggered in production. Compile-tested and
> > boot-tested with the net_core KUnit test suite; not tested on real
> > hardware.
> > 
> > Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
> > Cc: Stanislav Fomichev <sdf@fomichev.me>
> > Signed-off-by: Mina Almasry <almasrymina@google.com>
> > ---
> > v1 -> v2:
> > - Propagate skb->unreadable to tgt in skb_shift() when shifting into a
> >   fragmentless tgt, and refuse shifting across mismatched readability
> >   when tgt is already unreadable or has existing fragments/frag_list
> >   (per Sashiko and Paolo Abeni).
> > - Drop Stanislav's Acked-by due to the skb_shift() change (keep on Cc).
> > - Rebase onto latest net/main.
> > - Link to v1: https://lore.kernel.org/netdev/20261211202342.2015074-1-almasrymina@google.com/
> > 
> > ---
> >  net/core/skbuff.c | 13 ++++++++++++-
> >  1 file changed, 12 insertions(+), 1 deletion(-)
> > 
> > diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> > index 5562950060c80..5fccbf071dcc1 100644
> > --- a/net/core/skbuff.c
> > +++ b/net/core/skbuff.c
> > @@ -4543,6 +4543,7 @@ static inline void skb_split_inside_header(struct sk_buff *skb,
> >  
> >  	skb_shinfo(skb1)->nr_frags = skb_shinfo(skb)->nr_frags;
> >  	skb1->unreadable	   = skb->unreadable;
> > +	skb->unreadable		   = 0;
> >  	skb_shinfo(skb)->nr_frags  = 0;
> >  	skb1->data_len		   = skb->data_len;
> >  	skb1->len		   += skb1->data_len;
> > @@ -4591,7 +4592,10 @@ static inline void skb_split_no_header(struct sk_buff *skb,
> >  	}
> >  	skb_shinfo(skb1)->nr_frags = k;
> >  
> > -	skb1->unreadable = skb->unreadable;
> > +	if (k)
> > +		skb1->unreadable = skb->unreadable;
> > +	if (!skb_shinfo(skb)->nr_frags)
> > +		skb->unreadable = 0;
> >  }
> >  
> >  /**
> > @@ -4666,6 +4670,9 @@ int skb_shift(struct sk_buff *tgt, struct sk_buff *skb, int shiftlen)
> >  	todo = shiftlen;
> >  	from = 0;
> >  	to = skb_shinfo(tgt)->nr_frags;
> > +	if (unlikely(tgt->unreadable != skb->unreadable) &&
> > +	    (tgt->unreadable || to || skb_has_frag_list(tgt)))
> > +		return 0;
> 
> Any reason why (tgt->unreadable != skb->unreadable) return 0 is not enough?
> Why add this extra (tgt->unreadable || to || skb_has_frag_list(tgt)))?

To reduce the false positives only to cases where !tgt->unreadable cannot
be upgraded to tgt->unreadable?

It seems to say that linear skbs _can_ be upgraded to unreadable, as it
tests for frags or frag_list. If so, !skb_is_nonlinear is cleaner.

> Shouldn't all this be already gated by tcp_skb_can_collapse ?

Also, the risk of leaving a false positive skb->unreadable is far less
than of exposing unreadable data to access. Not sure whether it makes
sense to split into two patches.

pw-bot: cr
