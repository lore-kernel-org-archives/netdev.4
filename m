Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889952;
	b=3s42+EXmMLWFoYPpOYyI2qYPlxicvF7E8iahPGskzPm5+cy9zYcW+u2efEKwEmbTrk0D
	 r4+k0ivxZ8z5w2LxG3gQIyrMPFmJyusWid7FsU5TWQrls3U39AghWjBVDriuOX1MW01nZ
	 3xOXOCbZ2oOjhtFsyAGNh0Hz2pCJrbrDH9MLk/PIdurZ1A9MDrX0aDLdsm2Kvs/Eg8CQE
	 dZWZBgd8HOoCIIjoHKaDvNCZ/FjqvkDUkwDt6JpIpW60JMM9zBrOPIuGsChWttEXjzFfV
	 W3t75ElDEFMerRMj2fF3uvb6KtMFlH5MF7EPgqIy+kuUYnPVhzeRmcv7nsJlazor8Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=gBlxxhBGuUg0EvnKDZtQtoqt1veRwa4NTMxYufmyRqA=;
	b=XDv16EdwJH5aRgspwbSW2SpY3PtZ+/MqokENF17S3Xr9scRBPnfuxvyZxuUKDvlIoMRz
	 xIraHKHkYpl6gtBl8n/1uV19yMokBJ2INRLmvYCjIPdET1pMc/WWrwHq7srr/Qe1qcOE9
	 jOybLQt5r1SNXHlMoLl9Vf+/luV0sSeRPVJJUU2v3kAoTXjzmFkyD0SeHF+QVDUgRqMEW
	 lchPSVD8uswa1CVA70VIIorSB3WhtPVJQ5QoYQnU8bjIuKUOI0074NkLKXdldwIf6WmSM
	 SD1AYy8A6gPFmTRW+wUSQ9k1/XP2xs3ACuMh/+7yNitqO8SZl60fZ0b1UA1Zg44zJKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fMMiwLvm;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7AAC606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7AAC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fMMiwLvm
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so2097091c88.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:05:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796889950; x=1797494750; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gBlxxhBGuUg0EvnKDZtQtoqt1veRwa4NTMxYufmyRqA=;
        b=fMMiwLvmLqRHLEHlUI8QX9MiXc4Wxyo1SpnzJ8ur68Z3R7fHjp/MERxUgaJ8OhrdIj
         caRTeRbPIZZjfJFDF6fQYykD4WFQXVhruGE1DRUkJCr/s8Adah+ekkbAAjQklsx8FCQG
         WlT8xNmvip+bvW2fSzAEQRJ1Gg6ySOAAlpef3w2ciJrPUBJOaow8KZTLczhCbLgFes3G
         3SDrpvfx8UI3y13Rd90RgdRN8TFsJwb4M/yhKnrsP7JyQeFa16cPUpimiHnSyvlScVd6
         NuZ7IrlPVmvvZrJsBAU40pIigchlvKhWQMa3j5P2pwpAo2AcGdcQolWTYAseLBasmP7T
         4xIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796889950; x=1797494750;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gBlxxhBGuUg0EvnKDZtQtoqt1veRwa4NTMxYufmyRqA=;
        b=c9JqKZVj7UVt6WB2ZsYJyhDRnQQVboK0Qh9FT4hJdEJBg0j2ByDZTsVqJPmIIgiYNX
         D0JcTMePxyr5CEx0CLuXNVy6QCfGs83mbT+7IepgXOaH/ayC0wChVScaiEpN27tZG7xB
         v0MnzPY3p/3ItXovKwFNDAb5o3BK5kjMLqI39yUGeswhBtuTYrxk3V27Fa6d6/76lrgj
         R2pitjen+Xs10ye3/kZcwidlVgl/DVGTr4ontUcuG3iJ9t3PzbwPlVcIrsBXdLhYqZSe
         Pb7jzz2cAd/nCJRkMuUmZIqtH0317dEScPBlbl2PRXmKlb+zbMyKl9PBoQVkq6ioGAOv
         TfqQ==
X-Gm-Message-State: AB4q+uFaRjgcQXauYvJJSQ020M1jQiiJgTzSKb/u8ALHIwz6O1J0Om3D
	XWUzRAMlazNtaqjzsg5DD5jKUu0ZNID8nPrcCooWcbIoJTJHExpyqrMS
X-Gm-Gg: AZFdTZc3aVKYLu7+FutxfmaW8sPJMIEN/PDPZGFlYuS9np2svpbsSRIt1K+/2fSwCzr
	zkEsO0L8sV2D1qmrDZIE3S+WZapEuoIbPHHC2fLIc3gxiohxkOkpe/3qAm9iYEBHUpd6AFFX8HV
	JciurtCj2Z6EbSeu1OheCgnMGAZer0SJbPo52uenj3Vg5ld93t0wFCPyUbq3FA2PlM9+dquYgd0
	k1NQHKtqOV+C0NZxkNJUyGmIcRXtZMEE7fjpy13Vv2Are8SKEtnGuPAbb3LLPsfv2LXibr2WVDH
	wgv00CuvqiIXA7dK+Hd9vsTAuXOWRSwmuQXNH9h+e5Q+eq3YzxvjoGt8Lra5eOhNwuxdhs7/rsZ
	omKwbJN8dx84HH0oBWPGKGq8ERANGnSwQLJLydNAReDM54bLvrjJU98oV6PVC1GPTxQ0umgVHdu
	rnioHPapeUiL6/CQnAK6ZUMXWOL1BqFOYkZkY9dTijveUTlCIpSlsOpo6PAKKtciTKxU7jSRGrS
	rD2Q9wwFP64fyRg6ECfozoaU0XW9mwXFfXOvakMQBEcHMmmUHPheaTvhnl/qnNsX0HVSpDwUKxZ
	bF/sPqIi7UlUeNKJJPmLc4UJX6LvOw==
X-Received: by 2002:a05:7301:1446:b0:387:481e:77c3 with SMTP id 5a478bee46e88-389bc373b67mr4979738eec.23.1796889950312;
        Thu, 10 Dec 2026 00:05:50 -0800 (PST)
Received: from gmail.com ([2a03:2880:9ff:6a::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef24cbcsm17804167eec.5.2026.12.10.00.05.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:05:49 -0800 (PST)
Date: Thu, 10 Dec 2026 00:05:47 -0800
From: Narcisa Vasile <narcisav.kernel@gmail.com>
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Mina Almasry <almasrymina@google.com>,
	Narcisa Vasile <narcisav.kernel@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Kaiyuan Zhang <kaiyuanz@google.com>,
	David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
	John Fastabend <john.fastabend@gmail.com>,
	Jakub Sitnicki <jakub@cloudflare.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org
Subject: Re: [PATCH net v3 4/8] inet: frag: propagate unreadable flag during
 fragment reassembly
Message-ID: <axpdWwq4nqH9uY9l@gmail.com>
References: <cover.1796769075.git.tavip@google.com>
 <ee3dde496ad3c06ff12c36d822a7f04dc3ee4c71.1796769075.git.tavip@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ee3dde496ad3c06ff12c36d822a7f04dc3ee4c71.1796769075.git.tavip@google.com>

On Wed, Dec 09, 2026 at 03:06:59AM +0000, Octavian Purdila wrote:
> When IP fragment reassembly combines fragments that land on different RX
> queues (for example a readable first fragment followed by an unreadable
> net_iov fragment from a devmem or io_uring zcrx queue), the reassembled
> head skb keeps head->unreadable clear while chaining the unreadable
> fragment onto head->frag_list. Subsequent callers that check
> skb_frags_readable(head) before pulling or copying data -- notably
> __pskb_pull_tail() -- then hit BUG_ON(skb_copy_bits()) when reaching the
> unreadable frag_list member.
> 
> Similarly, when inet_frag_reasm_prepare() wraps a first fragment that
> already carries an unreadable frag_list into a freshly allocated clone
> skb, clone->unreadable was left clear.
> 
> Propagate fp->unreadable onto head->unreadable in
> inet_frag_reasm_finish() when chaining fp onto head->frag_list (after
> skb_try_coalesce() declines mismatched readability), and compute
> clone->unreadable from clone's frag_list in inet_frag_reasm_prepare().
> Unlike rejecting mixed-readability fragments outright, this preserves
> fragmented datagrams for consumers such as io_uring zcrx that handle
> readable and unreadable fragments individually.
> 
> Because head->unreadable can now be set solely due to an unreadable
> frag_list member while head's own frags[] hold readable pages (or vice
> versa):
> 
> - Recompute skb->unreadable via skb_recompute_unreadable() when
>   frag_list is detached in ip_fraglist_init() and ip6_fraglist_init(),
>   after trimming in ___pskb_trim(), and after carving in
>   pskb_carve_inside_nonlinear(). Otherwise a stale skb->unreadable bit
>   remains on a readable skb, causing spurious -EFAULT on trimmed or
>   extracted datagrams or allowing skb_try_coalesce() to mix readable
>   and unreadable frags.
> - Update validate_xmit_unreadable_skb() to validate all shinfo->frags[]
>   via skb_frag_net_iov() instead of unconditionally dereferencing
>   frags[0], and walk unreadable frag_list members as well.
> 
> This issue was found by code inspection while developing per-socket
> devmem RX and reproduced and verified with the accompanying net_test
> KUnit tests.
> 
> Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
> Signed-off-by: Octavian Purdila <tavip@google.com>
> ---
>  include/linux/skbuff.h   | 21 +++++++++++++++++++++
>  net/core/dev.c           | 40 +++++++++++++++++++++++++++++-----------
>  net/core/skbuff.c        |  4 ++--
>  net/ipv4/inet_fragment.c |  7 +++++++
>  net/ipv4/ip_output.c     |  1 +
>  net/ipv6/ip6_output.c    |  1 +
>  6 files changed, 61 insertions(+), 13 deletions(-)

Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
