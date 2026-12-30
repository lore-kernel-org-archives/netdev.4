Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798591924;
	b=VS0ro1ZbPaHevxot3VoqX/xB2b93ZkdXHc32SbuvL0ykmlr/bP50NP8mq46qi3ecAxX0
	 ZV9AnOTZCTyyqiSzByi0lPkm8k8EVa8ndLvnU14vnSZE1ho+s4wykXeR+4VSIJcjx83wF
	 A/0wdFFchGze0HLM08D90QtPHpEjDinPmpjg2SR0bKE7ARFTmLOXn1j3RcE8I2BI8Ef56
	 cajAeIhxJXsJm5rXF5fFrflhSczsccfweKv0Mtc+hHKaP8NihdmEK71cVUe7+QJ2Vll3B
	 N+dGayJDjx1HLbsuNQdHvYwskfMNxNqkgFW8WUD7NOlhZc/FE784BtazSge34ueQxpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798591924;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=r8rz7OyfT+67zOR8UilK9ad3SNzOV7TpBTjInohEWCg=;
	b=aWFM/SYGOiGHnOQTQcoJsX0e/sPL+46v7/lzrdDsr/VoNi89BoFun1ojHsEsxpFieLBS
	 wkTCnkD5LZ1iFlDi600q0Ov0J+9rsvtnMijb8BFYy91VatxXwpZoac9qI3xOu+zvzVaCp
	 qsd4zkW5Idi9AIN7+4lSk6bdd/f7y62PYYANVfNd4D+hyDQuBjcGOpffS9K/4xH5dl6l4
	 iYfx6G4J8h36gJrsIv71Rh5tec2Qbopu19eaiLT3u6Xw9nVLhuYIaLDkZr6Lag64kgyQC
	 IYB2/8mQl0SYCFVMtUs2wv6z3LPBJR02oJfTgLk2Db7tOTuQUaXKoYnxa761/LBqGTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=At1CAidP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5CD2606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 00:52:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=At1CAidP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62D251F000DA;
	Wed, 30 Dec 2026 00:52:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798591923;
	bh=r8rz7OyfT+67zOR8UilK9ad3SNzOV7TpBTjInohEWCg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=At1CAidPvvlXh67RiCQg3FYT412RBQTx+1ytkXeSOr+qXcHeXpOVWhIU2zu2V+Vko
	 7SBnUWYpCURDBbOIJ/JaWtoeNWtK1WSIOgNx7XJH2fh/1NxXQpRCOICwwmS8CzZkyN
	 PFDp4SYktbhtRqa6gslSTtTWpDKNb9nq8SbTjus7WQOYquUejcbnq6SwBO+EcS+IDG
	 0oL6CDVYZqkpwiPJ3lhqgughiQ4WVfqqfpqYr5whSIyGY4dE9j1DNU90gA93oo7F2A
	 l3T7rrdj7W4tUVfpDw5pqwYms7NHF/Lts6UIGtMRkLcuScLow/COr/zcbkJ4hyfaqB
	 saUsgdJGHG5Eg==
Subject: Re: [PATCH net v4 2/3] net/sched: act_ct: check the link-layer header
 after defragmentation
From: netdev-bot+sashiko@kernel.org
To: z2ad0nam@gmail.com
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, dsahern@kernel.org, idosch@nvidia.com, aconole@ovn.org,
 echaudron@ovn.org, i.maximets@ovn.org, netdev@vger.kernel.org,
 dev@openvswitch.org, marcelo.leitner@gmail.com, paulb@nvidia.com,
 yossiku@nvidia.com, zdi-disclosures@trendmicro.com, aconole@redhat.com,
 echaudro@redhat.com
Date: Wed, 30 Dec 2026 00:52:01 +0000
Message-ID: <179859192190.2435140.8018061068078739640@kernel.org>
In-Reply-To: <20261226055012.2343-3-z2ad0nam@gmail.com>
References: <20261226055012.2343-3-z2ad0nam@gmail.com>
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

Critical: 0 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] The new check in tcf_ct_act() (net/sched/act_ct.c:1047) drops
  every defragmented packet whose MAC header is unset, even when the…
- [Low] The changelog says datagrams whose fragments have link-layer
  headers of the same length are handled as before and "All others are…

--

net/sched: act_ct: check the link-layer header after defragmentation

After defragmentation in tcf_ct_act(), the skb carries the link-layer header
and mac_len of the first fragment, which may not match what the later push or
a mirred redirect expects. This patch saves the expected link-layer header
length before defragmentation and drops the packet unless the reassembled skb
has a MAC header of that length. It then sets mac_len to that length.

> Datagrams whose fragments have link-layer headers of the same length are
> handled as before. All others are now dropped on both hooks, including
> one whose VLAN tag is in the payload of one fragment and offloaded on
> another, and, from reading the code, one that comes in on an NBMA GRE
> device with outer headers of different lengths.

[Severity: Low]
Is "All others are now dropped on both hooks" accurate?

tcf_ct_act() in net/sched/act_ct.c compares only two lengths: l2_len, saved
from the fragment that completes the datagram, and the MAC header length of
the reassembled skb, which comes from the offset-zero fragment.

It looks like two kinds of mixed-length datagram are still accepted:

- three or more fragments, where the first and the completing fragment have
  the same link-layer length but a middle one differs

- any mix where the offset-zero fragment arrives last

In the second case inet_frag_reasm_prepare() in net/ipv4/inet_fragment.c
skips the morph, because head and skb are the same:

	if (head != skb) {
		...
		skb_morph(skb, head);

so the check compares that fragment with itself.

This doesn't appear to cause a runtime problem, since the header pushed back
has the expected length in both cases. Could the changelog say instead that
the packet is dropped when the link-layer length of the completing fragment
differs from that of the first fragment?

> diff --git a/net/sched/act_ct.c b/net/sched/act_ct.c
> index 342c6a8d49645..7b2c80b44d22b 100644
> --- a/net/sched/act_ct.c
> +++ b/net/sched/act_ct.c

[ ... ]

> @@ -1022,6 +1022,8 @@ TC_INDIRECT_SCOPE int tcf_ct_act(struct sk_buff *skb, const struct tc_action *a,
>  	 * We also try to pull the IPv4/6 header to linear area
>  	 */
>  	nh_ofs = skb_network_offset(skb);
> +	/* The link-layer header length that tcf_mirred_to_dev() would use */
> +	l2_len = skb_at_tc_ingress(skb) ? skb->mac_len : nh_ofs;
>  	skb_pull_rcsum(skb, nh_ofs);
>  	err = tcf_ct_handle_fragments(net, skb, family, p->zone, &defrag,
>  				      &skb_is_ours);
> @@ -1036,6 +1038,18 @@ TC_INDIRECT_SCOPE int tcf_ct_act(struct sk_buff *skb, const struct tc_action *a,
>  		goto out_frag;
>  	}
>  
> +	/* Reassembly leaves the skb with the head, headroom and link-layer
> +	 * header of the first fragment, which may have been queued on another
> +	 * hook or device. Go on only if that header is as long as the one this
> +	 * skb came with.
> +	 */
> +	if (defrag) {
> +		if (!skb_mac_header_was_set(skb) ||
> +		    skb->data - skb_mac_header(skb) != l2_len)
> +			goto drop;

[Severity: High]
Can the skb_mac_header_was_set() test in tcf_ct_act() drop valid reassembled
datagrams on raw-IP devices, where l2_len is 0 and there is no link-layer
header to restore?

Several in-tree drivers pass skbs to the stack without setting mac_header:
mhi_net, qcom_bam_dmux, mhi_wwan_mbim, iosm and t7xx. For example,
mhi_net_dl_callback() in drivers/net/mhi_net.c only sets skb->protocol before
calling __netif_rx(), and bam_dmux_cmd_data() in
drivers/net/wwan/qcom_bam_dmux.c calls netif_receive_skb() in the same state.

__netif_receive_skb_core() then calls skb_reset_mac_len(), which leaves
mac_header unset and uses a length of 0:

	if (!skb_mac_header_was_set(skb)) {
		DEBUG_NET_WARN_ON_ONCE(1);
		skb->mac_len = 0;
	}

With act_ct on clsact ingress of such a device, the sequence would be:

__netif_receive_skb_core()
  skb_reset_mac_len()            mac_len = 0, mac_header still unset
  sch_handle_ingress()
    tcf_ct_act()                 l2_len = 0, nh_ofs = 0
      tcf_ct_handle_fragments()  defrag = true, mac_header still unset
      goto drop

Before this patch the reassembled packet went on to conntrack, 0 bytes were
pushed back, and p->action was returned. Now it looks like every fragmented
IPv4 or IPv6 datagram arriving on these devices is dropped at this point.

That also seems to differ from the changelog, which says that datagrams whose
fragments have link-layer headers of the same length are handled as before.

Would it make sense to accept an unset MAC header when l2_len is 0? For
example:

	if (skb_mac_header_was_set(skb) ?
	    skb->data - skb_mac_header(skb) != l2_len : l2_len != 0)
		goto drop;

> +		skb->mac_len = l2_len;
> +	}
> +

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261226055012.2343-1-z2ad0nam%40gmail.com
