Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171774;
	b=sXKKDWG95Kd019IazlRi+trjlSuvWqy8FnbJCcULTQqUcMv5TbeKvwEbZ1X66xHgEJBZ
	 l4DWd5wN6E3oP8RM3KqP4OeElCqS4Er7oOyYkKIzP7FljanKHTDRCgCkOGQoNQ6tnXEqx
	 srkwW/Zn1VlA4rIvf97n0x5u8lzdQoJmaleZXekRZem/oj6UPG+gSr9SFd5MfhvM8Zo5r
	 EYAfXTzi4D4EPOeiXk4n+E39tJfGvfx4A054Zt+qp4sfp261SnWdGCqFeoLtyEf8jF4JW
	 vpXXNmVHJQb1oXhaU/dwwOzQ2zXQ1qChlgINF22geDNqZvDyK92LrIwiZ1Y3WehD/Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171774;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ZX7wXVrpRJgmplTJVRfEYx7w1WBygXPPFu5VW8wG00o=;
	b=Me4p8S/0i7/ZUYTgZP/5jLWBIaJvBgGOGB2uhXs66djGrLO8fTOtju9y+fCvcdZ+Horf
	 WduWii4JFYMSAgock6GpxdPX7wtKDeE8gXptgG4EK/fXr/b/GgiG9bffRezzee0cIW0Tz
	 MXJTzQRTuMj0e4TCZb77f4b/yVzCAoETSs3y+i3DKCN0jkD1qB1e4ax5hXP4bFBDswquw
	 MOXh0F1qInh1jfLZHqQru3l1mNyF+uOV8NfLtlmp4xt3ZdsfHgZKNQvQ+q8TRZidyeJBh
	 VbhfdXXMIrPttfi4rpo8rCnLYv+D1fhSFI/9sCHO49bTKokcNYvXiQgYEsMuUvgX4YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WHWDBX4L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89DA6606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 14:22:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WHWDBX4L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4E7B1F01565;
	Sun, 13 Dec 2026 14:22:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797171774;
	bh=ZX7wXVrpRJgmplTJVRfEYx7w1WBygXPPFu5VW8wG00o=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WHWDBX4LRcCEwiW88G5mh0PLo581w5RinLHUra6NQnzfuWxYu01X+7wUBea8CMz3E
	 tLVgzlkKeZNN6GuNp0/AOlf35rQ44NKxRAok+yS+eYo9AUNCh3IjW2BlhwAcPRDiIS
	 xCx6Ap/F2u5cmrB7sr6WjL096v4eS/aJJNRlbDXQHjOOVmlODPTYqQ3VYqINwRWcZK
	 szrM6nmXiS2pjxNZkpAr3ETSOSLW2UE94lQXr9cbOy0U8oieXBKrPxadIW7jpWsiQa
	 vD7S7uJnWDXQrrZulfS+mpm8npoknPGfe4pzTvj3mvco6WZJI6Y4V0Y2CDHolctOD0
	 EqNI2hGi/kfdg==
Subject: Re: [PATCH net v2 2/2] seg6: drop the packet if no outer source
 address is available
From: netdev-bot+sashiko@kernel.org
To: justin.iurman@gmail.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 andrea.mayer@uniroma2.it, liuhangbin@kylinos.cn
Date: Sun, 13 Dec 2026 14:22:53 +0000
Message-ID: <179717177325.3136.6790234612919361182@kernel.org>
In-Reply-To: <20261212135354.6310-3-justin.iurman@gmail.com>
References: <20261212135354.6310-3-justin.iurman@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message says the BPF callers get the error back
  without the packet being dropped, "which is why the skb must be left…

--

seg6: drop the packet if no outer source address is available

With this change, set_tun_src() returns the error from ipv6_dev_get_saddr()
instead of ignoring it. Source address selection in __seg6_do_srh_encap()
and seg6_do_srh_encap_red() now happens before skb_cow_head() and
skb_push(). On failure the packet is dropped, or the error goes back to
the BPF caller, so it is no longer sent with stale saddr bytes.

>     Select the source address before skb_cow_head() and skb_push(), and
>     return the error before touching the skb. The lwtunnel and seg6local
>     callers then drop the packet. The BPF callers (bpf_lwt_push_encap() with
>     BPF_LWT_ENCAP_SEG6, and bpf_lwt_seg6_action() with End.B6.Encaps) do
>     not drop it but return the error to the program, which is why the skb
>     must be left untouched on failure.

> diff --git a/net/ipv6/seg6_iptunnel.c b/net/ipv6/seg6_iptunnel.c
> index 3bc47c5614ff4..b00e99c8457ac 100644
> --- a/net/ipv6/seg6_iptunnel.c
> +++ b/net/ipv6/seg6_iptunnel.c

[ ... ]

> @@ -164,8 +167,14 @@ static int __seg6_do_srh_encap(struct sk_buff *skb, struct ipv6_sr_hdr *osrh,
>  	struct ipv6hdr *hdr, *inner_hdr;
>  	struct ipv6_sr_hdr *isrh;
>  	int hdrlen, tot_len, err;
> +	struct in6_addr saddr;
>  	__be32 flowlabel;
>  
> +	err = set_tun_src(net, dev, &osrh->segments[osrh->first_segment],
> +			  &saddr, route_tunsrc);
> +	if (unlikely(err))
> +		return err;
> +

[Severity: Medium]
Is the skb really untouched for the BPF callers when this returns? In
bpf_push_seg6_encap() in net/core/filter.c, the BPF_LWT_ENCAP_SEG6 case
has already changed the skb before it calls seg6_do_srh_encap():

net/core/filter.c:bpf_push_seg6_encap() {
    ...
	case BPF_LWT_ENCAP_SEG6:
		skb_reset_inner_headers(skb);
		skb->encapsulation = 1;
		err = seg6_do_srh_encap(skb, srh, IPPROTO_IPV6);
		break;
    ...
	bpf_compute_data_pointers(skb);
	if (err)
		return err;
    ...
}

Neither change is undone on the new -EADDRNOTAVAIL path. The error then
goes back to the program through bpf_lwt_push_encap() and through
bpf_lwt_seg6_action() with End.B6.Encaps.

If the program ignores the error and returns BPF_OK, run_lwt_bpf() in
net/core/lwt_bpf.c just breaks out and forwarding continues. The packet
is a plain IPv6 packet, but it carries skb->encapsulation = 1 and inner
header offsets reset to the outer ones.

Before this patch, that configuration (no route tunsrc, no netns tunsrc,
no usable source address) produced a fully encapsulated packet with a
bad saddr. Now every packet in that configuration ends up in this
half-modified state. Before, only the rare skb_cow_head() failure did.

Should bpf_push_seg6_encap() restore these fields on error? Or should the
commit message describe the guarantee more narrowly?

There is also an older gap that weakens the same rationale. In both
__seg6_do_srh_encap() and seg6_do_srh_encap_red(), a seg6_push_hmac()
failure still returns after skb_push(), with the outer IPv6 header and
SRH already written:

#ifdef CONFIG_IPV6_SEG6_HMAC
	if (sr_has_hmac(isrh)) {
		err = seg6_push_hmac(net, &hdr->saddr, isrh);
		if (unlikely(err))
			return err;
	}
#endif

One example is a BPF-supplied SRH with the HMAC flag set and an unknown
key id.

>  	hdrlen = (osrh->hdrlen + 1) << 3;
>  	tot_len = hdrlen + sizeof(*hdr);
>  

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212135354.6310-1-justin.iurman%40gmail.com
