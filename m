Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798667323;
	b=3hqxgEfx8Nw99M4Eb1/KkuyfpRIoSA6VOGRNZzdCuXBdWtqaZ7lWWdAoZ7b6JGrgSPP8
	 fp2byMCqtYmOFTmyIG4FIx07vzCvMIu6FlGXrlIs8+BW6YVx5Lzb+5wrHqScxQUCW38pN
	 ZsrYRrCwqA0NfUnSPfKEYlqEtoTqiRdTDShvB/IySWygEr8S/AcA8/P2DwxP41YJ7CY38
	 FFM3ZyN0NXFXQ8YoTUeqRfhfAHt2zknRgtY2zVksnNFonJIPmuRTeNVCsO/c0ZRVPLIn/
	 o/0/z2XaPfLJykvihd1MWJyEhqQhVPkmP/yFnhdkMmiaieVkwbAJe1Uh2D17Thq5Nkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798667323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ZzwTKSi9VzEudFYyhb5Vq4eJMjIB+xTYyUwroDv1Ev0=;
	b=LpQ4wVCmSl8l+4TsP90g+rud8GghYz4ug5koXalVkCXUlvqh6f9s+GxQPLJTY4Zu5soV
	 UDq2tFds9IdOy7F5nYc7RJQ2tqZHP+iD/fEbSr4acWv9l5wLfAXqZFh4hmeVkvhsREHJb
	 KHxYPUpY/HwK2yNY23OL0mb+i0oVyRfdld/+bw2UjWr7mHxjC3JZYQ8/vTG8sneuHFdiz
	 3nwzb4wFxqavODcDXNp+OvqlvdUFeo5bmxpBvK46YAyeV+ranueETn5srYu/caLZ4uxvU
	 ZL3U39sjhyL99p/THitsAjEQoQO8QR7ZiHy+lOGGytg40X+05G6hq/gIXrzq+S5v/pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HnaEUoUs;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E390606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 21:48:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E390606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HnaEUoUs
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-38d5b2931aeso1173156eec.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 13:48:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798667322; x=1799272122; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZzwTKSi9VzEudFYyhb5Vq4eJMjIB+xTYyUwroDv1Ev0=;
        b=HnaEUoUscxhOxUeQ8u2EY2k5lbbpz75D3rQx1osTCQCZAgUppQrmPcrV0z6Y1E4IcO
         oSmtpD2v3khwRbqKfhSmmaiZ40sfl5QRVZyKJAGxh8F5olgox8wzyX1vUG4MoPlHpTN2
         /13s/bM8mJ9gyqk7jm5rb48TAAkmRFXkO/QJreXZ8ZP87I5s93Q1Q8mkNSYYjBKY31fX
         GlB636+BHRDnSP7Hplbgbn+tVyW71pmC1Her6NVSNIz/Pzvg4FmaPHqyu4mtTuM0OY6K
         8TnpGxqswxt2XlXHr5JVlJIntxJRpT15j0lTuQo0jJxeyzi0VKaXJNgj1W4VcCiGay+5
         GLPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798667322; x=1799272122;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZzwTKSi9VzEudFYyhb5Vq4eJMjIB+xTYyUwroDv1Ev0=;
        b=Buy4/T22ouYN65DYDWfDNVfWGlU88Q96YRnvj3+yuTrR7tvr9GxXxObcfAJ0NcvTDj
         /tjojaR3cIDwAbLkPDuEAXhJR0bJRLSmHI3WcSM9UFbRM9WvNADCxhpdVWN5C2MFn8i3
         8uWqOsC2QtQ6vtCJU/1tjM8beLN/8gBvTb6qUDAlYj7ViLD9jsF1zL4NSv8kRLFfL7Kx
         /Sii/GX74O4cPOAfdkFxXm7f7yvWzqYtmruDeC88QTy0/DKlfJC4t4D7q0krVZU7F2xf
         49huYWV3YtiGPnEuJHszwcEdRFqCgwgyMx8yqFbV2egtmZiiIz+8zLjtKBOVxpleyeHI
         LPAQ==
X-Forwarded-Encrypted: i=1; AL+hErGYLklQ6qDreKAt7F3PKQLbDY0LoDZFAHsPeexaMiYmhWpvdX70QJx0O6aAMWGcTtQzheypU64=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjpTTgvZC1O14Jlh243iOHKn1h/9ItUqpw8gzBNKbqr64V9QGG
	uktZ810CKZK5f0Uv3Z1wXBb9g9JZsoZCL673txxm2uSUsVGrXOnVm47qP9g5AUqw
X-Gm-Gg: AZFdTZfK6lxzJo1m1M7W3b3vu4t79WI0AQNz7QaHSnO+StlPCBaQcjnVfEmfI67tFj6
	Ij2FXQlVTR/mLrULE8t+FsfhKlPZn4CNdq3QAARUeOd4girSPT3IYWD2mWB0E0VXnxOSi66DlYF
	dcgkOzxivjoeRplqrKCRox+7IAnMmCysCJjcJzsjQKsTkm8ZWv0ymLC26ZGK9C/J8qn3FlNdGVb
	jZwpDRdSsc4zajY97KV0jWQ5j1lfh1piRIZ6k2/zWE8VGOUUhow7C2oEWaHnNaQ5CSc7rJrsrVD
	HYattpr1sAfJtawkOqhPSpsFjwCxlMNVSG9IgE5QdC1PNk+KmwfFU+hur3K7JHi9tMQyssvkGHP
	StaRDe3Ygcjbcgx/tzLYLZGoczgrXZviu1IupOVy+UVDvxVSrp9r0qRlnA2IGVBtpUrET0HMJg7
	9cB4aLG9Sgs4VZPIAA06+h0zHpcajnYQxLxKha1VMsdqUVMIjTg8c/z8hbs7u/GKO2eKlELXkV1
	blO/nPhBfmTtSpa7L3wu6MYFBTj8PAymgQNd+jWxYanEBLjc2HIs/hgGUXtDARc4t/ZoatJesax
	fXWtPrn2Yb3jtUGS9OPo7wja42OS3act4k8LG2qhVV1I
X-Received: by 2002:a05:7300:2389:b0:38d:6b19:fef1 with SMTP id 5a478bee46e88-38d6b1a0784mr8847662eec.6.1798667322294;
        Wed, 30 Dec 2026 13:48:42 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:72::])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm91645938c88.4.2026.12.30.13.48.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 13:48:41 -0800 (PST)
Date: Wed, 30 Dec 2026 11:53:55 -0800
From: Stanislav Fomichev <sdf.kernel@gmail.com>
To: Willem de Bruijn <willemb@google.com>
Cc: Mina Almasry <almasrymina@google.com>, netdev@vger.kernel.org, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Josef Bacik <josef@toxicpanda.com>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Stanislav Fomichev <sdf@fomichev.me>
Subject: Re: [PATCH net v2] net: fix skb->unreadable propagation in
 skb_split() and skb_shift()
Message-ID: <azVgZH83ehrhoSsa@devvm16445.scu0.facebook.com>
References: <20261223001347.691421-1-almasrymina@google.com>
 <azLqtlcInMGYCAN2@devvm16445.scu0.facebook.com>
 <willemb.3826835389d4b@google.com>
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
In-Reply-To: <willemb.3826835389d4b@google.com>

On 12/30, Willem de Bruijn wrote:
> Stanislav Fomichev wrote:
> > On 12/23, Mina Almasry wrote:
> > > skb_split() and skb_shift() do not accurately maintain skb->unreadable
> > > when moving fragments between skbs:
> > > 
> > > - skb_split_inside_header() moves all fragments out of skb into skb1
> > >   (leaving skb with nr_frags == 0 and only host-readable linear memory),
> > >   but leaves skb->unreadable set on skb.
> > > - skb_split_no_header() unconditionally copies skb->unreadable to skb1
> > >   even if 0 fragments were moved to skb1 (k == 0), and leaves
> > >   skb->unreadable set on skb when splitting at skb_headlen(skb) moves
> > >   all fragments into skb1 (!skb_shinfo(skb)->nr_frags).
> > > - skb_shift() neither guards against mixing readable and unreadable
> > >   fragments nor propagates skb->unreadable to a fragmentless tgt, and
> > >   does not clear skb->unreadable after all fragments are shifted out
> > >   of skb.
> > > 
> > > Leaving skb->unreadable set on a fragmentless skb causes readable linear
> > > skbs to be erroneously rejected or dropped by paths checking
> > > skb_frags_readable() (such as validate_xmit_unreadable_skb(), skb_copy(),
> > > or coalescing), while leaving tgt->unreadable clear or mixing readable
> > > and unreadable fragments in tgt causes CPU accesses to unreadable
> > > net_iov fragments or violates the single-source netmem invariant.
> > > 
> > > Fix all three paths so skb->unreadable accurately tracks whether each
> > > skb holds unreadable fragments and skb_shift() refuses shifting across
> > > mismatched readability when tgt is already unreadable or holds existing
> > > fragments.
> > > 
> > > This issue is theoretical and was found by manual code inspection and
> > > LLM review; it was not triggered in production. Compile-tested and
> > > boot-tested with the net_core KUnit test suite; not tested on real
> > > hardware.
> > > 
> > > Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
> > > Cc: Stanislav Fomichev <sdf@fomichev.me>
> > > Signed-off-by: Mina Almasry <almasrymina@google.com>
> > > ---
> > > v1 -> v2:
> > > - Propagate skb->unreadable to tgt in skb_shift() when shifting into a
> > >   fragmentless tgt, and refuse shifting across mismatched readability
> > >   when tgt is already unreadable or has existing fragments/frag_list
> > >   (per Sashiko and Paolo Abeni).
> > > - Drop Stanislav's Acked-by due to the skb_shift() change (keep on Cc).
> > > - Rebase onto latest net/main.
> > > - Link to v1: https://lore.kernel.org/netdev/20261211202342.2015074-1-almasrymina@google.com/
> > > 
> > > ---
> > >  net/core/skbuff.c | 13 ++++++++++++-
> > >  1 file changed, 12 insertions(+), 1 deletion(-)
> > > 
> > > diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> > > index 5562950060c80..5fccbf071dcc1 100644
> > > --- a/net/core/skbuff.c
> > > +++ b/net/core/skbuff.c
> > > @@ -4543,6 +4543,7 @@ static inline void skb_split_inside_header(struct sk_buff *skb,
> > >  
> > >  	skb_shinfo(skb1)->nr_frags = skb_shinfo(skb)->nr_frags;
> > >  	skb1->unreadable	   = skb->unreadable;
> > > +	skb->unreadable		   = 0;
> > >  	skb_shinfo(skb)->nr_frags  = 0;
> > >  	skb1->data_len		   = skb->data_len;
> > >  	skb1->len		   += skb1->data_len;
> > > @@ -4591,7 +4592,10 @@ static inline void skb_split_no_header(struct sk_buff *skb,
> > >  	}
> > >  	skb_shinfo(skb1)->nr_frags = k;
> > >  
> > > -	skb1->unreadable = skb->unreadable;
> > > +	if (k)
> > > +		skb1->unreadable = skb->unreadable;
> > > +	if (!skb_shinfo(skb)->nr_frags)
> > > +		skb->unreadable = 0;
> > >  }
> > >  
> > >  /**
> > > @@ -4666,6 +4670,9 @@ int skb_shift(struct sk_buff *tgt, struct sk_buff *skb, int shiftlen)
> > >  	todo = shiftlen;
> > >  	from = 0;
> > >  	to = skb_shinfo(tgt)->nr_frags;
> > > +	if (unlikely(tgt->unreadable != skb->unreadable) &&
> > > +	    (tgt->unreadable || to || skb_has_frag_list(tgt)))
> > > +		return 0;
> > 
> > Any reason why (tgt->unreadable != skb->unreadable) return 0 is not enough?
> > Why add this extra (tgt->unreadable || to || skb_has_frag_list(tgt)))?
> 
> To reduce the false positives only to cases where !tgt->unreadable cannot
> be upgraded to tgt->unreadable?
> 
> It seems to say that linear skbs _can_ be upgraded to unreadable, as it
> tests for frags or frag_list. If so, !skb_is_nonlinear is cleaner.
> 
> > Shouldn't all this be already gated by tcp_skb_can_collapse ?
> 
> Also, the risk of leaving a false positive skb->unreadable is far less
> than of exposing unreadable data to access. Not sure whether it makes
> sense to split into two patches.
> 
> pw-bot: cr

It caught my eye because it is cryptic and from from my brief llm analysis,
we can get here from tcp_shift_skb_data, tcp_grow_skb and
tcp_retrans_try_collapse; all calls to skb_shift are gated by
skb_frags_readable(to and from), except kunit test.

If the above is wrong, let's at least expand this magic check and
add the comments about why we are doing this upgrade (and from where).
