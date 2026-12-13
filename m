Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797133354;
	b=gtoAWBbXC45hmKMUbzRB5IK98PWvFCEPph22VUG0dr+9cTpkf/A3fhAktcTYgQ6VAauB
	 cIIjPQZHizib4ka2RCQ3ywEbTmWyuGGjBEpGY0i33Np+YzvCRJlyQgnO4Hs8PIYYQ7NgU
	 b1wVmrlcK1vNSSJTd40IcokD3wHgl+VjmCmYfETQqgwFVNw2n+9laGGlH0Jk6n5YCaZaD
	 SkdGo45mxCMtl4tiAHMOA3wYv5TmNLlRz5frhj/4jtiEewXXZrCRFOWtg3S8KO3/L9jkC
	 FgDfIe+cl2jewF3whrw4OcBxOBZ3/zqh/husLjXQ1vJqe+ln6o4J1gyyb4uPw3Cqtyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797133354;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=OkzgSHl8IbMt3SxR1XOvY22RA3saKrSH6y/ldoTsJtE=;
	b=IDM6wKpkv/jKXmLEKZzJSOxrjs60S6wy190SI7/+6fAoAzN9hbAmfhvGbwAvW/MhpvXT
	 fznNcuNo4a2UrdUZbBOLxPdl7XwgMs3p99DeP3YdSP0flvMKXBdAezEcY/SZTE0IcG+D2
	 /eI3aSFBu9tYyFKU4i6nm8Cht/e0243v1lEMoCwmZ4nxkFyDeDQd9ciD3lQvXgkrQ+H9T
	 EQu8UZeXvImBgL8ntyNw1UlUVD/hZWjGem4rMEayLr1fNUUethzmsIXj2v9T0mBtDs0iE
	 zbgNxcq01H7pRGvtOkT0U2OYQ27BUu5SUJSewTyuKe4cztYAzrixgal2O2iiqXqXwCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EjUCHMFU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F678606A327
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 03:42:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EjUCHMFU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 510271F01569;
	Sun, 13 Dec 2026 03:42:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797133354;
	bh=OkzgSHl8IbMt3SxR1XOvY22RA3saKrSH6y/ldoTsJtE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=EjUCHMFUHSCs51g0Tg2Ixpk98MJD/9g3CnXNO+IGeJ90MaQAsKhYi464eavVy0Ts+
	 880uQq4zF5T7YzPKIcadjkutZrlP8nfSehrY8uzO81uaBbXXX9KogDaUdIjKXuqgy2
	 E4IXs4v7LxLtUBX+KJM6f0TMJLqUQmEsMQTeNX8U3mo5HpDwWuUo6cKYf6jAPf920E
	 lbhDDYxmZeKJg5tm+VT0z3Xg0Za2BSlYyVxSrrw4n1X1NGbhAVm5inONPAuW5vyViv
	 pFvPpLZ+cqkhZxHHB/s0WqYc9q1olr9Nj9tujnl3Q7Gqa5hu7Vkmvv6BPTIiEBx6Kf
	 EgfioaKlfKyhg==
Subject: Re: [PATCH net] hsr: unshare skb linear head before modifying path_id
 in hsr_create_tagged_frame()
From: netdev-bot+sashiko@kernel.org
To: pointerliu@126.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, luka.gejak@linux.dev,
 fmancera@suse.de, xiexinet@gmail.com, fmaurer@redhat.com, m-karicheri2@ti.com,
 netdev@vger.kernel.org
Date: Sun, 13 Dec 2026 03:42:32 +0000
Message-ID: <179713335284.3136.14376864856597549504@kernel.org>
In-Reply-To: <20261212030324.892292-1-pointerliu@126.com>
References: <20261212030324.892292-1-pointerliu@126.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 (2) · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete: prp_create_tagged_frame() in
  net/hsr/hsr_forward.c still writes into the shared receive buffer…
- [Low] Concern: after skb_clone(), skb_cow_head(skb, 0) in
  hsr_create_tagged_frame() always ends up in pskb_expand_head().

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but: MAC address
  substitution writes into skb_clone()s of frame->skb_std that share…
- [Medium] This problem wasn't introduced by this patch, but: the skb_hsr
  branch of hsr_create_tagged_frame() builds `hsr_ethhdr = (struct…
- [Low] This problem wasn't introduced by this patch, but: the comment
  above hsr_create_tagged_frame() ("If the original frame was an HSR…

--

hsr: unshare skb linear head before modifying path_id in hsr_create_tagged_frame()

In the skb_hsr branch of hsr_create_tagged_frame(), this patch now clones
frame->skb_hsr first. It then unshares the linear head with
skb_cow_head() before calling hsr_set_path_id(). This stops the
per-port path_id write from changing the HSR tag seen by sibling clones
and AF_PACKET taps.

> diff --git a/net/hsr/hsr_forward.c b/net/hsr/hsr_forward.c
> index 44f6d9c83180a..bcb0246cab519 100644
> --- a/net/hsr/hsr_forward.c
> +++ b/net/hsr/hsr_forward.c
> @@ -336,12 +336,19 @@ struct sk_buff *hsr_create_tagged_frame(struct hsr_frame_info *frame,

[Severity: Low]
This is a pre-existing issue, but the comment above
hsr_create_tagged_frame() still says:

/* If the original frame was an HSR tagged frame, just clone it to be sent
 * unchanged. Otherwise, create a private frame especially tagged for 'port'.
 */

The skb_hsr branch has not sent the frame unchanged since 451d8123f897
added the hsr_set_path_id() call. With this patch it also unshares the
head, and it can return NULL when skb_cow_head() fails.

Could the comment be updated while this branch is being reworked?

>  	int movelen;
>  
>  	if (frame->skb_hsr) {
> -		struct hsr_ethhdr *hsr_ethhdr =
> -			(struct hsr_ethhdr *)skb_mac_header(frame->skb_hsr);
> +		struct hsr_ethhdr *hsr_ethhdr;
>  
> +		skb = skb_clone(frame->skb_hsr, GFP_ATOMIC);
> +		if (!skb)
> +			return NULL;
> +		if (skb_cow_head(skb, 0)) {
> +			kfree_skb(skb);
> +			return NULL;
> +		}

[Severity: High]
Is this fix complete? prp_create_tagged_frame() implements the same
create_tagged_frame callback for PRP. It still writes into the shared
buffer before cloning:

net/hsr/hsr_forward.c:prp_create_tagged_frame() {
    ...
	if (frame->skb_prp) {
		struct prp_rct *trailer = skb_get_PRP_rct(frame->skb_prp);

		if (trailer) {
			prp_set_lan_id(trailer, port);
		} else {
			...
		}
		return skb_clone(frame->skb_prp, GFP_ATOMIC);
    ...
}

The commit in the Fixes: tag added this prp_set_lan_id() write in the
same hunk as the hsr_set_path_id() write fixed here. The commit message
does not mention PRP.

prp_fill_frame_info() sets frame->skb_prp for RCT frames from any
ingress port, including the master and the interlink. prp_drop_frame()
only blocks LAN A to LAN B forwarding. For interlink to slave, it only
blocks unicast destinations listed in proxy_node_db.

So a frame sent on prp0, or a non-local unicast frame received on the
interlink, goes through hsr_forward_do() to SLAVE_A and then SLAVE_B:

hsr_forward_do()
  prp_create_tagged_frame(frame, SLAVE_A)
    prp_set_lan_id()      <- writes LAN A id into the shared trailer
    skb_clone()           -> handed to dev_queue_xmit()
  prp_create_tagged_frame(frame, SLAVE_B)
    prp_set_lan_id()      <- writes LAN B id into the same bytes

If the SLAVE_A clone is still in a qdisc or TX ring, can it go out on
LAN A with LAN B's id? AF_PACKET tap clones of the original skb would
also see the rewritten trailer.

The RCT is at the linear tail (skb_tail_pointer(skb) - HSR_HLEN in
skb_get_PRP_rct()), so skb_cow_head() would not cover it. Does the clone
need something like skb_ensure_writable(skb, skb->len), or a private
copy, before prp_set_lan_id()?

> +		hsr_ethhdr = (struct hsr_ethhdr *)skb_mac_header(skb);

[Severity: Medium]
This isn't a bug introduced by this patch, but this pointer does not
add the VLAN_HLEN offset that hsr_fill_tag() uses when frame->is_vlan
is set:

net/hsr/hsr_forward.c:hsr_fill_tag() {
    ...
	if (frame->is_vlan)
		...
		hsr_ethhdr = (struct hsr_ethhdr *)(pc + VLAN_HLEN);
	else
		hsr_ethhdr = (struct hsr_ethhdr *)pc;
    ...
}

For an in-band 802.1Q + HSR frame, would set_hsr_tag_path() overwrite
the PCP/DEI bits of the VLAN TCI instead of the HSR path_id?
hsr_get_skb_sequence_nr() also reads the sequence number from the
unadjusted offset.

This may not be reachable. On slave RX, the VLAN tag is removed before
the rx_handler runs. On the master and interlink paths, mac_len is
normally 14, and this check in hsr_fill_frame_info() rejects that:

	if (skb->mac_len < sizeof(struct hsr_ethhdr))
		return -EINVAL;

No path that sets both is_vlan and skb_hsr has been confirmed. Still,
the two hsr_set_path_id() callers compute the header offset
differently.

>  		/* set the lane id properly */
>  		hsr_set_path_id(frame, hsr_ethhdr, port);
> -		return skb_clone(frame->skb_hsr, GFP_ATOMIC);
> +		return skb;
>  	} else if (port->dev->features & NETIF_F_HW_HSR_TAG_INS) {
>  		return skb_clone(frame->skb_std, GFP_ATOMIC);
>  	}

[Severity: Medium]
This is a pre-existing issue, but MAC address substitution on skb_std
clones has the same shared-head problem.

This branch, hsr_get_untagged_frame() and prp_get_untagged_frame() all
return a bare skb_clone(frame->skb_std). The callers then rewrite the
Ethernet header in place without a COW:

hsr_deliver_master()
  hsr_addr_subst_source()   <- memcpy into eth_hdr(skb)->h_source
  netif_rx()

hsr_xmit()
  hsr_addr_subst_dest()
  ether_addr_copy(eth_hdr(skb)->h_source, port->dev->dev_addr);
  ...
  ether_addr_copy(eth_hdr(skb)->h_source,
                  port->hsr->macaddress_redbox);

hsr_add_port() uses list_add_tail_rcu(), so the ports are walked in the
order master, SLAVE_A, SLAVE_B, interlink.

Take a broadcast data frame received from the ring on an HSR RedBox.
The master clone is queued with netif_rx(), and the interlink iteration
then writes macaddress_redbox into the same h_source bytes.

Would the local stack and hsr0 taps then see the RedBox MAC instead of
the sender's macaddress_A? With NETIF_F_HW_HSR_TAG_INS and frames from
the master, could the SLAVE_A clone also go out with SLAVE_B's source or
destination MAC?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212030324.892292-1-pointerliu%40126.com
