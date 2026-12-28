Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798446661;
	b=z/9OKv4Dfd0yg3xGuv8GaQXpMqUhsRtoES6duG8bttPGXtBg4JWszCeJOhPy25xA5M6+
	 qVQxRhww4kWH8oqcWOUotmgL4xVRgNoQ4iRbC4N1CGE2y10MrgKCp0ug3ikg94AlFYFYF
	 +F2l1btyHiz384Wx8HIj5WQyi4H3IoxRdY1dbuGJf8ouY3lMNWOkd0boQR3MOnnxrSZSp
	 ZBpc28cjTkpMCb+UoRI+drPDJ4o54hA83SGvC9L6ydtvsRjt+8y3HpUzKapFtpZC9Ison
	 WeEvtnjRRsBX+wjok1IDxkuyWiiNS/bY7wSQzkTh7QD1PSQiyWgAPTu79UBQ9qiCXQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798446661;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+6HWOGvvRPsNnR17E9CK4qJRwRvbT/nZPbHRZhPchSg=;
	b=gzt/ffKhB0RUKyrepOklwmbPoSWahcqGJ3Xf7/YgV6Go2K9mKUXh5cRoiRfNYl4yfXgE
	 SIjhaSweVD8AMpSjSkLFCyJLPjVc4uKKFfLFScjw8k+JM47bfVgBbC5lx1xdrF7pgkp3V
	 hlX0ZcpQOvf7D/4gP31yZ1WQXnVN/pokTDobulg1E3yoZfmSZk9nlsGpygAFKZ1BKPO9n
	 Ls0xJkcDG9oE7RtvfhF18CBRWhJ+hqHE0AccGi4HISwGrkWN0uIjpJCIxfGAnpPkTYjcR
	 AcyDX2MXWBoPEULtvHjUEuwfMcZx7sw4NRwNbgWerSVJkhbrINz19KzrGNNTJrT6srQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wecrkx9D;
	arc=none smtp.remote-ip=91.218.175.69
Received: from out-69.mta0.migadu.com (out-69.mta0.migadu.com [91.218.175.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F14606A683
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 08:31:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00F14606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wecrkx9D
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=6r2H8gwWETYRB8YCOAYN4/71MSsnpN8FKj3r9IVzltM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798446659; v=1; x=1799051459;
 b=wecrkx9DCwaizAcUWf4szw6UPm2UUFYOYax8Iaj4Gr2pMSoVtLZeWggYM5t+G2qNMo7057oP
 mbPvdomKdtJxfkGuMFMwI6poyrmPxkudDs2sLfYIVTIJNT0loXmVO9G0O6VoMX+LKSXBU2IxMKO
 b39ZAaPQr4CiK+WqRmbsL+6w=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id a36af9e456d29fc1;
	Mon, 28 Dec 2026 08:30:58 +0000
X-Mizu-Trace-ID: a36af9e456d29fc1
X-Migadu-Flow: FLOW_OUT
Date: Mon, 28 Dec 2026 16:30:39 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Lee Keon-Hyeong <leegun25@proton.me>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org,
	Andrea Mayer <andrea.mayer@uniroma2.it>,
	"David S.Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Stefano Salsano <stefano.salsano@uniroma2.it>
Subject: Re: [PATCH net v3 2/3] seg6: fix transport header after End.BPF
 decapsulation
Message-ID: <azIeL5JlHHRAHGet@fedora>
References: <20261228163024.2263747-0-leegun25@proton.me>
 <20261228163024.2263747-2-leegun25@proton.me>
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
In-Reply-To: <20261228163024.2263747-2-leegun25@proton.me>

Hi Lee,
On Mon, Dec 28, 2026 at 07:31:04AM +0000, Lee Keon-Hyeong wrote:
> The End.DT6 action in bpf_lwt_seg6_action() resets the transport
> header to the start of the inner IPv6 header. On local delivery,
> the UDP receive path can then interpret the IPv6 header as a UDP
> header and drop the packet.
> 
> Forwarded TCP GSO packets can also be dropped with SKB_BAD_GSO,
> as noted by Andrea Mayer.
> 
> Set the transport header immediately after the inner IPv6 base
> header, as in the native End.DT6 path.
> 
> Found by Sashiko during review of the IP6CB reset.
> 
> On net/main (38541e187605), the end_dt6_local subtest fails without
> this fix, even with the IP6CB reset applied, and passes with it.
> No kernel modifications or fault injection were needed to
> reproduce the UDP delivery failure.
> 
> Fixes: 486cdf21583e ("bpf: add End.DT6 action to bpf_lwt_seg6_action helper")
> Link: https://lore.kernel.org/r/179789762672.3133.8399021972368326013@kernel.org

Please use the `Closes` tag for the report link. The `Link` tag is added
by the bot for your patch link.

Thanks
Hangbin
> Signed-off-by: Lee Keon-Hyeong <leegun25@proton.me>
> ---
> Changes in v3:
> - Split from the IP6CB fix.
> - Describe the UDP and TCP GSO packet drops.
> 
>  net/core/filter.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/net/core/filter.c b/net/core/filter.c
> index 77019262a21..d226b753a92 100644
> --- a/net/core/filter.c
> +++ b/net/core/filter.c
> @@ -7131,7 +7131,7 @@ BPF_CALL_4(bpf_lwt_seg6_action, struct sk_buff *, skb,
>  		__skb_pull(skb, hdroff);
>  		skb_postpull_rcsum(skb, skb_network_header(skb), hdroff);
>  		skb_reset_network_header(skb);
> -		skb_reset_transport_header(skb);
> +		skb_set_transport_header(skb, sizeof(struct ipv6hdr));
>  		skb->encapsulation = 0;
>  		srh_state->reset_ip6cb = true;
>  
> -- 
> 2.56.1
> 
> 
