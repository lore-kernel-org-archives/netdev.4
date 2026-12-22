Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797978166;
	b=v7H+ZEmPfNq9Wh+T2Tn8yhX2CDPcjbxM+yK95326Fj2MF+h43xQ9MJP1yo9j4jnYfLVO
	 1MXRC49OQcZOkekefD30uEV2gIboNrVv66SEKP5yfT+HWhu6IeQasgMdm4vxYCkxZUjNU
	 erejibrVBKgrCx4FnX/a+HWspqzgir8gn/zvqDVw91BP+z59ow03BWoBsj0YF7azTQYaP
	 8lNU9ooFs0nWzroDnbAlBZ7gh6ufBI50LV/VFkVocj4qd8JOuuckAcbW13NR9RFi2Wo15
	 GPj5YF4e4xobpFbtnRAVPYmpKXMCS9I3DIhAtrvW5b+eL9A+4ldPeeiex5FRMRdM/6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797978166;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ahA7+R22u29/IKbqv84mpV/nfIflS/gZv74nrzYheUs=;
	b=YqI7ABN4QcUlJ8TliixIoaAP1Eq1QcEtmMGO+RbaCIXvx9O6b+EwX+OA1zOgPfjWM7r9
	 ZHH4Jh7/dpq46YxH4YrOVKIRDbw8jyU1CI9rIyDyp6Ou+Hl6jAS6waFaoyT/DmZqon0cX
	 woDRmYG9Ti5uZrqPqWJ96jkppJfllRGtvS9gMepXiadhsINaiSWD7h0Z1YNKG13ALbF2p
	 EAFGWpbsTc6uvKk390ai30Fs8s1/q98ipbECal33dFYRmHXWJ7ysx9oe3sgArd99NcIPz
	 pE2eIFS19/C9lMCOvhCTltR8YU95RofKtkh7TvCSIvsHe56dihYOmm3ra8AKkBQgZRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUWOwDK7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5CE9606A33D
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 22:22:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUWOwDK7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1CD41F000D9;
	Tue, 22 Dec 2026 22:22:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797978166;
	bh=ahA7+R22u29/IKbqv84mpV/nfIflS/gZv74nrzYheUs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=oUWOwDK7EEcbYl0FBZ/fO9erdGk8IAt/eD68aJ5fkjRKjXAq2F8vCaSfO2S9j0n4K
	 W7nSwQKOdyt0DCVp9XwUpUDv1uPvJRZAdk55s5NHo3b+r+pKY2Ifgwx9vQO4a7ATIX
	 gYCNTVLJ0sfOzPVk0ser6UgG4/WXF+8XFgvhcB3fiZKse2abno2mYRRgUFv3Y2TQM9
	 NJJ9mRJn5VguiUN4JA60jswm0y8wBTH101ASUQvvt1VdcAOjc7L7cqpk7NxW5issG/
	 rsB/HXvpiGEAsG8ck1LB/22W6WIB5O6H3SvdG7BJD2BNbjcQfwVTCoWqgHhSAX6hEH
	 ZyxixkZwwxNWQ==
Subject: Re: [PATCH net v2 3/3] net: openvswitch: conntrack: fix skb geometry
 after defragmentation
From: netdev-bot+sashiko@kernel.org
To: z2ad0nam@gmail.com
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, aconole@ovn.org, echaudron@ovn.org, i.maximets@ovn.org,
 netdev@vger.kernel.org, dev@openvswitch.org, marcelo.leitner@gmail.com,
 paulb@mellanox.com, yossiku@mellanox.com, zdi-disclosures@trendmicro.com,
 aconole@redhat.com, echaudro@redhat.com
Date: Tue, 22 Dec 2026 22:22:45 +0000
Message-ID: <179797816520.179043.4932657821888930185@kernel.org>
In-Reply-To: <20261218102225.148646-4-z2ad0nam@gmail.com>
References: <20261218102225.148646-4-z2ad0nam@gmail.com>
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

- [High] In ovs_ct_execute() (net/openvswitch/conntrack.c:1083-1090), the
  new check after reassembly only asks whether the reassembled skb has a…

--

net: openvswitch: conntrack: fix skb geometry after defragmentation

Reassembly hands back the head fragment's geometry. This patch makes
ovs_ct_execute() recompute nh_ofs from the reassembled skb after
ovs_ct_handle_fragments(). The packet is dropped with a new
OVS_DROP_FRAG_MAC_PROTO_MISMATCH reason in two cases: the reassembled skb
has no link-layer header but the flow key says Ethernet, or the reverse.

> diff --git a/net/openvswitch/conntrack.c b/net/openvswitch/conntrack.c
> index d3326edcabf76..6c8188f0d4a86 100644
> --- a/net/openvswitch/conntrack.c
> +++ b/net/openvswitch/conntrack.c
> @@ -1076,6 +1076,18 @@ int ovs_ct_execute(struct net *net, struct sk_buff *skb,
>  					      info->family, skb);
>  		if (err)
>  			return err;
> +
> +		/* Reassembly took the first fragment's geometry; the cached
> +		 * offset and the key's L2 protocol may no longer match.
> +		 */
> +		nh_ofs = skb_mac_header_was_set(skb) ?
> +			 skb->data - skb_mac_header(skb) : 0;
> +		if (!!nh_ofs !=
> +		    (ovs_key_mac_proto(key) == MAC_PROTO_ETHERNET)) {

[Severity: High]
Is a check that only tests whether an L2 header is present enough here?
For an Ethernet key it accepts any non-zero L2 length, whatever its size
or contents. ovs_ct_execute() then pushes the recomputed nh_ofs back
unchanged:

    skb_push_rcsum(skb, nh_ofs);

inet_frag_reasm_prepare() runs skb_morph(skb, head), so the reassembled
skb keeps the head fragment's mac_header. Netfilter PRE_ROUTING defrag and
act_ct share the IP_DEFRAG_CONNTRACK_IN + zone queue, so the head fragment
can come from any device in the netns.

One example is a GRE device that uses ipgre_header_ops. ipgre_tunnel_init()
sets these ops for NBMA and multicast-remote tunnels. On such a device,
__ipgre_rcv() leaves mac_header pointing at the outer IP header:

    if (tunnel->dev->header_ops == &ipgre_header_ops)
        skb_pop_mac_header(skb);

Suppose the first fragment arrives through such a tunnel and conntrack or
act_ct queues it. The last fragment then arrives on an OVS Ethernet port
with ct(). Wouldn't nh_ofs come back as 24, the outer IPv4 header plus the
GRE header?

The check would pass. ovs_vport_send() would then send the outer IP/GRE
bytes as the Ethernet header, putting underlay addresses on the overlay
segment. That looks like the symptom the commit message says it fixes:

  "the datagram leaves the output port with headroom bytes where the
  Ethernet header should be."

Other L2 lengths would also pass. Two examples are the IPoIB pseudo header
and an Ethernet head fragment with a different number of in-data VLAN
tags.

There is a related flow key mismatch. ovs_ct_handle_fragments() refreshes
only the L3/L4 fields, through ovs_flow_key_update_l3l4(). That leaves
key->eth.src, dst and vlan describing the last fragment, while the bytes
sent are the head fragment's L2 region.

Could L2 policy after recirculation, such as dl_src anti-spoofing, then be
checked against different bytes than the ones on the wire?

Would it be better to check that nh_ofs equals the L2 length the key
implies (ETH_HLEN plus in-data VLAN tags) and that the region really is
Ethernet? Another option is to rebuild the L2 header from the triggering
fragment.

> +			ovs_kfree_skb_reason(skb,
> +					     OVS_DROP_FRAG_MAC_PROTO_MISMATCH);
> +			return -EINVAL;
> +		}
>  	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218102225.148646-1-z2ad0nam%40gmail.com
