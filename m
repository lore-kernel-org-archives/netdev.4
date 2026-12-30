Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798591925;
	b=kHjkFzTSML1cKOuRe6VN1zPJ2dzE1bW/l0C/0HLiX38TzuGaXc5zuIwkipmarZjTmB2i
	 WRkbhsZlu+ko+Q3SynLjT42yG66WlxiK5iUIEb1KesPCc6zGhfYp9Ljy3Ipnsud4jRf/V
	 C8sWIzB8XYv/dQaPKZPHn0uSlL01uQZwlABO2N9E9sJj04tQ9+1PeWh4T/T7mlgCURuKD
	 KmkM8AXf7pNjwfe21JieI6PMCl6fH3HWd3jaewW5UQ0sJCRhfku95GyAf9v203KwG5xbE
	 KP9mpEI3v9iQmcF3PpjRst2W3l7eeyYBNbBIWqEovhOQThrpb6wAlOlFmpfaaa17A+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798591925;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ba6iiaEnLi3khWwxhQsSbd8Yjxm4Q7eicsEUZeTg3jo=;
	b=Omgu3Q9tcgy4uZC8O8yCA8AggdD3G2gkmjFNs1vys5fVvoxaqjFxJtkpxeIXwYwMbAP1
	 NChKx6VEc4cBUIzu3V/ICF+cJ3izmM+0ap/RBwvjEYFkRxFw7ziAr4zj4I6aIVyQ980fu
	 r6u25QJV/T2S8IJ1JLLfcLB58CWW0+ovzI084PZX98GWpzPeeHukWH0Xv+IUFOv4GvYwV
	 lB77kocaNTGAET0sCuChKQ1qOEnUyQ4OcQOj3fmbZzL5mufZUXgBt+Tn9Ht/YC3AFr6Bp
	 E0nSzRohGHlbFjN+WWQGmeHtO+rIy2Yl/vmYHUuB5pRttPbFMbrmSsBT1lVpbSUDNiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DO3tSAeb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C83A606A684
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 00:52:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DO3tSAeb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 357D11F000D9;
	Wed, 30 Dec 2026 00:52:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798591925;
	bh=Ba6iiaEnLi3khWwxhQsSbd8Yjxm4Q7eicsEUZeTg3jo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=DO3tSAeb7PEkq+YYwwrASOg03XbM4TAjY3D0FtSagP5gDCD+Qky459nzwDCp5CkBR
	 4loIashkRHm3VuQN2XWaowY15md4Mkp2Y1AnQXtRjQ5aqgfJN7KNb8npdB5XwPv+yA
	 3MeuF7ro2mL87f/9s0pfmnQyZzlYoNUfO8CRiupceB+injtNOS17oHZbEwG6Rg/1zO
	 zKm7os5sjS/Qoil+kBT2C0ddECPdO+Qs5wpFSc10sFulegDTDhzS+y0aYZrXsEtUeZ
	 ZAtItKJKq3/gNWnVmjc9Bg/dBxxo4tRz7E5F2V5yL5qW9m7blrZHDr7SxiZ+LTFJOq
	 PjKJVWp0ySoow==
Subject: Re: [PATCH net v4 3/3] net: openvswitch: conntrack: fix skb state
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
Date: Wed, 30 Dec 2026 00:52:03 +0000
Message-ID: <179859192376.2435140.2575374990039278517@kernel.org>
In-Reply-To: <20261226055012.2343-4-z2ad0nam@gmail.com>
References: <20261226055012.2343-4-z2ad0nam@gmail.com>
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

Critical: 0 · High: 0 · Medium: 1 (2) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] The new post-reassembly check in ovs_ct_execute()
  (net/openvswitch/conntrack.c:1087-1089) also drops datagrams completed…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but the new
  check in ovs_ct_execute() (net/openvswitch/conntrack.c:1087-1090)…
- [Medium] This problem wasn't introduced by this patch, but
  ovs_ct_handle_fragments() (net/openvswitch/conntrack.c:458) ignores…

--

net: openvswitch: conntrack: fix skb state after defragmentation

This commit makes ovs_ct_execute() validate the MAC header of a reassembled
skb, because reassembly gives the skb the head and link-layer header of the
first fragment. If the MAC header is unset, or its length differs from the
saved network offset, the packet is dropped with the new reason
OVS_DROP_FRAG_INVALID_MAC_HEADER. Otherwise mac_len is set back to the saved
offset.

> diff --git a/net/openvswitch/conntrack.c b/net/openvswitch/conntrack.c
> index 2b5f6b9ec5671..56b95cefe2fb9 100644
> --- a/net/openvswitch/conntrack.c
> +++ b/net/openvswitch/conntrack.c
> @@ -1077,6 +1077,17 @@ int ovs_ct_execute(struct net *net, struct sk_buff *skb,
>  					      info->family, skb);
>  		if (err)
>  			return err;

[Severity: Medium]
This is a pre-existing issue, but can this error check miss a failed key
update after reassembly?

ovs_ct_handle_fragments() ignores the return value of
ovs_flow_key_update_l3l4() and always returns 0:

net/openvswitch/conntrack.c:ovs_ct_handle_fragments() {
    ...
	ovs_flow_key_update_l3l4(skb, key);
	key->ip.frag = OVS_FRAG_TYPE_NONE;
	*OVS_CB(skb) = ovs_cb;

	return 0;
}

For a reassembled IPv6 neighbour solicitation or advertisement,
parse_icmpv6() clears the ND fields before an allocation that can fail:

net/openvswitch/flow.c:parse_icmpv6() {
    ...
		memset(&key->ipv6.nd, 0, sizeof(key->ipv6.nd));
    ...
		if (unlikely(skb_linearize(skb)))
			return -ENOMEM;
    ...
}

key_extract_l3l4() propagates the -ENOMEM, but it is then discarded.

Would ovs_ct_execute() then go on to the new MAC check and the conntrack
lookup or commit with a partially refreshed key? Later flow lookups would see
an ND packet with zeroed target and link-layer addresses, where
ovs_vport_receive() frees the packet if the initial key extraction fails.

Should ovs_ct_handle_fragments() propagate this error so that the packet is
dropped?

> +
> +		/* Reassembly took the first fragment's geometry, and that
> +		 * fragment may not have gone through the datapath: it may
> +		 * have no MAC header at all, which later actions cannot work
> +		 * with, or one of another length than the one the key was
> +		 * extracted from.
> +		 */
> +		if (!skb_mac_header_was_set(skb) ||
> +		    skb->data - skb_mac_header(skb) != nh_ofs)
> +			goto frag_bad_mac;

[Severity: Medium]
Can this drop datagrams that were forwarded correctly before, when the
completing fragment is an L3 packet and nh_ofs is 0?

For MAC_PROTO_NONE packets, key_extract() resets both the MAC header and the
network header to skb->data, so ovs_ct_execute() computes nh_ofs = 0.

inet_frag_reasm_finish() already leaves skb->data at the network header:

	skb_push(head, head->data - skb_network_header(head));

The later skb_push_rcsum(skb, 0) was therefore right whatever MAC header the
first fragment had. Before this patch, only actions relying on the stale
mac_header or mac_len, such as push_mpls, looked wrong in this case.

With the new check, if the first fragment was queued in the same zone:

  - from an Ethernet port, skb->data - skb_mac_header(skb) is 14, not 0
  - by nf_defrag_ipv6 after End.DT6, mac_header is unset

Both cases now take the frag_bad_mac path and the datagram is lost.

The changelog says "there is nothing valid to push back or to work on later"
for the first case it describes, and that the datagram "leaves with headroom
bytes where the Ethernet header should be" for the second. Do those reasons
hold when no link-layer header has to be restored?

For nh_ofs == 0, could the metadata be repaired with skb_reset_mac_header()
and mac_len = 0 instead of dropping the packet? If the drop is intended,
could the changelog mention this behaviour change, given the stable tag?

> +		skb->mac_len = nh_ofs;

[Severity: Medium]
This isn't a bug introduced by this patch, but can the flow key still
disagree with the L2 contents of the skb once this check has passed?

The check covers only the presence and length of the MAC header. When a
non-first fragment completes the datagram, inet_frag_reasm_prepare() calls:

	skb_morph(skb, head);

This gives the skb the first fragment's Ethernet header and hwaccel VLAN tag.
ovs_ct_handle_fragments() then refreshes only the L3/L4 part of the key and
does not invalidate it, so key->eth.src, key->eth.dst, key->eth.vlan and
key->phy still describe the completing fragment.

A hwaccel VLAN tag isn't part of the header length. An untagged frame and
frames with different offloaded tags all have nh_ofs == 14 and pass.

The fragment queue lookups in ip_find() and fq_find() don't compare L2 fields
either, so this sequence looks possible when a zone is shared between VLANs:

  first fragment, tag A, ct() in zone Z
      queued
  last fragment, tag B, same saddr/daddr/id/protocol, ct() in zone Z
      skb_morph() gives the skb tag A
      key->eth.vlan still holds tag B
      both MAC headers are 14 bytes, so the check passes

execute_recirc() re-extracts the key only if it is marked invalid:

	if (!is_flow_key_valid(key)) {

Would the recirculation lookup then match on tag B while the frame leaves
with tag A and the first fragment's MAC addresses? push_vlan() also acts on
the tag that is actually in the skb.

Could the L2 part of the key be resynchronised with the skb after reassembly,
or a mismatch be treated like the other cases dropped here?

>  	}
>  
>  	if (info->commit)

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261226055012.2343-1-z2ad0nam%40gmail.com
