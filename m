Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299730;
	b=POMaiokwTrJ/WxwbL3C5kRv9GAJ7jj86aBl3r5XTw8vwXkfihpEA95unJ9Iwfx57eJ38
	 3CDJ776aIbk7B+cf/sN+y+MjkuN6dH/wInwwAneMw6PTlP83ZshEnoXcIjmBwAxWb5uMC
	 VNu2W8MQT7ef/Rnth8hlA0MbBjBDZKLpRIu1P7w0znORx0UDQNvNlGG1OckZha6PsMelX
	 mP6XEK8cIx1NnQ3oqx9E/anthInuBhSOlDVUXg5OsuVsf2Uq/UjP4gixvxupf1q+Smq+R
	 qlGE82uQtbxb1dcic56da5Rol3LLlNVy7vcmKC91KgKq0WqnQkuLtpn0209+EZW/bYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=4qUgSLGjRJmw//guyR/fHk5bLstY9Ic6aY3h22UZyWU=;
	b=r1IZrVDljGzH0WzIPYaQZYzovJCpWXY+/6BTthFedM+FVJqa3eeL/Gv/HUXcq3lhzC4e
	 URWrmEX7SJsGjcA//hAJilHwzA5ZilcPuYzJ6DiHtrYeWA+XIqkXt9Ij7jFJKFGZ/h7LE
	 kP+eibmpdkIEqBzolQDhk8OUSLdTUCC48XJKu9KWUVlAkaQ7UKlUWBdRZc1vyRSS+VBIC
	 gO2K3D9D+KHXqfKOwH58hl06o0033NHL4aR3EkXJ3kfl1coKVNrB1r2vStpaWSGVELDBl
	 qwXwNAEefYBbZTT2FcvukOEfvNeqWDlhvlKdniP1kZDeW9S91TGqzpvIegwbFef1TLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=me5g58QM;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F86D606A6B9
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 12:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F86D606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=me5g58QM
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so110892705e9.3
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 04:08:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796299728; x=1796904528; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4qUgSLGjRJmw//guyR/fHk5bLstY9Ic6aY3h22UZyWU=;
        b=me5g58QMoyawQNzqeS0TeKsm2fqZ3aeFuAtuCxaMoQpAnwQEfr3yco8oajiG6jXN4p
         MPFFJwiVLmH8R4ILzvjYKiPxqirKiWyZHWy5DdC8qaKxF2rBgkN5hENzn7fKZWaC77/4
         1ZDbzlLzZu7EI2Te87znViQ3dSWXH31Ceb070KkLOaiNB8JCoX/hLPTAcmlNjkJQ0VYk
         Yo2T3/5lk6Kl2k6HR4tUQX/Z4bIgTxDrpKIgZAWMmvFcZgFgaKtMqcCOaB0f7TBOkbhE
         MjTO6e51uBWMc0t9Z9YVa4Xl0z/O0O1kniiVaz8XblDq1NVJHH1X9XBCTMUzXwqbGN7i
         jCxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299728; x=1796904528;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4qUgSLGjRJmw//guyR/fHk5bLstY9Ic6aY3h22UZyWU=;
        b=kYroK1gssj2Kwd1vfNT7Q5aP52ZoWUHaTeInA5qFBk5CHsUrYfEdw123yAdjz85uo3
         /K1PrITKCK7d8aVaW9xi3fuMCn3IBjGUd/TydHVqAP8aStsbhe1B7iE6ePslWYp7l17M
         Wnu2wRHhOgAYho1WFalxAd/dB6yeBbmz1wLnnempHi3KvKYr/Pi6YPUHL7Am6TJbWaST
         baS6ikxZcRuj0iOCd+B/aYfzWfKA2XYIoZIFr9QtZGlNDoMnxMlSzGOZL7z5+YsPCysX
         GzSEehgRSjWoGHx7hUeaVWK54Kf+BjOeD44L4F0KV2NUDUkT2czv+Q60C2FWWDtvU3cP
         VNdA==
X-Gm-Message-State: APuU4Z/4hEOuDnWefjrMW963id9vqRpJZIT8CFpxGo1844kxvQBV/ust
	rZI5VfUciTJIG8H6Fji3GywJVWX2fyBrq0MLOhKGnemzVYvm6pbxVEoc
X-Gm-Gg: AZFdTZfPbg05uhZBhBQIsJyB64+SFxQcgPJAHkoeJF0uCXhK4Th+gimTTQmucn6D5jk
	aL2cUXPH4QhqvTBX6vSUt5zdxD58zKFySKUTN4vaGTN1e6J/xFC8i2yBB+Pw+tl7hovDbXJuaWp
	aTtmLl66Nl4qmqCoQBpCETY9UfZTIdnrt21ZtQrJA6YVInyme0qp/4cnnmM0iQJu32Jeev0kgJy
	GeJCg5g90906Ho9umepcW5lqp5FmA5URC2Z9mae/a03EXc3l25HMnGNOjnKSO27lVAGYxAbUUEW
	6DgnHuAphYDAUVFcZGwI+2sxoox0+qrb69ym8c7XM1obhf6JXNyuQ8pQctPN7FkOVbC+pILfDmL
	CaRjImtCTb+Fw7dOkAXi2Rqc7FEtx9lyASGWdLC+IMZovIFjWHwt+8XcYiOBGJDCos6yMZ1Zl7+
	1YR8guRB+bklRHQv980ZMzofqxl7bYQDNRjWrX4L241oM+/NC1LM8iZh3e3C0qcHFmqWnyRvPLF
	kMKv+B+dXYJwNKf9rixXI6lvY31ONPWEQ/TW0F06Oe1HIah8b9MUXzMOSHu/SNHESZHkq6fcaYW
	udx18sHXJV0zd8sz7Sk1KGLKBdUF4Xfs5IgcC3mzOlJU2eAHNcRLMgQxD42k+kz+xAI7oSerf2B
	cvCJ2H0Dw3vqmCG04KZXxss9IRA4kFd1CeA==
X-Received: by 2002:a05:600d:a:b0:4bb:aa4f:c01d with SMTP id 5b1f17b1804b1-4bbaa4fc151mr462654865e9.1.1796299728417;
        Thu, 03 Dec 2026 04:08:48 -0800 (PST)
Received: from pc.tail250202.ts.net ([87.110.86.243])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f281sm80338407f8f.22.2026.12.03.04.08.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:08:47 -0800 (PST)
Date: Thu, 3 Dec 2026 14:08:46 +0200
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, willemdebruijn.kernel@gmail.com, 
	jasowangio@gmail.com, andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, peterpenkov96@gmail.com, maheshb@google.com
Subject: Re: [PATCH net] tun: reject iterators that are not user backed in
 NAPI frags mode
Message-ID: <p3zscayysvtdu33s5dpjxnk2vf5befehvkaxdmqslany7z7rvk@f3eocm4bt2uh>
References: <20261129171337.815175-1-janislacis06@gmail.com>
 <179605890863.3146.9327234366805987306@kernel.org>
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
In-Reply-To: <179605890863.3146.9327234366805987306@kernel.org>

On 30 Nov 17:15, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 (1) · Medium: 1 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The new early return `if (!user_backed_iter(it)) return
>   ERR_PTR(-EOPNOTSUPP);` in tun_napi_alloc_frags() runs before…
> - [Low] The commit message understates what the bug does.
> 
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but the same 'skb
>   lengths do not match the fragment layout' bug stays reachable with a…
> 
> --
> 
> tun: reject iterators that are not user backed in NAPI frags mode
> 
> This commit adds a user_backed_iter() check at the top of
> tun_napi_alloc_frags(). Iterators that are not user backed, such as the
> ITER_BVEC used by io_uring fixed-buffer writes, are now rejected with
> -EOPNOTSUPP. Before this, the fragment loop read bio_vec entries as if
> they were iovec entries.
> 
> Link: https://lore.kernel.org/netdev/willemdebruijn.kernel.3587ccd7685e2@gmail.com/
> 
> > This can result in an SKB where the sum of the fragment sizes does
> > not match skb->data_len. This was reproduced using an io_uring
> > fixed-buffer write to a TAP device, see the reproducer code below.
> 
> [Severity: Low]
> The code change itself is fine, but does this description understate
> what the bug does?
> 
> In tun_napi_alloc_frags(), bvec[i] is read as a struct iovec. On 64-bit
> little-endian, iov_len overlays bv_len | (bv_offset << 32), so fragsz is
> 4096 when bv_offset is 0:
> 
>     const struct iovec *iov = iter_iov(it) + i;
>     size_t fragsz = iov->iov_len;
>     ...
>     frag = netdev_alloc_frag(fragsz);
> 
> netdev_alloc_frag() does not zero the memory. Later, tun_get_user() calls:
> 
>     err = skb_copy_datagram_from_iter(skb, 0, from, len);
> 
> This fills only data_len bytes of the frags and returns 0 once len is
> used up. The skb is then passed to napi_gro_frags().
> 
> With the reproducer output (len=5042, data_len=946, frag_bytes=4096),
> 3150 bytes of stale page-frag memory sit inside a frag labelled 4096
> bytes.
> 
> Could anything that walks frags by skb_frag_size() read or transmit that
> memory? Two examples are an SG-capable NIC driver after bridging or
> forwarding, and skb_segment().
> 
> If so, could the commit message mention the possible kernel memory
> disclosure, so stable and security triage can weigh it properly?

I have reproduced only the length mismatch, I have not verified whether
this can lead to a kernel memory disclosure. I'll mention the
possibility of it in the v2's commit message.

> > diff --git a/drivers/net/tun.c b/drivers/net/tun.c
> > index ae05b1e58abaa..864945f2fac20 100644
> > --- a/drivers/net/tun.c
> > +++ b/drivers/net/tun.c
> > @@ -1502,6 +1502,9 @@ static struct sk_buff *tun_napi_alloc_frags(struct tun_file *tfile,
> >  	int err;
> >  	int i;
> >  
> > +	if (!user_backed_iter(it))
> > +		return ERR_PTR(-EOPNOTSUPP);
> > +
> 
> [Severity: Medium]
> Can this early return leak a recycled skb cached in tfile->napi.skb?
> 
> The return happens before napi_get_frags(), and before the free label
> that calls napi_free_frags().
> 
> tfile->napi.skb can still hold an skb from an earlier write. That
> happens when napi_gro_frags() returns GRO_MERGED_FREE:
> 
> net/core/gro.c:napi_frags_finish() {
>     ...
>     case GRO_MERGED_FREE:
>         if (NAPI_GRO_CB(skb)->free == NAPI_GRO_FREE_STOLEN_HEAD)
>             napi_skb_free_stolen_head(skb);
>         else
>             napi_reuse_skb(napi, skb);
>     ...
> }
> 
> napi_reuse_skb() ends with napi->skb = skb, and tun_get_user() then
> just unlocks napi_mutex.
> 
> Now suppose the next write is an io_uring IORING_OP_WRITE_FIXED
> (ITER_BVEC) to the same IFF_NAPI_FRAGS device. tun_get_user() jumps to
> drop with an ERR_PTR skb:
> 
> drivers/net/tun.c:tun_get_user() {
>     ...
> free_skb:
>     drop_reason = drop_reason ?: SKB_DROP_REASON_NOT_SPECIFIED;
>     if (!IS_ERR_OR_NULL(skb))
>         kfree_skb_reason(skb, drop_reason);
> 
> unlock_frags:
>     if (frags) {
>         tfile->napi.skb = NULL;
>         mutex_unlock(&tfile->napi_mutex);
>     }
>     ...
> }
> 
> The ERR_PTR skb is not freed. Then tfile->napi.skb = NULL drops the
> only reference to the recycled sk_buff and its head buffer.
> napi_free_frags() at NAPI teardown cannot reclaim it either, because
> napi->skb is already NULL.
> 
> A write that GRO merges followed by a fixed-buffer write would then leak
> one skb per pair, with no limit. Before this patch, the bvec write
> reused the cached skb instead.
> 
> The existing -EMSGSIZE early return just below has the same flaw.
> However, this check adds an easy way to trigger it for a whole class of
> iterators.
> 
> Would it be better to do the user_backed_iter() check in tun_get_user()
> before taking napi_mutex? Another option would be to clear
> tfile->napi.skb in unlock_frags only when it was actually used or freed.

Instead of moving the check to tun_get_user(), we can do goto free in
tun_napi_alloc_frags() if the initial check is false. napi_free_frags()
is NULL safe therefore no issues arise. I'll do that for both
user_backed_iter() and the existing -EMSGSIZE branches.
 
> >  	if (it->nr_segs > MAX_SKB_FRAGS + 1 ||
> >  	    len > (ETH_MAX_MTU - NET_SKB_PAD - NET_IP_ALIGN))
> >  		return ERR_PTR(-EMSGSIZE);
> 
> [Severity: High]
> This is a pre-existing issue and was not introduced by this patch. Can
> the same mismatch between skb lengths and frag layout still be reached
> with a user-backed ITER_IOVEC iterator? The new check lets those
> through.
> 
> When tun_get_user() is called with msg_control set (the vhost-net
> zerocopy TX path, TUN_MSG_UBUF), zerocopy is true and copylen stays
> short:
> 
>     copylen = min(hdr_len ? hdr_len : GOODCOPY_LEN, good_linear);
>     ...
>     if (frags) {
>         mutex_lock(&tfile->napi_mutex);
>         skb = tun_napi_alloc_frags(tfile, copylen, from);
>         ...
>         zerocopy = false;
>     ...
>     err = skb_copy_datagram_from_iter(skb, 0, from, len);
> 
> Inside tun_napi_alloc_frags(), linear is the length of the first
> segment, which the guest controls:
> 
>     linear = iov_iter_single_seg_count(it);
>     err = __skb_grow(skb, linear);
>     ...
>     skb->len = len;
>     skb->data_len = len - linear;
>     skb->truesize += skb->data_len;
> 
> Suppose the first segment is longer than copylen, for example 1500 vs
> 128. Then skb->data_len wraps to roughly 0xFFFFFAA4 and truesize wraps
> as well, while skb->len is 128.
> 
> Would the following eth_type_trans()->skb_pull_inline()->__skb_pull()
> then see skb->len < skb->data_len and hit BUG()?
> 
> If the first segment is shorter than copylen, the frag sizes exceed
> data_len instead. That is the symptom this commit describes.
> 
> It looks like the cause here is the length argument passed in, not the
> iterator type.
> 
> Reaching this needs an IFF_NAPI_FRAGS tap used as a vhost-net backend
> with experimental_zcopytx=1. Once that is set up, the guest's TX
> descriptor layout decides whether it triggers.

I'll look into this and send a new patch if needed.

pw-bot: cr
