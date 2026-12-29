Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798569489;
	b=QV3Vck+2myGd7ZkhXIxSpuV+cNIW47dzkOF4C2qwA/tSYbx7jr7sDEVVQqk8OR7gT8Ne
	 i9mZ6JKb7g1IG1ImvG02+vk//KXdSJK6zGlVgd9e1tPGzxVYBGiFGBHaGVrsY1PwliOcW
	 wJbXF3gXQUtptG+V0qjb1mL5ByM/eS722DwCOZlKNnI7FIK3yYLcfqG2BNi6XI/yrFilP
	 rnaUe+EqOJMbrNWY/ngVMbdd1D68q+S7LBhx/ykXScUU5OOuZ8D7xj9gcxSLkju1ezjus
	 dttpoEBoCIQLsdMUauHeNKPZ+7XDZKvzIk6oiGtkH2rdhfR9UXRspSefC+sia01t8gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798569489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=LUBTzG4V2kjVpf1/vQV+PMJJ6h2bKKY5d++Tzk/XKAw=;
	b=4t0obt/hwA+foDieQfQjPiWR1Pazzz/3qEcFXh+xmR0o18+S6+JYR4QtMf+Ty3uFAR2L
	 dK6prNj9rGEHYoswmgW9+Q+7Zx62Dsh5loo59BJPHOpu3iB+e8hN7JVAdY2yMC0KdHTsH
	 0iccspCW2gl4t28jlIwroDcZ1g2DJUZ3CouuyHpkZ57E71tvUWp/8z1wKrYnwoPNR7XoE
	 f27fFGv6yG05pG5dZ4NUz9fUGsRZy2GgvDs1yVDZ2BJZH34ZAAecoGIVt4X0x+EDRJ5YU
	 pxDpR5Xlsiz66nRBj1fhdkc3BP9o013sJbjLI7MEbLqFdpAv9azO2Z3GuYQfNwAGsFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i1lFwiyI;
	arc=none smtp.remote-ip=74.125.229.2
Received: from mail-dy2-f2.google.com (mail-dy2-f2.google.com [74.125.229.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 261E4606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 18:38:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 261E4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i1lFwiyI
Received: by mail-dy2-f2.google.com with SMTP id 5a478bee46e88-327b1d5824fso6871919eec.1
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 10:38:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569487; x=1799174287; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LUBTzG4V2kjVpf1/vQV+PMJJ6h2bKKY5d++Tzk/XKAw=;
        b=i1lFwiyI0teEzYx6vIdkJop/TN4res7lhYCFJ9j56AdCBGUz0k7g58Y1bYbDEGPAw4
         gU76fLLLo1M8VKuWNhzV7SqKgu5hdu/Zrr67Bz8jquRib622Tlyb6pUSeZZPHKINXz7Y
         BuohIcWk8QzklXUuaRyhYgWrolkeCFPXblwzCBUJmzScSTrL9OAlRFHxReNOk6AODpKg
         M/kCrRJ39o3if0YPMYzbs/LqhoUK2WSxhcJZ160Cb2NGfIqHA81ZQvCkWIF3Kf3/iQqG
         wYV8K2foWqoMxTmG6VL5wBZqbKG2UhF8QpsGh5UMVmUtclQS4k9S8csYA6Fp59Bts7qn
         YldA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569487; x=1799174287;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LUBTzG4V2kjVpf1/vQV+PMJJ6h2bKKY5d++Tzk/XKAw=;
        b=NFG1IGIVsBeHJpoBKF3wUyWb3nJzEouGKxhhkoUEKXba83uIfWNcR8CeBVCwhINi8n
         KbGldqdT7GUaNp1sQxK4FWZuDdKxrCS1CHX8waBNDTVvPPHP/5kXxQ6B6NN9FvNplFF+
         e02gFF5aK3bLSbUSCmB2YPTGIG0rTyUOPctvW2MRUjLj5lw5OKIeE3CgSOEb8hZ3Rbr5
         2G9ksJf0NDyENz/sT0OltT+65qNm5/gsZVZHsljv/cqhmOGL5nUoJ2/x7DFoTUde3ggB
         OUPcMgeLRrGbAriAuqawPsYrXj5OE4aaUSSzl0QP7BfxvRy35My7WJvFW0hNZ0bW8jfc
         zGtw==
X-Forwarded-Encrypted: i=1; AL+hErFB9Jk+0DejQ1SeFyTA5KOoTNq+s+22UUISiTW+AxvKm3kjrsw4YawOM7a+WJjpEXL6eJGRero=@vger.kernel.org
X-Gm-Message-State: AB4q+uHU4Nr7oHpVHXABvSGRYJVc84L+0+OK28dC/R4J0pv9b9BEWglA
	k6kiZ6UV5tgI4JLn5cAgiYZJiusjaX3qxdWF0hJZfSE93tGkGnUHjdY3
X-Gm-Gg: AZFdTZcEvczxkGVbB0UUfxAfbcZw0nvMjUAnDD2AnIBpfcGCP2NqmvYEdZoXyTwc7vk
	RsNpIBmd2EqV48sbPiv/aTQ59chV02l6mAqNUzh5XaW4qgMVSlu8Hc/tpIwakgr02OZaNd8htuk
	Mmh4LA3OIdUNU6h9mpU4eD/Yh2ovLpD09XvGR8A2gHWskFt6DSRJG5Tr06aN6DH1wuE2KDEFN13
	7qE63Xft68Jx7nslclibSwyaw3DSo1v2j2jkJU3MNocmFq+HCRuMPUznH8AZZuR3CNoYo+AOUQn
	NIGFQB/fl/I6c+P2MdiMbIwHQSwUxnaeTofxAtWEYGh2BKXkISnDJ/7HeW6cFAplhbBqd8Gimhk
	X/7tDmh/lc+i3y2T24tOp4qxsWv3SSVdfuH7kuBR7a7pTlfgD2FfVgz6kx1mhuhleapoqp/qNAp
	N6BWTPtbgqqMz1nhTq7Sfwrl1NGKCEe7Ohg3y0b4BuQPDhlS4FI8nOAMsSrCUXYjd8Mkjp2l9K0
	KlEAOHwN+14oMl8Og87o+Ff0Xz+bV2oUGkH4MBIRKZU9lXCw1C8q5HiAV14pjz7L84xnhQynr/x
	I/hyWC609HB8BmH7HLfH+mvSzr/F6HmuCBxD5KMqssVI
X-Received: by 2002:a05:7300:dc05:b0:38a:37a4:c403 with SMTP id 5a478bee46e88-38b18206227mr35378701eec.8.1798569487141;
        Tue, 29 Dec 2026 10:38:07 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:41::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d372e570esm40792086eec.21.2026.12.29.10.38.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:38:06 -0800 (PST)
Date: Tue, 29 Dec 2026 10:37:59 -0800
From: Stanislav Fomichev <sdf.kernel@gmail.com>
To: Minjun Choi <sbfmt06@gmail.com>
Cc: Magnus Karlsson <magnus.karlsson@intel.com>, 
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	=?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Willem de Bruijn <willemb@google.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, netdev@vger.kernel.org, bpf@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH net v2] xsk: don't expose the TX metadata address as a
 hardware timestamp
Message-ID: <azP9GAn53MBOpQiR@devvm16445.scu0.facebook.com>
References: <20261229140122.707-1-sbfmt06@gmail.com>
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
In-Reply-To: <20261229140122.707-1-sbfmt06@gmail.com>

On 12/29, Minjun Choi wrote:
> xsk_skb_metadata() stores the kernel address of the completion timestamp
> field in skb_shinfo(skb)->xsk_meta, which is in a union with hwtstamps.
> That is fine while the skb belongs to the sender. But a packet sent over a
> virtual device such as veth is received with the same shared info, and
> clones for packet sockets share it as well. A socket with
> SOF_TIMESTAMPING_RAW_HARDWARE then gets the address as the hardware
> timestamp of the packet:
> 
>   hardware timestamp -47801047.176400072 is address 0xff562d33803000c8
> 
> An unprivileged user can do this in a user and network namespace. It tells
> them where the kernel maps the umem, that is memory whose content they
> control.
> 
> The skb destructor already knows the umem address of the packet, and the
> metadata is at a fixed offset in front of it. So don't store the pointer,
> but calculate it in the destructor, and only remember that a timestamp was
> requested. On 64-bit, use a bit of destructor_arg for that, which needs no
> extra memory. The hwtstamps field then stays zero.
> 
> An address that itself has one of the two flag bits set is now stored in
> struct xsk_addrs, like all addresses on 32-bit. Without that, the timestamp
> of a packet at an odd address would be written to the wrong place. It also
> means that the completion ring returns such an address unchanged. So far
> its lowest bit was lost.
> 
> The bug was found, and this fix and changelog were written, with the help
> of an AI assistant (Claude). It was tested in QEMU on x86-64 over veth and
> virtio-net, with single and multi-buffer packets, in aligned and unaligned
> mode, with KASAN and with PREEMPT_RT.
> 
> Fixes: 48eb03dd2630 ("xsk: Add TX timestamp and TX checksum offload support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
> ---
> v2:
>  - Calculate the address in the destructor and only keep one bit, so that no
>    extra memory is needed (Stanislav Fomichev)
>  - Also handle addresses that use the flag bits themselves

This still looks a bit more complex that I had imagined :-[ The parts
in and around xsk_skb_init_misc are ok, the rest I hope can be simpler.
When I was talking about a bit, I meant a bit in shinfo, so you won't have
to have all this xsk_addr stuff. But thinking about it a bit more,
can we have a new destructor co cover that?

xsk_destruct_skb_tx_stamp() {
	xsk_skb_complete_tx_timestamp
	xsk_destruct_skb
}

And then conditionally set it in xsk_skb_init_misc and that's it, no?
