Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798186831;
	b=egZtlC2fgwGr7xxeC3adBojgG9f039JMMwaj5Y3zisoOaGKo5uwKI/DPEmrQHSsbP9Vg
	 lhKsoN/IiFKEVnigZ56xukG1GTxh1eAxlYA6lLegOzQJ+ePsca0F973IqeF//bvyR72GL
	 0nJCOktQz8ITLJsoGBogxxEBRyS0l8EHLPggupR+9pLHBTlpexmXzXi4pf/6B5QE3Gacr
	 peSYQTz9h/rIzaoZL/54jXkR/jdcpOtuo3w6kE9rKlZ2LSGHZFVKreZWTW0SMsQuN67cu
	 kdHonS+d0Ty/nX46l2WgaAXh6rVI3DA+2Ft9Cvo8mhH/mtpyTClx4/1eA76vgg9s/Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186831;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9s7fEwkFpMaZbPBQd0FVzMkLz3pgswMH2ia7w15peRI=;
	b=2zBsLPT3oJEZOsZswNLpadfrNmjNyIx5wKVm7zJppO86rDLzqe2YCI3RObP3dQdsXMLG
	 42O+2bHuzx6ZuB+MjkNjMLKfJSahcMUPct2lDhnENZXbReOfUFR3ccK8LYHo+tW6AmNu9
	 IeW6NBr3ckbi5in3gVh1rSfzoKj0n3H2VV9X6dWMxuAnmUuy/d6MOI+Uao25xoz1NG2CD
	 SB2IzhoJZXWhND/PjpFUcctjRm3AE7zTcauLeaYmHWrKvShCBlbYKnD6ELqZ19hYT2c2j
	 TFER3rY8Sakom2W+7N6XvGQiS0XMRSp6R6rBwRYQmJl/kutGC4dzRHjF7F0d89KaFQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dNNLG2Il;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3AC4606A32A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 08:20:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dNNLG2Il
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3020C1F000D9;
	Fri, 25 Dec 2026 08:20:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798186830;
	bh=9s7fEwkFpMaZbPBQd0FVzMkLz3pgswMH2ia7w15peRI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dNNLG2IlMassSYxTCTNFWJZVQkITawJkMrW9/+sH8NpmzLUe14xzfpXOgxAgECs5q
	 wEy6MGH2Ww8df3KfZ5VtycDOhdDZx4tyb8/V81vCFpQfjaCJY7pUnM+0STky3FWGWR
	 OvAaUo7cOIUWqhL05rv3EIbM4KDhYuVnPxXgamRnexOcZNzweC8IspGRXaNRll2ge5
	 cix+7FAZK/UtsNkbNSDbSZSNcTgyjrUKYG7yOmnUKF0SBABj7QGfD1Zw94nbdco6c7
	 3prwHULWxqFlPGGlGuz1HSmsm1s7BQ1a5ta1dDZugF12XlE7q005RhcysrJfYYsCDy
	 6iJTsvJyvo5Dg==
Subject: Re: [PATCH net v4 2/2] seg6: drop the packet if no outer source
 address is available
From: netdev-bot+sashiko@kernel.org
To: justin.iurman@gmail.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 andrea.mayer@uniroma2.it, liuhangbin@kylinos.cn
Date: Fri, 25 Dec 2026 08:20:29 +0000
Message-ID: <179818682973.179043.2846730260349864339@kernel.org>
In-Reply-To: <20261223171930.7695-3-justin.iurman@gmail.com>
References: <20261223171930.7695-3-justin.iurman@gmail.com>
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

Critical: 0 · High: 0 (1) · Medium: 1 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] When source address selection fails, bpf_push_seg6_encap() in
  net/core/filter.c returns the error to the BPF program but leaves the…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the patch adds
  another instance of it.
- [Medium] This problem wasn't introduced by this patch, but the HMAC
  failure path in __seg6_do_srh_encap() (net/ipv6/seg6_iptunnel.c) still…

--

seg6: drop the packet if no outer source address is available

This commit makes set_tun_src() return the error from ipv6_dev_get_saddr()
and selects the outer source address before skb_cow_head() and skb_push().
When no source address is available, the lwtunnel and seg6local callers now
drop the packet, and the BPF callers return the error to the program.

> diff --git a/net/ipv6/seg6_iptunnel.c b/net/ipv6/seg6_iptunnel.c
> index 76a0d8515d7be..f5002a26495fc 100644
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

[Severity: High]
This is a pre-existing issue, but the patch adds another instance of it. Can
osrh change between validation and this read when the SRH comes from a BPF
program?

bpf_push_seg6_encap() in net/core/filter.c validates the SRH in place and
passes the same pointer on, without a private copy:

	if (!seg6_validate_srh(srh, len, false))
		return -EINVAL;
	...
		err = seg6_do_srh_encap(skb, srh, IPPROTO_IPV6);

The verifier accepts a map value pointer for this argument, so another CPU
or user space can modify the SRH after the check:

CPU1
bpf_push_seg6_encap()
  seg6_validate_srh()         <- hdrlen and first_segment are valid

CPU2
array_map_update_elem()       <- or a write through an mmap of the map
  raises hdrlen or first_segment

CPU1
  seg6_do_srh_encap()
    __seg6_do_srh_encap()     <- reads both fields again

The older part of this is in __seg6_do_srh_encap():

	hdrlen = (osrh->hdrlen + 1) << 3;
	...
	memcpy(isrh, osrh, hdrlen);

If hdrlen was raised after validation, can this memcpy() read up to 2048
bytes from a buffer that may be only 24 bytes long, and place adjacent
kernel memory in the outgoing packet?

The new part is the osrh->first_segment read in the hunk above. If it was
raised to 255, the daddr passed to ipv6_dev_get_saddr() is 4088 bytes past
the start of the SRH, and it is dereferenced when no tunnel source is
configured. Before the patch, this address came from the copy in the skb.

The outer source address can now also be selected for a different SID than
the one later written to hdr->daddr.

Would copying the SRH to private memory before validating it in
bpf_push_seg6_encap() close both windows?

> +	if (unlikely(err))
> +		return err;

[Severity: Medium]
Does this early return leave the skb marked as encapsulated for the BPF
callers, even though no outer header was pushed?

bpf_push_seg6_encap() in net/core/filter.c updates the skb before the call
that can now fail here:

	case BPF_LWT_ENCAP_SEG6:
		skb_reset_inner_headers(skb);
		skb->encapsulation = 1;
		err = seg6_do_srh_encap(skb, srh, IPPROTO_IPV6);
		break;
	...
	bpf_compute_data_pointers(skb);
	if (err)
		return err;

Neither change is undone on error. With no seg6 tunnel source configured in
the netns and no usable source address, both of these now return
-EADDRNOTAVAIL with skb->encapsulation still set:

  bpf_lwt_push_encap() with BPF_LWT_ENCAP_SEG6
  bpf_lwt_seg6_action() with End.B6.Encaps

A failing skb_cow_head() could already have this effect, but source address
selection is a persistent, configuration-driven trigger. Previously that
case returned success with an outer header in place, so the flag matched
the packet.

If the program treats the error as non-fatal and returns BPF_OK, the plain
packet continues through bpf_input() or input_action_end_bpf() with the
stale flag, and __netif_skb_features() then applies the tunnel offload
features:

	if (skb->encapsulation)
		features &= dev->hw_enc_features;

As one example, ice_tx_csum() in the ice driver takes its encapsulation
branch, finds TCP as the outer protocol, and ends up here:

		default:
			goto checksum_sw_fb;
	...
checksum_sw_fb:
	if (first->tx_flags & ICE_TX_FLAGS_TSO)
		return -1;

Would a forwarded TCP/IPv6 GSO packet be dropped in this state?

bpf_lwt_push_ip_encap() sets the inner headers and skb->encapsulation only
after skb_cow_head() has succeeded. Could bpf_push_seg6_encap() do something
similar, or restore the state when the encapsulation fails without pushing?

> +
>  	hdrlen = (osrh->hdrlen + 1) << 3;
>  	tot_len = hdrlen + sizeof(*hdr);
>  
> @@ -213,7 +222,7 @@ static int __seg6_do_srh_encap(struct sk_buff *skb, struct ipv6_sr_hdr *osrh,
>  	isrh->nexthdr = proto;
>  
>  	hdr->daddr = isrh->segments[isrh->first_segment];
> -	set_tun_src(net, dev, &hdr->daddr, &hdr->saddr, route_tunsrc);
> +	hdr->saddr = saddr;
>  
>  #ifdef CONFIG_IPV6_SEG6_HMAC
>  	if (sr_has_hmac(isrh)) {

[Severity: Medium]
This isn't a bug introduced by this patch, but can the HMAC failure path in
__seg6_do_srh_encap() still leave a partly built outer header on the skb?

The error return comes after skb_push(), and skips both the payload_len
write and the checksum update:

		err = seg6_push_hmac(net, &hdr->saddr, isrh);
		if (unlikely(err))
			return err;
	}
#endif

	hdr->payload_len = htons(skb->len - sizeof(struct ipv6hdr));

	skb_postpush_rcsum(skb, hdr, tot_len);

seg6_push_hmac() returns -ENOENT when the SRH has the HMAC flag set but its
key ID is not configured, and -EINVAL when the HMAC TLV is missing or
malformed.

bpf_push_seg6_encap() then returns the error to the BPF program without
removing the pushed header. If the program ignores the error and returns
BPF_OK, can the packet go out with two stale headroom bytes in the outer
payload_len field?

seg6_do_srh_encap_red() has the same early return, but only the lwtunnel
paths reach it, and they drop the skb on error.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223171930.7695-1-justin.iurman%40gmail.com
