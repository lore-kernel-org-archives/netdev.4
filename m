Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711798;
	b=P6R1MQpubNc3PX/mYoczN9PwnguCIELCd0q2tsIOdi0daZaoJmSk/Cun3jvne9keAqpQ
	 7sfgjpORw8VT7hGX0wPoWQipxgbs1rOKZ1GdulLRcxEMf/ZVZSvz1dTwPBCeXZ49q7X89
	 bEfy3ldMGKrJcIoCG4Mzb3uqRcZJIWSjuVCT3ba+r2nYlMiXzj1f9XJNgMR1TiRkTLmMJ
	 kqcd7N6ZAv48YiWfqU8zUkXepkn31kGmeTh/tEB0CmDf7bMSNwaODpHuIhEIVLlLFPe5V
	 osz4vDkOBqain2Yd2/jhKBvHMP47vcS2HAXaYXyFcAcuN7avkHToId8LE7KN3Qc7eVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=bFDXqKKyGLu1XW73bVuXIL/ZIfOO5l/YFkuSudqg8wc=;
	b=3P260bS+ZiP//7vg7Jo9nlZnTz9jtZGgr6diT4Y2sDaQf5pGvI3VRPtILBcO+34uVBgA
	 jHTc//B1+/kn3oux2vF52w7J6Eng6Hwep+g54/dF9RSvoh9j8iY8ac+ApjvpCMbPL9h2b
	 wbN+DcwLpdJN+p84QvEVODSDkPPaTZNqEfZ5DZtVTHvEaE9xFtMPPqROUnoa44xPjfxgm
	 To6IIT1WMTaPg5YCG9yOhIlOrMrehb2H7lSELRjg+xZYc21mgVmhC96ddSjkXSxuxCRZc
	 vCJGqvRLxkodyiqmCb9v4lhQ2pbXACuVSjEarirddAH3ddYQf3eK5nj5UeLASEaLZ2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="driCwD/S";
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63482606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 06:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63482606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=driCwD/S
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so663975c88.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 22:36:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711796; x=1797316596; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bFDXqKKyGLu1XW73bVuXIL/ZIfOO5l/YFkuSudqg8wc=;
        b=driCwD/SQ2AMat8sXeyZQiY8/XnUZNTxH3El1QcR/T3Byeyw8fm76T8XJJLMCaC8nr
         pwMcZ5sQlGcLLXnYnfB/gYed6C2EBjbJswKz4bGqEMzySvXb6vtD5+WaayzUOGPaBdKC
         IABxiDqokG03g2ceCgzm0bGjmDm6+Ci7CPnypArG/fiP9G3dGtAi9btCoGqkRVBeayGw
         vwpuT7MhRSYUVB4s0dsQlCXnsVKrziSyNSS4lI6Jxum7xDEiVE5nn7Z+m8j9D6vc6Owi
         vcSkJy5kyCerwK/PzVXavbouPfbpuM0nPyvnteT9e4MCtakJc/51rsPaHPfPUBk+BwDH
         7Q4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711796; x=1797316596;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bFDXqKKyGLu1XW73bVuXIL/ZIfOO5l/YFkuSudqg8wc=;
        b=BOOFm/m58UnmgOOz8HPwqe/ttD0TQTcbpS5aS6hFsTiqMZIGY9GxeJsID75HQm/Am9
         WoYgDUxHSb6skKKxZ87TFWMfyYB39u7VF8kyNr44Bxu21d1VI9OGqFOnBo/2YtEWM+Nl
         ZFo9buEr6y0F4oNslU2DjCuyZUbKxFvwF8a5hLJkKsiayZVp6b47/54qC8xkxf3i6knJ
         TP8dutFH8Ovn8Clh7NwaolOCtlgvyjvYFIGI6+1kc1QJEFlsOpARBJqVMFPcXvdn6b3k
         DA6jEP4k467LgbiRkGoPmu6GoXLWA4tkGsYsrgEKDYULt5U8LyxvIm/R89LAy2bKjFQM
         qHqg==
X-Gm-Message-State: AB4q+uFR1A8LTIY6A10NM5HPQhmMhiOETwsAsl2/ufiUz0GcV8yEOjL/
	+4UiCU3xGCvG+4bJyQFwl/uZSmKYM89xuUPxXFMxy6Db1GHcZ27v+Vv3
X-Gm-Gg: AZFdTZeM/COKq7pN8OV0rp0Ck7hj/sM+RGJ++XWTRshPrMbHUKoVacDEdVbScZ4eiIM
	88SvEQAFhEd7vrTvtwV7qjTqdB388OXkH8oE8hzifr5YMeup2NXy3f1HUvW1nQXqVZN2L/SCPOT
	AKpf5F43rdJmXYWQ0pII1h8syD1Y6P1WEkM4IxFTOiIbwK5FMNAzvrL9juuJxGgqmq7IPm2gBSG
	xz+RmZ4nrKZELHIizpX8gQngaBBJVEehzL3+MLoK8EUpQK6UHxllEnxTwrcvnqPrkZB5YZTSG7z
	lFD/U1EycBqsjzxI8/6UQFxQ1Q3gHA7hkm0cWZJyBLNu3ws5LBkZ8aLldeNeumCYSYScJOzHZg/
	xWbwFhVJOQH5QUDBDBoIZhWsS+PIME6gqkarEe6UTAav+c2a5zCfoPrJV1H1l9nN6fMFXukI3ks
	8RSoc0njbQY493YD0v/dZlFh/ohENiyal2hu2ntSCJ3WYgdoL+vQfYqsNVGxJOpd1mabfOMzqFi
	rDPCPRJ9l5p4L8zTMx06JLz4I+LbjyzZAwC7ZMel8rvSlUvDyraYdN46UFy2waE8X1Iqm/5HmNC
	Q40IBqzn2GYva25or8jNVkXYzzqc
X-Received: by 2002:a05:7301:fe94:b0:383:600a:4577 with SMTP id 5a478bee46e88-387521129cdmr13094068eec.23.1796711796465;
        Mon, 07 Dec 2026 22:36:36 -0800 (PST)
Received: from gmail.com ([2a03:2880:9ff:6d::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm53395729eec.25.2026.12.07.22.36.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:36:36 -0800 (PST)
Date: Mon, 7 Dec 2026 22:36:33 -0800
From: Narcisa Vasile <narcisav.kernel@gmail.com>
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Mina Almasry <almasrymina@google.com>,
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
Subject: Re: [PATCH net v2 4/8] inet: frag: propagate unreadable flag during
 fragment reassembly
Message-ID: <axelccioIMjifFPI@gmail.com>
References: <cover.1796673102.git.tavip@google.com>
 <fa7f6e2bdd27a01981bcb64eb192c489822e02a5.1796673102.git.tavip@google.com>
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
In-Reply-To: <fa7f6e2bdd27a01981bcb64eb192c489822e02a5.1796673102.git.tavip@google.com>

On Mon, Dec 07, 2026 at 08:08:40PM +0000, Octavian Purdila wrote:
> When IP fragment reassembly combines fragments that land on different RX
> queues (for example a readable first fragment followed by an unreadable
> net_iov fragment from a devmem or io_uring zcrx queue), the reassembled
> head skb keeps head->unreadable clear while chaining the unreadable
> fragment onto head->frag_list. Subsequent callers that check
> skb_frags_readable(head) before pulling or copying data -- notably
> __pskb_pull_tail() -- then hit BUG_ON(skb_copy_bits()) when reaching the
> unreadable frag_list member.
> 
> Similarly, when inet_frag_reasm_prepare() wraps an unreadable first
> fragment that already carries a frag_list into a freshly allocated
> clone skb, clone->unreadable was left clear.
> 
> Propagate fp->unreadable onto head->unreadable in
> inet_frag_reasm_finish() when chaining fp onto head->frag_list (after
> skb_try_coalesce() declines mismatched readability), and copy
> head->unreadable onto the wrapper skb in inet_frag_reasm_prepare().
> Unlike rejecting mixed-readability fragments outright, this preserves
> fragmented datagrams for consumers such as io_uring zcrx that handle
> readable and unreadable fragments individually.
> 
> Because head->unreadable can now be set while head's own frags[0] is a
> readable page (with the unreadable net_iov living in frag_list), update
> validate_xmit_unreadable_skb() to check skb_frag_net_iov() instead of
> unconditionally calling netmem_to_net_iov(), and validate any
> unreadable frag_list members as well.
> 
> This issue was found by code inspection while developing per-socket
> devmem RX and reproduced and verified with the accompanying net_test
> KUnit tests.
> 
> Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
> Signed-off-by: Octavian Purdila <tavip@google.com>
> ---
>  net/core/dev.c           | 39 ++++++++++++++++++++++++++++-----------
>  net/ipv4/inet_fragment.c |  2 ++
>  2 files changed, 30 insertions(+), 11 deletions(-)

Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
