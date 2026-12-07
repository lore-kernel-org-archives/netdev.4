Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659229;
	b=EvOdRiQja1ymK6faIoCr6h1AsQ4uiaGKTd+NjC/B9yYJXlzPelopoYy6QJ4jU6gtjluq
	 mr1BJ7Gp/IseMogo1jnD/OZGLw3+bhjmrtArU4qQ9muG+npzETAq9v0H/HqcZTbknGiMy
	 i47NymAuSn5LmRSeupsNTKduQSjjJEQjHDQo+/TRb8wbwgo/rSyD4QJ2Yi3m8ptNQQ6MM
	 +wF2MOJM+Z6mHAjUritP1lQ2fZrdO/yGOn6WeNk0uXMT5W5Qt5UpMdURt/LNGiiW6pCWw
	 o+JMz2khJdk8muEAy0Jgv63qy5A208LWDtFMEuiB7RydVkwbRw1EEwDjO+y5nPGGngg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=Zr9/fUj+S4qysDwFye9feSTrgKT0+ZmOJ14EmpGbaDs=;
	b=LlG9VTWWJn2xksJoOU9cQ9as7LM5e/9A9OITppYaBYJzTe0XbmFu5T1Paf3lpQLbt27/
	 +u6/cm1nmxmOtAEwoL4Ufsp/IKEmaZ4+wCaebkPIjDWJL1Yv2ehFxsjojXJ39M+yQ9T2j
	 qRmc1v4fduz9GXxTVRxQnV/Dsk+2c+mWB6RE7sGpxHfO/Gi7TdFk6NIui1kPPszgik47S
	 Kwq1rGvcoz31H03SWX/fbvzo4zrGq8YMDVA3ytdR3qkYFbkGdjdWDHzP/sIAlFwMAwvSi
	 0/0gDjg/ISpW54VnKAYsyOUsMYt41LLh3+1zwbc8QBrSbVKJc34oGXyGFCDexPTC47w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Stc4E7lk;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79EC8606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 16:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79EC8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Stc4E7lk
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so35366035e9.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 08:00:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796659228; x=1797264028; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zr9/fUj+S4qysDwFye9feSTrgKT0+ZmOJ14EmpGbaDs=;
        b=Stc4E7lkIVDMpgiU8kKZgEsjxsrwPSC18BI5YULuhYldGUvRqoCrRwxQTpZxGmlmrx
         i/3YerGezQqGSt+RqV/1YY6SI/UjRSQfDuGIMRmvpWWm2OLyAn+TnFpMi8BfxbBhRii2
         iOYVl7+73nBDmY3rQmLb0aVj6rEEsxlcxkDaFrxQXzKzGMnF8drxmyrmM/XatW54Si3H
         WtsP942zTNjcyBtcclNw16vb05Okrzsvol+KCXZRMSWBz/9AmIXSSOO8XYK7rdu8HXpK
         Il/1BLlKyximgrN0xLlKYFJPAO9uOfbuiqCy1xlt/Z9tfNzKPUWVJeWtwlD8uiD8hhpl
         x4zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659228; x=1797264028;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Zr9/fUj+S4qysDwFye9feSTrgKT0+ZmOJ14EmpGbaDs=;
        b=h1Xi/VzuVHls8zxk4T6YZSBAXBlOvJbHWWzGaCL92+pUyXTbtdn+WNIFZz5OX4gixs
         kMnqIS3PLD7wd4Um2d9Xnk0/4jPTaUyhPiOzAypLzrl2ozlvzqBXkKBLSM5XOOLoIkeF
         2qdLitC096JbE/Sof+Bkw/cCTBS8abLA7RsTocw7jn0kcXfeRN9fsugu+gurrYGDr5bS
         pfQv04TYTmP6zIRYgrUmF5dL/fpQEWGQzqO5q3P28RcSC4GiXk9PuqlDbgYPkX9KnsT9
         EtPptPbuhIX/lMJ/j5O5Mt5MfhdbEm5Gj9YrXaSiDOtMTLyN5rwCwTu5tZK4EDOvWzT3
         Z7PA==
X-Gm-Message-State: APuU4Z/gJM3PvbAyLUr4Rc7qWU+HkxfjyK1x3iyCpFecwKnTaIEy4q8B
	MATukEz82HaKTgQygJ86FNFngzsbvZPhxZ71wanTLqdtj591fpZeRkbL
X-Gm-Gg: AZFdTZecdajs+AYmarEYFu49B9eqS+D2Tit57Ckz86qiX3GjxiXDQTxqbny2DsWlFVO
	808+gkkAhTxhW5eB2rtYZk8wlecmhyo9mBrC7UgAPPhyVI4rocQsCXbvB+uORvz8Wqvx5GPETwl
	xThtXG2N3JATJMJMlf+Tqbe5Psr+tPA+fbfafkIdWzGwTX/niYgOQIWtAaiMBQ9LTZ0J5uI2OSm
	alwiCJyEYLBOSQgoVHFvVHo8Cq2HZVvXP0riXu7pCXewmqjnuHb37gN0Bz7U2rSM3fYimsDvqP1
	xmN+7mLF/NHvbWm+8MA29w20mLYRAUWUeLheLG32s0IqLy2Fc4O9ks+TZIjtISyCPZf3vfZJIDt
	nwpPXT30t9ufTASCpM242wHy1IRR43GeK5NbhrARVxP93xrZZnyDK5G14tCy6Qn799TZBqWqkIe
	UgQ7U3mASSeecJeZcqdAwegn5+Raq3lV86RR9STfvkIcNqe92y8RYDK23zbcIpWbepdOBu5Bd2E
	4dnacxLzbKEGhZOCR/Ki55VH+BGuqb3hnZGJbTjmyYJquqBRqOuuN9A5OEjkR9fzIX1mWf62Pqv
	i66h4j8T5OGvmFTmOnqs0q03KwwgMwhR1onxKnlFtrxEzWZ7GT8WEt55IS6U535NTMJzdFfnI5h
	TnzP9iNyGi9/kj2lBRQJqvTBRIL905A208g==
X-Received: by 2002:a05:600c:a48:b0:4a1:da58:1ee with SMTP id 5b1f17b1804b1-4bbeb8ef5ebmr238135515e9.31.1796659227019;
        Mon, 07 Dec 2026 08:00:27 -0800 (PST)
Received: from pc.tail250202.ts.net ([87.110.86.243])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm429126225e9.3.2026.12.07.08.00.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:00:26 -0800 (PST)
Date: Mon, 7 Dec 2026 18:00:26 +0200
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, willemdebruijn.kernel@gmail.com, 
	jasowangio@gmail.com, andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, peterpenkov96@gmail.com, maheshb@google.com, 
	stable@vger.kernel.org
Subject: Re: [PATCH net v2] tun: reject iterators that are not user backed in
 NAPI frags mode
Message-ID: <xbpww6b3teovtyuf7ehldkfs2ehzjlfyngvpdqjjzrindn7pei@cvqvqhaidwkz>
References: <20261204152303.1731917-1-janislacis06@gmail.com>
 <179648532908.3146.9858580034054402326@kernel.org>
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
In-Reply-To: <179648532908.3146.9858580034054402326@kernel.org>

On 05 Dec 15:42, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 (1) · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] tun: -EOPNOTSUPP in tun_napi_alloc_frags() triggers io_uring
>   EAGAIN retry loop
> 
> Pre-existing issues:
> - [High] tun_napi_alloc_frags() can still build a malformed skb after
>   this patch.
> 
> --
> 
> tun: reject iterators that are not user backed in NAPI frags mode
> 
> This commit makes tun_napi_alloc_frags() reject iterators that are not
> user backed, returning -EOPNOTSUPP. The reason is that the fragment loop
> reads the iterator segments as struct iovec, and an io_uring fixed-buffer
> write uses ITER_BVEC. Both early error paths now go through the free
> label, so any skb cached in napi->skb is released.
> 
> Link: https://lore.kernel.org/netdev/willemdebruijn.kernel.3587ccd7685e2@gmail.com/
> 
> > diff --git a/drivers/net/tun.c b/drivers/net/tun.c
> > index ae05b1e58abaa..f0e254a194c8a 100644
> > --- a/drivers/net/tun.c
> > +++ b/drivers/net/tun.c
> > @@ -1502,9 +1502,16 @@ static struct sk_buff *tun_napi_alloc_frags(struct tun_file *tfile,
> >  	int err;
> >  	int i;
> >  
> > +	if (unlikely(!user_backed_iter(it))) {
> > +		err = -EOPNOTSUPP;
> > +		goto free;
> > +	}
> > +
> >  	if (it->nr_segs > MAX_SKB_FRAGS + 1 ||
> > -	    len > (ETH_MAX_MTU - NET_SKB_PAD - NET_IP_ALIGN))
> > -		return ERR_PTR(-EMSGSIZE);
> > +	    len > (ETH_MAX_MTU - NET_SKB_PAD - NET_IP_ALIGN)) {
> > +		err = -EMSGSIZE;
> > +		goto free;
> > +	}
> 
> [Severity: Medium]
> Can returning -EOPNOTSUPP here cause trouble for the io_uring path this
> patch is aimed at?
> 
> tun_chr_open() sets FMODE_NOWAIT, so io_write() makes the first attempt
> with IOCB_NOWAIT set. If ->write_iter() fails with -EOPNOTSUPP while
> IOCB_NOWAIT is set, io_write() turns it into -EAGAIN:
> 
> io_uring/rw.c:io_write() { ...
> 	if (ret2 == -EOPNOTSUPP && (kiocb->ki_flags & IOCB_NOWAIT))
> 		ret2 = -EAGAIN;
> 	/* no retry on NONBLOCK nor RWF_NOWAIT */
> 	if (ret2 == -EAGAIN && (req->flags & REQ_F_NOWAIT))
> 		goto done;
>     ...
> }
> 
> For an IORING_OP_WRITE_FIXED or IORING_OP_WRITEV_FIXED write to an
> IFF_NAPI_FRAGS queue, that leads to three different results.
> 
> With RWF_NOWAIT, userspace gets -EAGAIN. That looks like a temporary
> condition, but the write can never succeed.
> 
> Without RWF_NOWAIT and with the device IFF_UP, the request goes to
> io_arm_poll_handler(). tun_chr_poll() reports EPOLLOUT at once, so the
> request is requeued and fails again in the same way. This continues
> until apoll->poll.retries runs out (APOLL_MAX_RETRY is 128) and the
> request is punted to io-wq. There the last attempt runs without
> IOCB_NOWAIT and finally returns -EOPNOTSUPP. Every attempt also passes
> through the drop label in tun_get_user(), so one rejected write adds
> 129 to rx_dropped.
> 
> Without RWF_NOWAIT and with the device down, tun_napi_alloc_frags() is
> still called, since the IFF_UP check in tun_get_user() comes after skb
> allocation. The error is rewritten to -EAGAIN as before, but
> tun_sock_writeable() needs IFF_UP, so tun_chr_poll() returns 0. The
> request then waits for EPOLLOUT instead of failing, and can stay stuck
> until the interface is brought up.
> 
> The function already returns -EINVAL for a bad segment layout. Would
> -EINVAL, or some other errno that io_write() does not rewrite, be a
> better choice for this check?

I reproduced the retry behaviour using the original reproducer, observing
129 calls to tun_get_user() for a single write. I will change the error
from -EOPNOTSUPP to -EINVAL.

I'm not sure if I'm missing the meaning of -EOPNOTSUPP, but this
io_uring error handling seems questionable to me.

> [Severity: High]
> This isn't a bug introduced by this patch, but can the same "sum of the
> fragment sizes does not match skb->data_len" symptom still happen with an
> ITER_IOVEC iterator that passes the new check?
> 
> Nothing here checks that len matches iov_iter_count(it). In tun_get_user(),
> when msg_control is set (vhost-net zerocopy TX, TUN_MSG_UBUF), copylen is
> cut short and zerocopy is set before the frags branch:
> 
> drivers/net/tun.c:tun_get_user() {
>     ...
> 	if (msg_control) {
> 		...
> 		copylen = min(hdr_len ? hdr_len : GOODCOPY_LEN, good_linear);
> 		linear = copylen;
> 		iov_iter_advance(&i, copylen);
> 		if (iov_iter_npages(&i, INT_MAX) <= MAX_SKB_FRAGS)
> 			zerocopy = true;
> 	}
>     ...
> 		if (!zerocopy) {
> 			copylen = len;
> 			linear = min(hdr_len, good_linear);
> 		}
> 
> 		if (frags) {
> 			mutex_lock(&tfile->napi_mutex);
> 			skb = tun_napi_alloc_frags(tfile, copylen, from);
> 			...
> 			zerocopy = false;
>     ...
> }
> 
> zerocopy is only cleared after the call, so the copylen = len reset is
> skipped. tun_napi_alloc_frags() then gets copylen (128, or a hdr_len the
> guest picks) while the iterator still covers the whole frame.
> 
> Inside tun_napi_alloc_frags(), linear is the length of the first
> descriptor:
> 
> 	linear = iov_iter_single_seg_count(it);
> 	err = __skb_grow(skb, linear);
> 	...
> 	skb->len = len;
> 	skb->data_len = len - linear;
> 
> With a single 1500 byte descriptor, skb->len becomes 128 and
> skb->data_len wraps to about 0xFFFFFAA4. skb_headlen() wraps back to 1500,
> so the head copy and pskb_may_pull() both succeed. For a TAP device the
> next step is:
> 
> tun_get_user()
>   eth_type_trans()
>     eth_skb_pull_mac()
>       skb_pull_inline()
>         __skb_pull()
> 
> That pull leaves skb->len below skb->data_len, and __skb_pull() calls
> BUG().
> 
> Could a guest crash the host this way, just by sending a frame of 256
> bytes or more in one descriptor with a zeroed vnet header?
> 
> A second case: the first descriptor is shorter than copylen and more
> descriptors follow. Then data_len = copylen - linear, but frags[] gets the
> full lengths of the later descriptors. That is the mismatch the commit
> message describes, and the iterator is a valid ITER_IOVEC.
> 
> Reaching this needs vhost_net loaded with experimental_zcopytx=1, plus a
> TAP queue created with IFF_NAPI_FRAGS (CAP_NET_ADMIN). vhost can still
> attach to such a queue through tun_get_socket().
> 
> Would it make sense for frags mode to use copylen = len (or never set
> zerocopy) in tun_get_user()? Another option is for tun_napi_alloc_frags()
> to reject len != iov_iter_count(it).
> 

I will try to reproduce the issue. If I'm successful, I'll send a second
patch.

pw-bot: cr
