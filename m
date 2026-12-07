Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655455;
	b=fi99x0+Cl/fE87KNte6/k8J1NBz0xJyvA+FfibVh3UytxrgKYmtGBEc+HbfWwXiNN9AS
	 LpJ0ZT1PT1Xyh+ct7BHu49Gjm4RUF7BoYHlIcVS/MiydVN8JcMNO9a5Auk5rudd58laJ/
	 d/ZPieSZvzOUvVUNPtHyrlV4eZJQPjRoYP5RRbebze9Sog8lwwdpUO88IrUq1CU6J0ZNy
	 e6SMMQeiF/KM3DxZSac6EHAN9xRwaHermNihtPm3aCt/TM/tyyC0DDCeSPm33r9/tADm6
	 mpTQKc1izfuO6U8u1E1McCIEnDi/JufJLNnszN+Q/PKO+LMt4EzX+51MWjY0ANU+Sgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=iWTVUz7/DnqEhcnv+WDqVV3yA4ls9g/FwKBUFzyhuJo=;
	b=Gcg/0PAx3BI8XuPKda+wv2LiKSWvfFspMFfUnxlEL4+l+4dpkYGDOShzyZ3dCIX5zr1S
	 zcpaw4d13bry4yhqrnqPAy4Wp82iLH284jyQ7voKamPtJrirWuzVDKb8qMxS4lPjF7x0V
	 EooHeUwT4c4kV54uu/sIBf57S+GmPF+K181Pxm6RrzdRqD7NziO+7h9RMuQPs8nwQ8ygK
	 +8M0NrdRgO4aPRoRz5o6IQdMXVu+QUJR0OYo8/8dm/jt5ZNS66xNTQzpEQqT+mzEIu+Fk
	 yvAthxe7WrCYzzA5SboHhpW3n2BqjKozJezR/5K+NsnJeRr2lJPH9/eaJ1oeounUcZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FoWmZwiY;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A40606A697
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 14:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4A40606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FoWmZwiY
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce138b2a7c7so1059187a12.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 06:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796655452; x=1797260252; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iWTVUz7/DnqEhcnv+WDqVV3yA4ls9g/FwKBUFzyhuJo=;
        b=FoWmZwiYXqvt5JS+Gjyjck90tnctUE3Q6k2Fw0iEmPQ0uV7CLBW5Kqp94LhR3Vpbv8
         htt9tNFZMSZTn4P+vILqF7D7i0DXOESFQ9toPIYGZXyNb5x/fDP/A2UeVDQm3Sp85/Sr
         +aRACz5MlVK9FJos5SLz/MiNs4Pe+7yc6lbAOsCpoA7lhMuHSVXFcG7RnylxkrsuZKTR
         UDrNDtyf89/HLwYEBDAJcBGBAyWhZh6I80bu/5MYhqe9b9Wi/D6pdq7kiUdyItd9QZkt
         dN3kNvLDKlC+d/yJqsZt1XClhT3VWURJLVviH1qxlMXMH0sTW9w4yAe/fSpXwa8Fb1tN
         i6/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796655452; x=1797260252;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iWTVUz7/DnqEhcnv+WDqVV3yA4ls9g/FwKBUFzyhuJo=;
        b=c3j3Jbkc+D3rL4Z5RkapmvHYcpArDO3/z21XF/47mE27gm+6A1AKhyJ4QBVhpyLdjC
         uPrmYJdaxn/VmL6yIQiLSAFGqYS2MPl6nCCsqscaHM9VxHir2R6QyfEKwR6NUAH3fBlP
         VefYwYuy17II8W9v0vDyi/DnMDoT51EKw3qFJOkNvNJaHtA2QJYJ8Ji7tEWwwWMhK03V
         D8m5RZD6Z2mSIUk0Xf/dlQlOdaCPkOA1CS5fQuZXiJLJFps91KacOSf2yAtWo4F/GWHW
         ptA06oTWtAPJNDJepnA7Pz1+YJkLyArNdbiSgUEPsqcT2LqUCflPttnfC4asAxU+6W7O
         BzEw==
X-Gm-Message-State: APuU4Z8BOcCNV56a5/Vwt+Lwebc4fR8I57w82yaQ4/BwGRKLNzV/T/xX
	C8WTteRZR3Lda0lbuDu3fOha1pkMHg9RTF7wAwxZg3DfHlzoUM+skGlgBOr708Mu/0sO/O0Szc6
	ByznVNw==
X-Received: from pgca12-n2.prod.google.com ([2002:a05:6a02:638c:20b0:cca:d82:90fc])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a21:d84:b0:40d:f5c0:8533
 with SMTP id adf61e73a8af0-41562921f42mr11619100637.68.1796655451840; Mon, 07
 Dec 2026 06:57:31 -0800 (PST)
Date: Mon, 7 Dec 2026 23:57:31 +0900
In-Reply-To: <20261204054107.96092-3-tavip@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204054107.96092-1-tavip@google.com> <20261204054107.96092-3-tavip@google.com>
Message-ID: <axbFzq0klamxNIQ3@google.com>
Subject: Re: [PATCH net 2/3] tcp: set exact recv_skip_hint on mid-frag in tcp_zerocopy_receive()
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Neal Cardwell <ncardwell@google.com>, 
	Simon Horman <horms@kernel.org>, Arjun Roy <arjunroy@google.com>, 
	Soheil Hassas Yeganeh <soheil@google.com>, Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Fri, 04 Dec 2026 05:41:06 +0000, Octavian Purdila wrote:
> In tcp_zerocopy_receive(), when copied_seq lands in the middle of a page
> frag (offset_frag != 0), the loop breaks with zc->recv_skip_hint still
> set to skb->len - offset, the entire remaining length of the skb.
> 
> For multi-frag skbs (such as GRO or BIG TCP skbs), this overstates the
> number of unmappable bytes: after skipping only the remainder of the
> current frag (and any subsequent unmappable frags), the remaining full
> page frags in the same skb are mappable. Returning skb->len - offset
> causes callers to read() the whole skb instead of realigning to the next
> mappable frag, and causes tcp_zc_handle_leftover() to over-copy past the
> frag boundary when copybuf_len exceeds the remaining bytes of the frag.
> 
> Call tcp_zerocopy_set_hint_for_skb() before breaking when offset_frag is
> non-zero so zc->recv_skip_hint covers only the bytes up to the next
> mappable frag.
> 
> Discovered by code inspection while investigating low TCP receive
> zerocopy rates with BIG TCP and copybuf enabled. Reproduced on an
> unmodified kernel with the new tcp_zerocopy_receive selftest added in
> this series, and tested against it and tcp_mmap.
> 
> Fixes: 0c3936d32f75 ("net-zerocopy: Set zerocopy hint when data is copied")
> Assisted-by: LLM
> Signed-off-by: Octavian Purdila <tavip@google.com>
> ---
>  net/ipv4/tcp.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
> 
> diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
> index b94d5b2d77daf..bc9548c4212b7 100644
> --- a/net/ipv4/tcp.c
> +++ b/net/ipv4/tcp.c
> @@ -2291,8 +2291,13 @@ static int tcp_zerocopy_receive(struct sock *sk,
>  			}
>  			zc->recv_skip_hint = skb->len - offset;
>  			frags = skb_advance_to_frag(skb, offset, &offset_frag);
> -			if (!frags || offset_frag)
> +			if (!frags)
>  				break;
> +			if (offset_frag) {
> +				tcp_zerocopy_set_hint_for_skb(sk, zc, skb,
> +							      offset);

here we know frags && offset_frag, we can skip skb_advance_to_frag()
like this

if (offset_frag) {
	u32 remaindar = skb_frag_size(frags) - offset_frag;

	if (zc->recv_skip_hint > remaindar) {
		zc->recv_skip_hint =
			find_next_mappable_frag(frags + 1,
						zc->recv_skip_hint - remaindar)
			+ remaindar;
	}
	break;
}



> +				break;
> +			}
>  		}
>  
>  		mappable_offset = find_next_mappable_frag(frags,
> -- 
> 2.56.1.915.g69d5ec7298-goog
> 
