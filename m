Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805506;
	b=gFJLNFxT/PClA//NB7K4+zxpDA2cuIcRdVMzFjGnrI8CcSQ4rRoKyBH9a4aXcBQrVeZT
	 jOGMMMSoEDDcaAAJQvajV6YTED1W2bnVUcpW4oSYbZWUnuIxqrvqUTGBhpzNZw+b94YqX
	 5/8njwaRvhyqquJledd/1cxBrnHKw95o9K5OaOVxseyouLI1Pel+AAoHCnIhn3L7SlVuI
	 RPmL7ZDZ0sUD+CRlDZT6vOg5YISJ+Jhe3Vj2ZhJTjz9C/eCrSEyPjKJeBvddMOaijy714
	 ptsl7z136k5NGaGqUcuE1B7PQ907Gqwdl44t1Vv2M9H5nh+vkaCPfLKTkJ6l4B7NS+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805506;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=prS3ClGUi0zAp3s3JiKqeCUOX5D1TusOl5iyzS9UZuQ=;
	b=3ubT3qNFEW7PyydmbO79A91cPpZqMoKhwUFSOIZq4lfWJC/vpjY/KU1TP8e0AAEfe2um
	 fXAI9QRTCQu/ljVLOK8jpGR/q66erPc9XiSjKBxkfYS2ywkiPQNpDyztFdARvO2Q+PGA9
	 58uE/lEYFgBZOHrSwUabglonOpNRvGCDomu07pYJ3N2Lrwz6Tu3kuBC+2JZk66HUf70IF
	 ohXyZ1rhE3q4hEHEkV1U1L53xp869P7ZPpkLcuY/ga4lPDC2jE9FZZpshW1xjUuEbWHce
	 uOu0gb/slrIXgZScl4P2s46bf0WwWZ0pdip+Er7L+KE65aV4AWanF/lMZDidndVwwXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fzS3pfgS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F552606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 08:38:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fzS3pfgS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58E581F00A13;
	Wed,  9 Dec 2026 08:38:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796805506;
	bh=prS3ClGUi0zAp3s3JiKqeCUOX5D1TusOl5iyzS9UZuQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fzS3pfgSFBhDzflBWAq5B6TMbmBav6Mc2d4+lzrdTaBp/Nq9S6OSDQjXtKe6MPyas
	 WgFBSlmnhHxNtxErKXGhvOXZEgvNp2S3AxYarxQPfee3LXaAN8DrOGCVeuB2V/2rF2
	 lBrr2yqv3Q9omRYMGk+oupk4eZ5ZSm2d602iuzXGuxhaRSrQqgcQIs6xhKd4Dwgbg+
	 joNLIQ11EWZmb1AQ3FU0ciFnZEdTlg9gZxbbkATJEF3v2ut25aIvS3FaZhXQ2Ihcas
	 w1PUapYC48tGoxvcsR+3qFM2VNThBXdLX9aOO/zRbAfWEyyFFnUnZn+ZHZyiHFztBD
	 rCCoWPXDwIWVA==
Subject: Re: [PATCH net] ip_tunnel: clear inner_protocol on decapsulation
From: netdev-bot+sashiko@kernel.org
To: kyuwoncho18@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, dsahern@kernel.org, idosch@nvidia.com, willemb@google.com,
 horms@kernel.org, i.maximets@ovn.org, ecree@solarflare.com,
 ecree.xilinx@gmail.com, julius@bairaktaris.de, netdev@vger.kernel.org
Date: Wed, 09 Dec 2026 08:38:24 +0000
Message-ID: <179680550482.3148.3977482052125443948@kernel.org>
In-Reply-To: <179643988093.2222342.18243841781566981638@gmail.com>
References: <179643988093.2222342.18243841781566981638@gmail.com>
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

Critical: 0 · High: 2 (1) · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.
- [High] geneve: iptunnel_pull_offloads() wipes inner_protocol for GRO-
  hint GSO

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but ovs_fragment()
  in net/openvswitch/actions.c does not reject a negative network offset.

--

ip_tunnel: clear inner_protocol on decapsulation

This patch clears skb->inner_protocol in iptunnel_pull_offloads(). After
decapsulation, inner header offsets left over from an earlier
encapsulation should no longer be treated as valid. The aim is to stop
skb_mpls_push() from keeping a stale inner_network_header, which later
leads to an out-of-bounds memcpy() in prepare_frag().

Closes: https://lore.kernel.org/netdev/179638227378.3146.17732161383387547386@kernel.org/

> diff --git a/include/net/ip_tunnels.h b/include/net/ip_tunnels.h
> index 5cccf4c0e6913..1cc0b26556c44 100644
> --- a/include/net/ip_tunnels.h
> +++ b/include/net/ip_tunnels.h
> @@ -670,6 +670,7 @@ static inline int iptunnel_pull_offloads(struct sk_buff *skb)
>  	}
>  
>  	skb->encapsulation = 0;
> +	skb->inner_protocol = 0;
>  	return 0;
>  }

[Severity: High]
Does this break the Geneve GRO-hint path? geneve_udp_encap_recv() calls
iptunnel_pull_header(), which ends in iptunnel_pull_offloads(), and
then immediately calls geneve_post_decap_hint(). For a GSO skb carrying
a GRO hint option, geneve_post_decap_hint() turns the nested UDP tunnel
state back on. It sets skb->encapsulation = 1, moves the transport
header to gro_hint->nested_tp_offset, and sets SKB_GSO_UDP_TUNNEL or
SKB_GSO_UDP_TUNNEL_CSUM in skb_shinfo(skb)->gso_type.

It does not restore skb->inner_protocol, though. Before this patch
that did not matter, because inner_protocol survived
iptunnel_pull_offloads(). It was set at GRO completion, or kept from
udp_tunnel_set_inner_protocol() on the nested transmit side.
geneve_sk_gro_hint_off() already decodes the hinted inner ethertype
into the local p, but nothing uses p to set inner_protocol.

With this patch the skb goes from geneve_rx() to netif_rx() with
encapsulation == 1, SKB_GSO_UDP_TUNNEL[_CSUM] set, inner_protocol_type
== ENCAP_TYPE_ETHER and inner_protocol == 0. If it is then forwarded
or bridged to another device:

1. Feature checks that look at inner_protocol, such as
   vxlan_features_check(), see 0 and strip the tunnel GSO features.
   That forces software GSO.

2. skb_udp_tunnel_segment() takes protocol = skb->inner_protocol for
   ENCAP_TYPE_ETHER, and __skb_udp_tunnel_segment() sets skb->protocol
   to 0. skb_mac_gso_segment() then returns -EINVAL because
   skb_network_protocol() finds no type, and the packet is dropped.

3. If it is re-encapsulated into a Geneve device with GRO hints
   enabled, proto_to_id(skb->inner_protocol) fails in
   geneve_build_gro_hint_opt().

This means nested UDP tunnel GSO traffic that is decapsulated on a
Geneve device with IFLA_GENEVE_GRO_HINT and then forwarded looks like
it would be dropped, where it was handled before.

Should geneve_post_decap_hint() call skb_set_inner_protocol(skb, p)
when it restores the nested encapsulation state? That would probably
need to go in the same patch, or ahead of it, so this change doesn't
regress GRO-hint users in between.

[Severity: High]
Is this enough to close the bug? The commit message says this "also
covers the other tunnel decapsulation paths which share the helper".
However, several decap paths don't call iptunnel_pull_offloads(). They
only clear skb->encapsulation by hand.

One example is the SRv6 decap in ipv6_srh_rcv():

net/ipv6/exthdrs.c:ipv6_srh_rcv() {
    ...
			skb_reset_network_header(skb);
			skb_reset_transport_header(skb);
			skb->encapsulation = 0;
			if (hdr->nexthdr == NEXTHDR_IPV4)
				skb->protocol = htons(ETH_P_IP);
			__skb_tunnel_rx(skb, skb->dev, net);

			netif_rx(skb);
    ...
}

The same pattern appears in ipv6_rpl_srh_rcv() for RPL IPv6-in-IPv6. It
also appears in bpf_lwt_seg6_action() for SEG6_LOCAL_ACTION_END_DT6 in
net/core/filter.c.

bpf_skb_adjust_room() with BPF_F_ADJ_ROOM_DECAP_* goes through
bpf_skb_net_shrink()->bpf_skb_clear_encap(). That helper returns early
when skb->encapsulation is already 0:

net/core/filter.c:bpf_skb_clear_encap() {
	if (!skb->encapsulation)
		return;
    ...
}

That is exactly the state iptunnel_handle_offloads() leaves behind for
non-GSO packets without CHECKSUM_PARTIAL.

The matching encap paths record inner headers and set inner_protocol.
seg6_do_srh() calls iptunnel_handle_offloads() and then always calls
skb_set_inner_protocol(skb, skb->protocol). bpf_skb_net_grow() does the
same.

Could the following sequence still hit the KASAN report from the commit
message?

1. A nested SRv6 encap route encapsulates a packet whose network header
   H1 is already IPv6+SRH wrapping H0. Afterwards inner_network_header
   points at H1, inner_protocol is set, and encapsulation == 0.

2. On the receiver, ipv6_srh_rcv() strips the outer header, then strips
   H1 after another pass through netif_rx(). Nothing on this path clears
   inner_protocol, including __skb_tunnel_rx()->skb_scrub_packet(). Now
   skb->data is at H0, but inner_network_header still points at H1,
   which is before skb->data.

3. OVS push_mpls calls skb_mpls_push(), which keeps the stale offset:

	if (!skb->inner_protocol) {
		skb_set_inner_network_header(skb, skb_network_offset(skb));
		skb_set_inner_protocol(skb, skb->protocol);
	}

4. ovs_fragment() sets network_header = inner_network_header.
   prepare_frag() then passes the negative offset to memcpy() as an
   unsigned length.

With this patch, decap_and_validate() in seg6local goes through the helper
and clears inner_protocol. ipv6_srh_rcv() and the BPF End.DT6 path don't.
The same packet can therefore end up with different skb state depending
on which path decapsulates it.

The notes below the commit message mention only xfrm_output_one() in
net/xfrm/xfrm_output.c. That site has the same "clear encapsulation only"
pattern and is being handled in a separate pending series.

Would it make sense to clear inner_protocol at all of these decap sites?
Alternatively, the consumer (skb_mpls_push() or ovs_fragment()) could
check that the inner offset is not before skb->data.

[Severity: High]
This isn't a bug introduced by this patch, but ovs_fragment() in
net/openvswitch/actions.c doesn't reject a negative network offset:

net/openvswitch/actions.c:ovs_fragment() {
    ...
	if (eth_p_mpls(skb->protocol)) {
		orig_network_offset = skb_network_offset(skb);
		skb->network_header = skb->inner_network_header;
	}

	if (skb_network_offset(skb) > MAX_L2_LEN) {
    ...
}

skb_network_offset() returns int, so this is a signed comparison and a
negative offset passes the check. prepare_frag() then converts it to
unsigned:

net/openvswitch/actions.c:prepare_frag() {
	unsigned int hlen = skb_network_offset(skb);
    ...
	memcpy(&data->l2_data, skb->data, hlen);

	memset(IPCB(skb), 0, sizeof(struct inet_skb_parm));
	skb_pull(skb, hlen);
}

With an offset of -2, hlen is 4294967294. That matches the "Read of size
4294967294" in the KASAN report. The copy goes into the per-CPU
u8 l2_data[MAX_L2_LEN] in struct ovs_frag_data.

The SRv6, RPL, BPF and XFRM decap paths can still produce a negative
offset after this patch. Would rejecting skb_network_offset(skb) < 0 here
turn those cases into a drop instead of an out-of-bounds copy? Doing the
bound check as unsigned would have the same effect.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179643988093.2222342.18243841781566981638%40gmail.com
