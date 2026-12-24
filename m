Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107929;
	b=mwU3CO2Je5xJ9i2sWbTjBGx50FZ/OJi6kLXJ2NVPBYr4wGq1twdMyfI24LpKPdu5yalL
	 77DjHBGDmwRVzixY32uI9SMpwCikImAccYhRnbXiAVpWYTOydPSUKv3yMvg/7qV0w3KQC
	 SvbtGqhEPFCvWFY+TngePVq48v/deanYLkheEe+lp4JmZfKM5GAJTu2LGyMwwF6k8VC2k
	 ZLA5NwAcLIorxwewQrShCOArzL2bUUJWB6UIAK1ckfZ0SkrEBRrKK1qCApxEv1BHQnpbr
	 IUwSM9LHc4VM7rWMSr+l9YxdGL9T48clUiiAsrRJptFT1wc20sqFQKU0U/HeJHEa0TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107929;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Hiv1uN0dL/x3SqpvUAgGTeEIgoOn1qkI87yp6X8DEg8=;
	b=RN6MHxRZ0bPQTR5aG9Fn1Feh8LkgovPAnMyv75zYlfTy4YfjiWSvgIUQNJGq+S+4MN0V
	 emvtXbqVyMFrUdg/y80PzJu6PLtLfmam74YA7/dtkd4u222fzair4/ty9sTdFrlFTU/WD
	 iONCH1+KeLjs8Hl3lf5EA2w0oMlLGpHDs4c7kHJdDjq9AVy6HSpcDfxiSgHumQW0ZchkZ
	 Tr10WTj8oSUCTg211wCOBrdFYj4aOR9uD6nKSozx1kFYfQgpwuY3lTfzZIFrWtjiDEoZL
	 9uCzApvt9+0CNVI8VRKnUCe2HhpAYagODzLN0WZT/Rqp1mUOt40cHLS99bq7Nunow/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SE8G9Q3D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB96606A327
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 10:25:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SE8G9Q3D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 911071F000D9;
	Thu, 24 Dec 2026 10:25:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798107929;
	bh=Hiv1uN0dL/x3SqpvUAgGTeEIgoOn1qkI87yp6X8DEg8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SE8G9Q3DFaaVqU0mY4Pxob9FYM7YVnjr1SNgYqxMVD9gowmnCUjmcLeUfInZhC2T0
	 JWkv6uMcsI8CygTw79yEL1a3fcOCw+02/tzAc9T9s/jpktvlZZzshZza3A0l7fA1qE
	 fdEvJglgjgts9G05HaJnT0QkByVkEtL0We00xmLzY6p9FecJ3PFjnDIOZwFnHWunxZ
	 3UkOZr5l1TnaQzqaN7bWOXfjtkav+clsJNiXZlcXt0E3VeEWOFek7HTxgy1bg0Ypt8
	 57kq8EW7lrlQo/zj6YtZ1tLzl4Ls8Qqr6cCv1YFc/jg2QmYy+1GCU5nBhFC1Hv4obH
	 DcV7sCKkvatVQ==
Subject: Re: [PATCH net v3 2/3] net/sched: act_ct: check the link-layer header
 after defragmentation
From: netdev-bot+sashiko@kernel.org
To: z2ad0nam@gmail.com
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, aconole@ovn.org, echaudron@ovn.org, i.maximets@ovn.org,
 netdev@vger.kernel.org, dev@openvswitch.org, marcelo.leitner@gmail.com,
 paulb@nvidia.com, yossiku@nvidia.com, zdi-disclosures@trendmicro.com,
 aconole@redhat.com, echaudro@redhat.com
Date: Thu, 24 Dec 2026 10:25:28 +0000
Message-ID: <179810792816.179043.6897400260652895730@kernel.org>
In-Reply-To: <20261221222319.9125-3-z2ad0nam@gmail.com>
References: <20261221222319.9125-3-z2ad0nam@gmail.com>
X-sashiko-severity: High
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

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix stops at clsact ingress, so the bug it describes can
  still be triggered there.

--

net/sched: act_ct: check the link-layer header after defragmentation

After defragmentation, tcf_ct_act() now sets skb->mac_len from the
link-layer header of the reassembled skb. If a link-layer header was
pulled (clsact egress), the packet is dropped unless the reassembled skb
has a link-layer header of the same length.

> diff --git a/net/sched/act_ct.c b/net/sched/act_ct.c
> index dfe4a94eaa968..f297a3efac6cf 100644
> --- a/net/sched/act_ct.c
> +++ b/net/sched/act_ct.c
> @@ -1044,6 +1044,21 @@ TC_INDIRECT_SCOPE int tcf_ct_act(struct sk_buff *skb, const struct tc_action *a,
>  		goto out_frag;
>  	}
>  
> +	/* Reassembly leaves the skb with the head, headroom and link-layer
> +	 * header of the first fragment, which may have been queued on another
> +	 * hook or device. If we pulled a link-layer header, go on only if the
> +	 * reassembled skb has one of the same length to push back. Either
> +	 * way, make mac_len match the header the skb now has.
> +	 */
> +	if (defrag) {
> +		int mac_len = skb_mac_header_was_set(skb) ?
> +			      skb->data - skb_mac_header(skb) : 0;
> +
> +		if (nh_ofs && mac_len != nh_ofs)
> +			goto drop;
> +		skb->mac_len = max(mac_len, 0);
> +	}

[Severity: High]

On clsact ingress, can the tun and NBMA GRE cases from the commit message
still be hit?

On ingress nh_ofs is 0. The new length check is skipped, and the packet
is accepted with whatever link-layer header the first fragment had.

In ip_defrag(), the defrag queue is keyed on the zone user and the l3mdev
master ifindex. Without a VRF that ifindex is 0:

net/ipv4/ip_fragment.c:ip_defrag() {
    ...
	vif = l3mdev_master_ifindex_rcu(dev);
	qp = ip_find(net, ip_hdr(skb), user, vif);
    ...
}

So act_ct could queue a first fragment on the ingress of a tun or NBMA
GRE device. That fragment could then be reassembled with a last fragment
that arrives on an Ethernet device's clsact ingress in the same zone.

That head fragment has already been through skb_reset_mac_len() in
__netif_receive_skb_core(). For tun its mac_len is 0. For NBMA GRE it is
the outer IPv4 plus GRE length, because __ipgre_rcv() leaves mac_header
at the outer IP header:

net/ipv4/ip_gre.c:__ipgre_rcv() {
    ...
		if (tunnel->dev->header_ops == &ipgre_header_ops)
			skb_pop_mac_header(skb);
    ...
}

The new assignment computes the same value for these heads, so it does
not change anything.

Suppose the reassembled packet is then redirected to egress, with
tc_at_ingress restored by the previous patch in the series.
tcf_mirred_to_dev() then pushes skb->mac_len bytes:

net/sched/act_mirred.c:tcf_mirred_to_dev() {
    ...
		mac_len = at_ingress ? skb->mac_len :
			  skb_network_offset(skb);
    ...
			skb_push_rcsum(skb_to_send, mac_len);
    ...
}

With a tun head, 0 bytes are pushed and the IP header goes out as the
Ethernet header. With an NBMA GRE head, the outer IPv4 and GRE header
goes out where the Ethernet header should be.

These look like the same symptoms the commit message says are fixed. Yet
on ingress the commit message only covers a first fragment that was
queued on egress.

The openvswitch patch later in the series ("net: openvswitch:
conntrack: fix skb state after defragmentation") drops the packet on
any mismatch:

	!skb_mac_header_was_set(skb) ||
	skb->data - skb_mac_header(skb) != nh_ofs

Could act_ct save the link-layer length of the completing fragment
before tcf_ct_handle_fragments()? That would be skb->mac_len on ingress
and nh_ofs on egress. The reassembled skb would then have to match it on
both hooks.

> +
>  	err = nf_ct_skb_network_trim(skb, family);
>  	if (err)
>  		goto drop;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221222319.9125-1-z2ad0nam%40gmail.com
