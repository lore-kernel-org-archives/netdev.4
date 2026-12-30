Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798667324;
	b=RkJ8U7n7blBKoEP+Q9T7n43Smkns5Jlf0cguVFxOp+pIHcuOe00LCViF8lhK9iOiTieg
	 ICCQly9BohZA9lkYm4I6x5e+sRpK8LRsW0xGEN3ZidhTUPwDALG7wRUhfV8+XWBq8BHop
	 FLD9eT6LdLnY+tKw61AuZuLozkRliAX9HSmRYwaxN4v7vQWFzkogVPcDjSA27g/UWE9nM
	 GyQLDl/cPJK4Px24Qtg+z4XMjVUh0mBZ9HICLmXm+oTreCtZ28xGKNM0S3VcDG+wJukPG
	 4QFeL+YOMQLvQNC/Vj/BZQMIjlNy+XgnA40N3e4tvLOMCUFLdCTMNThGhR0ZOlmR5sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798667324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mMPNKLr/ckOw4Cll6pOT+UR3WHlLICZoRDo+osf2iTI=;
	b=EhiD4eG/44r/dKFl+TpIePwabgmZEZ8ldv2278eBe9u5tIqMr7AXbxR2eIb+8zpfIxCr
	 GsIBoOGOFMVsgfjnoX3iJJjWQ6vF8DqgUV5OkIh3ytUdrnw6/Y0XZd6zxfqihEt8gw5kj
	 3xaI+xpZCcvnV+An8hGnoL3WC/MFXNjH8fN9hSCdf3i7mLC0A1tRSnAarHQy5MrAtyh00
	 SeUPukgqMk843/XHHj9Xg4tijAXuj2N9n7AJ9sSPb9goEyQF9995UXPlI67fwr7+A365q
	 /IbEiN/4ecLnWfpaWW1cD8+BvTVW29qKmOgQ5bSzjmsjqjj57x4QCa5JLMTrBoT19LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nASG3oXm;
	arc=none smtp.remote-ip=74.125.229.133
Received: from mail-dl2-f5.google.com (mail-dl2-f5.google.com [74.125.229.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 510AA606A688
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 21:48:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 510AA606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nASG3oXm
Received: by mail-dl2-f5.google.com with SMTP id a92af1059eb24-1bd2ee5d04eso826606c88.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 13:48:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798667323; x=1799272123; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mMPNKLr/ckOw4Cll6pOT+UR3WHlLICZoRDo+osf2iTI=;
        b=nASG3oXmLdx49Pj59NgEVCZMrE2nT4sa8YnKyg/rGG9Bf19g+TJ3Z7NSgrhNYkoLKT
         FS221vzbuY6rxX9hNDDXtvktN0JYTr8UkN+Zl0tPAXaD6OujYiPz9ZRztl0T6yqLtBBY
         kZQKjp2d+xE7NJY2L05r4kcLm7lJGNaillWjGKQ36BCL58ag9IBxzuI4QxZMRwrWZ5/i
         sYolPE8jlyY7vp/zm2PQh1hNJkMi/8gvKEyTZ2uD2Eqky7uyh+eUFxNt59i0gf7EQrlo
         FkmscvtGglhDH2kAg0DtUYStNLlursWRakqpVKq4wVQPrVKlGKTO/H/gykwfYI2J662v
         rvAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798667323; x=1799272123;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mMPNKLr/ckOw4Cll6pOT+UR3WHlLICZoRDo+osf2iTI=;
        b=uTGZ1IqHTKOm/TDJ8NRiHdMGkWwPYnPquRCGGXPuEeY+Qx1Ro5JPJ+cGdN+ATUX+s1
         fywuTQWDmJWiSLzxdytZOLizR5pOWk0BnjVQ1J0iQ0BOfWpurfoC9G4UlTsBCkFaaebb
         spGcWW43W0n4AAwi0hpZBOEcMpdMHSk0f5FXAIPlV97uz6EtScVRXdtAH93gPzP7j1FK
         me+32FutvUARX5/ZU5iKNkO6JsA+Iwe0xHDauVEdI+zobCGQJG765xo85aTg3HpD488h
         dB6U62qad63bkWYgbGcCC3MEbVcz/OJSjlJdgFERjCeg3z7lexQ+9rgQCuXwWRT1Mcc7
         gMRA==
X-Forwarded-Encrypted: i=1; AL+hErGwHjrSPtwYd7mrBtNuXQSuKbA1rPcf41WIPTZaoq/4kt9GgwtO73ADsj1rmnszSSti+Veezqs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPBH7Aiwq+DxzVFA1fLaAMVBzqCUSnfbrkcyQFucqwnU9t9aHX
	VuU3vchOzdqUiCKoYUSM5TE9GxQ+caxsook36bpHK99cOTEURepHqBWm
X-Gm-Gg: AZFdTZfrWvsd0vOhI7wYHEcS9E2yKSiGcsnlfv8vvecthEVbMu+P4xnh9/IDgw8Hiat
	KkrnfzIiRFTOW4ynFsDadrGUt5E9Tm0TuaMndvWF9cV8VPGBNfxiaKb7GstapTVgpnDyReM3w4l
	MNJXPtFC7jmgevvjb8Evb8FQY4MTCQjWhx2OXjqMfHlfjO9Y5SLWG6QDkQOPD3yg9iygJ+C2b81
	Kc+uaQnwbeWxiIhKLZzClgixoDEpUlcwAhPkGqYIUpDVRTCi/NFRVsa0v+2nGoUsV4QqUU93OQO
	VGnKB+XEWELPS6uCuiQeJQ5fA/S9HtJvVFGxeaioyeSmFxZYyA/z4jkx5QOi6f6zc9mJtWGdXVP
	rNM7nNZc3p0i6xXsUFaYRh1pQwsnHER2OKacUI2DbEMKIYbkEXyl/WW/+fzn+RVZwiHOONhAe+x
	xzxViR9hUKTwB5iuIj0/i64O6qoHvE2hIYjCvS9gaPqgm+xpkTcqa65U1VkQ9CoxzQNg+UOGyGM
	IGy98mm6CFbbPZYL5veOF5a39/qXkc0SlzD3/OxKuCwAAeBMiybT6co78eu/UEBxCTj3m1tPhbQ
	2wEpaScZ8UgLb2sRsaHrGNaBaP/dsGDcL1Bo/T8Aka/WCMHBjoeLvcXY0umMt5qIdg==
X-Received: by 2002:a05:7300:1345:b0:38a:c470:1ed7 with SMTP id 5a478bee46e88-38d7240d5e3mr7874958eec.1.1798667323239;
        Wed, 30 Dec 2026 13:48:43 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:72::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d372e570esm51226184eec.21.2026.12.30.13.48.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 13:48:42 -0800 (PST)
Date: Wed, 30 Dec 2026 13:48:37 -0800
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
Subject: Re: [PATCH net v3] xsk: don't expose the TX metadata address as a
 hardware timestamp
Message-ID: <azV7vTmDDvHDJnBj@devvm16445.scu0.facebook.com>
References: <20261230183650.896-1-sbfmt06@gmail.com>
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
In-Reply-To: <20261230183650.896-1-sbfmt06@gmail.com>

On 12/31, Minjun Choi wrote:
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
> but calculate it in the destructor. Packets with a requested timestamp get
> their own destructor for that, so nothing else has to be stored. The
> hwtstamps field then stays zero.
> 
> On 64-bit, destructor_arg holds the address itself, and its lowest bit is
> a flag. An odd address loses that bit, and its timestamp would be written
> one byte too low. So store such an address in struct xsk_addrs, like all
> addresses on 32-bit. The completion ring then also returns it unchanged.
> 
> The bug was found, and this fix and changelog were written, with the help
> of an AI assistant (Claude). It was tested in QEMU, on x86-64 over veth and
> virtio-net with KASAN and with PREEMPT_RT, and on 32-bit x86 over
> virtio-net and e1000, with single and multi-buffer packets, in aligned and
> unaligned mode.
> 
> Fixes: 48eb03dd2630 ("xsk: Add TX timestamp and TX checksum offload support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
> ---
> v3:
>  - Use a separate destructor for packets with a timestamp, so no bit is
>    needed (Stanislav Fomichev)
>  - Keep only the check for odd addresses from v2
> v2: https://lore.kernel.org/netdev/20261229140122.707-1-sbfmt06@gmail.com/
> v1: https://lore.kernel.org/netdev/20261228121924.1200-1-sbfmt06@gmail.com/
> 
> 6.18.y has the same bug, but the code around it differs, so this patch will
> need a backport there.
> 
>  include/linux/skbuff.h |  5 +---
>  net/xdp/xsk.c          | 57 +++++++++++++++++++++++++++++-------------
>  2 files changed, 40 insertions(+), 22 deletions(-)
> 
> diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
> index c609cafc7a1..2f1338ec2bb 100644
> --- a/include/linux/skbuff.h
> +++ b/include/linux/skbuff.h
> @@ -613,10 +613,7 @@ struct skb_shared_info {
>  	/* Warning: this field is not always filled in (UFO)! */
>  	unsigned short	gso_segs;
>  	struct sk_buff	*frag_list;
> -	union {
> -		struct skb_shared_hwtstamps hwtstamps;
> -		struct xsk_tx_metadata_compl xsk_meta;
> -	};
> +	struct skb_shared_hwtstamps hwtstamps;
>  	unsigned int	gso_type;
>  	u32		tskey;
>  
> diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
> index 1e9f243de05..28584aa7a1c 100644
> --- a/net/xdp/xsk.c
> +++ b/net/xdp/xsk.c
> @@ -836,7 +836,7 @@ static struct xsk_addrs *xsk_addrs_alloc(struct sk_buff *skb)
>  
>  static int xsk_skb_destructor_set_addr(struct sk_buff *skb, u64 addr)
>  {
> -	if (IS_ENABLED(CONFIG_64BIT)) {
> +	if (IS_ENABLED(CONFIG_64BIT) && likely(!(addr & 0x1UL))) {

nit: this feels like it deserves a comment.. something along the lines
of "can't use the bit trick when the user address is odd, see
xsk_skb_complete_tx_timestamp" or something similar. Fine to go as is,
but if noone pulls within 24h, maybe repost a v4 with a comment
(and carry the acked-by ofc). Thanks!

Acked-by: Stanislav Fomichev <sdf@fomichev.me>
