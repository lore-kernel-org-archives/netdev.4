Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499682;
	b=UpXG0cLtXvdIIuistzUZNdU1hinZn7mKZosnohH2D5CpYXSyAdBb0nDMsCe/KoZ1v97s
	 1UGhfurC1mqTf53PYbmT1eNeJbpuOzv3YgEux43nEuSgcNN02FAygcGmElPkidxPc3x9K
	 D6HcASRNSTRKbl/UsdUUUBDbr2qmJw/F/qY6/7Vh0tmwG4MbwgAKzQ56bNlbR35mYsFsA
	 5E7CNI8Av6+3QQp1E/D10KXNDhZ/rMgF1fn81z+VlRCqzfCtrkEJ+76wh+ScVjLPV7Qhb
	 KZ8tSjyj9MFtpZskukqsjFr2aG/GmdsEvLWjgwEqeTPxuImzCGr2MVlKzmZM3swY6Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=EjqVcN7m+IDsmTk9umunAzsCBPk+4QbZlC2DGId5SqU=;
	b=tqEKF4WY+f8iuDE6bw/r//s3wTAasqj6CW0S4ZH/BhoUpVn9drYCH+HScNJzcei/6+A1
	 +di45DeLhRmsNXZ1JlgMIkVAtKcRY03QLpYYJPowVXgOf9481INgN1G8pyjWzBn5711X1
	 YhpJR2PLtnPkaLAgtjW1JEShtR4acvSSJru+m1FIQzDBL2sxziojneZtkOtbruW6yWzT2
	 H4ORJML3YOjrguURYf+Epix0TE3DaoOaMWnekLt+wgVVLRLvbyEFAZ70Jw+w1jH9tl1xN
	 S/GKUq9P0o7KB3yUNqGVSa4V9ZLrSzKzNqj1OzaE0YYKITuX7VxYU+j0OHF7IP4D9hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QZSk1YNF;
	arc=none smtp.remote-ip=74.125.229.131
Received: from mail-dl2-f3.google.com (mail-dl2-f3.google.com [74.125.229.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF0F606A689
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 23:14:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADF0F606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QZSk1YNF
Received: by mail-dl2-f3.google.com with SMTP id a92af1059eb24-1521c45a248so3572278c88.0
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 15:14:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798499681; x=1799104481; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EjqVcN7m+IDsmTk9umunAzsCBPk+4QbZlC2DGId5SqU=;
        b=QZSk1YNFw4cicLgk72bf6J2XYIvMXeAC0WI4CdP2GLQHLakmfykwo75xV7mUY4hnCX
         AzXQpfzfEqbmBhWb5hHSswEFGyeaXkGLwNaETQIso2YqD9GaU/rHZj+wOI0+TcpK5pRf
         HrGYmhBa+i0oogZai4yDxsIKr2vi0MhsupQCVCKTSC8evN0PCXhqCj0KW72rjGgnnMxx
         dNMCiD9GzQT3m4rjxRFWtwJP6H0fE/FwMdtNJS9hPT7Q+wRmZCLQidVf5eHfNXbBTK09
         Ty53p99X4H0GLp5lvCaEaRctc0z7+kEGcn237Y9yeK+AwEaWjo/2MVIwbUgIbj6tEgFH
         TY4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798499681; x=1799104481;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EjqVcN7m+IDsmTk9umunAzsCBPk+4QbZlC2DGId5SqU=;
        b=lCauxOt4zhrOqR0glCsaUg9avH3TpxPM2lxQnl/uwCDkD0xO6gN+yTuTK95J7SoJYx
         aIz/NHIonyUtX4DpL6vnsF6yW7Q/o/EmGHEWPJH/WSggzx4jSMszaVHbc/IjVs9wdXkS
         zsXur+sRMw5fwA3PWqJ8zP1vu3vUeEQw+37TFrpNApgKfQl4ENr05IY+f+i2yndeUC0P
         j+MWD2Nr0i6hOE93obptGBAE9EycH2APfickhMry4ro1kTcwRsIE1Yjp8ISAsQnO78Vk
         1Ha6aBrTRzvnSP+iqd3L1uh/2uy0tQ7Ox44tGFYuZftkbzUvY+5SDNfFjUSz/48kZC30
         kUzg==
X-Gm-Message-State: AB4q+uHoM/rwuC+iPbN/G1Pxl8xv1MXTjrSFVZ1EoPgh0tG0zNNga+4Q
	U4FVPJN29gmhQisoTSo1Q475BjEj4tXULB1IPekJOITOHPQFrAXq8nZ7
X-Gm-Gg: AZFdTZdEVETu1uL6qjS2N1YTDya/Ad7B/0nm3hiFqW6IuwaH2KpBd1XT4W/B2Zptwt1
	dfZLW4eH5TafWEMyUduIZ1ZBzoG6Y7FQ53Byv7+BCknJ/cUn/1mynXFxD1pli+RbTxVI3QSRU1V
	SBrOjk9ok6jCRNWv5zbzEYvjp7N+6MsT444KYohgiEk0cb4CU23GQ4ZIOm013gYcLAd7abLfFdX
	0lBuUHsZ3xBVhr4JSpoj1KDeVZFANY/mbilJP09zX7bakrEw2gxUJLZAH5Bw8XWM+BkF/jpKWYj
	QwA0Ggi8ZaId/NMLZ62mp+q+rFe3rlh8/QIQTLNajyUqZTygp+hj/vlk9zYh2Z4tF7LmMXjQIL3
	3v88kWYQjadx7RcsF6D33YMNlbihgA5Mx/vuxVrgv/aK9qA9Q9Qbks98Kn5nS8uqoSpmKs/MGPr
	3rcnmSNwJU1464KQlIF9ixH6aOXS8PcT9P+IpnJpt6zr9DqharKBR+SoKLoj/yUXXJ0YqfzJJkN
	vRaDizpfIRw5qJiKYMAyUqG18q1hmB4d6+Uwr0gl4xe4H0OHMFz0BrF85xxvnRT7K82PHBOX+7+
	BIlHOIn4S1SBNJTo8zQXG1+9qoY/OyLbAaMDHvysFUiU
X-Received: by 2002:a05:701a:8147:20b0:1b5:a9e0:7f with SMTP id a92af1059eb24-1c9b741404amr19759264c88.6.1798499680676;
        Mon, 28 Dec 2026 15:14:40 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:70::])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm83513815c88.12.2026.12.28.15.14.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 15:14:40 -0800 (PST)
Date: Mon, 28 Dec 2026 15:14:34 -0800
From: Stanislav Fomichev <sdf.kernel@gmail.com>
To: Mina Almasry <almasrymina@google.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
	Simon Horman <horms@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	Kaiyuan Zhang <kaiyuanz@google.com>, Stanislav Fomichev <sdf@fomichev.me>
Subject: Re: [PATCH net v2] net: fix skb->unreadable propagation in
 skb_split() and skb_shift()
Message-ID: <azLqtlcInMGYCAN2@devvm16445.scu0.facebook.com>
References: <20261223001347.691421-1-almasrymina@google.com>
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
In-Reply-To: <20261223001347.691421-1-almasrymina@google.com>

On 12/23, Mina Almasry wrote:
> skb_split() and skb_shift() do not accurately maintain skb->unreadable
> when moving fragments between skbs:
> 
> - skb_split_inside_header() moves all fragments out of skb into skb1
>   (leaving skb with nr_frags == 0 and only host-readable linear memory),
>   but leaves skb->unreadable set on skb.
> - skb_split_no_header() unconditionally copies skb->unreadable to skb1
>   even if 0 fragments were moved to skb1 (k == 0), and leaves
>   skb->unreadable set on skb when splitting at skb_headlen(skb) moves
>   all fragments into skb1 (!skb_shinfo(skb)->nr_frags).
> - skb_shift() neither guards against mixing readable and unreadable
>   fragments nor propagates skb->unreadable to a fragmentless tgt, and
>   does not clear skb->unreadable after all fragments are shifted out
>   of skb.
> 
> Leaving skb->unreadable set on a fragmentless skb causes readable linear
> skbs to be erroneously rejected or dropped by paths checking
> skb_frags_readable() (such as validate_xmit_unreadable_skb(), skb_copy(),
> or coalescing), while leaving tgt->unreadable clear or mixing readable
> and unreadable fragments in tgt causes CPU accesses to unreadable
> net_iov fragments or violates the single-source netmem invariant.
> 
> Fix all three paths so skb->unreadable accurately tracks whether each
> skb holds unreadable fragments and skb_shift() refuses shifting across
> mismatched readability when tgt is already unreadable or holds existing
> fragments.
> 
> This issue is theoretical and was found by manual code inspection and
> LLM review; it was not triggered in production. Compile-tested and
> boot-tested with the net_core KUnit test suite; not tested on real
> hardware.
> 
> Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
> Cc: Stanislav Fomichev <sdf@fomichev.me>
> Signed-off-by: Mina Almasry <almasrymina@google.com>
> ---
> v1 -> v2:
> - Propagate skb->unreadable to tgt in skb_shift() when shifting into a
>   fragmentless tgt, and refuse shifting across mismatched readability
>   when tgt is already unreadable or has existing fragments/frag_list
>   (per Sashiko and Paolo Abeni).
> - Drop Stanislav's Acked-by due to the skb_shift() change (keep on Cc).
> - Rebase onto latest net/main.
> - Link to v1: https://lore.kernel.org/netdev/20261211202342.2015074-1-almasrymina@google.com/
> 
> ---
>  net/core/skbuff.c | 13 ++++++++++++-
>  1 file changed, 12 insertions(+), 1 deletion(-)
> 
> diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> index 5562950060c80..5fccbf071dcc1 100644
> --- a/net/core/skbuff.c
> +++ b/net/core/skbuff.c
> @@ -4543,6 +4543,7 @@ static inline void skb_split_inside_header(struct sk_buff *skb,
>  
>  	skb_shinfo(skb1)->nr_frags = skb_shinfo(skb)->nr_frags;
>  	skb1->unreadable	   = skb->unreadable;
> +	skb->unreadable		   = 0;
>  	skb_shinfo(skb)->nr_frags  = 0;
>  	skb1->data_len		   = skb->data_len;
>  	skb1->len		   += skb1->data_len;
> @@ -4591,7 +4592,10 @@ static inline void skb_split_no_header(struct sk_buff *skb,
>  	}
>  	skb_shinfo(skb1)->nr_frags = k;
>  
> -	skb1->unreadable = skb->unreadable;
> +	if (k)
> +		skb1->unreadable = skb->unreadable;
> +	if (!skb_shinfo(skb)->nr_frags)
> +		skb->unreadable = 0;
>  }
>  
>  /**
> @@ -4666,6 +4670,9 @@ int skb_shift(struct sk_buff *tgt, struct sk_buff *skb, int shiftlen)
>  	todo = shiftlen;
>  	from = 0;
>  	to = skb_shinfo(tgt)->nr_frags;
> +	if (unlikely(tgt->unreadable != skb->unreadable) &&
> +	    (tgt->unreadable || to || skb_has_frag_list(tgt)))
> +		return 0;

Any reason why (tgt->unreadable != skb->unreadable) return 0 is not enough?
Why add this extra (tgt->unreadable || to || skb_has_frag_list(tgt)))?
Shouldn't all this be already gated by tcp_skb_can_collapse ?
