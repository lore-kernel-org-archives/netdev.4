Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777443;
	b=KfDBRFnd+MCA50zHIfJMmOmkkeLtcbRmY+OsJPioBtQUF8BBHUXTFT/kHoL5gtCq5NKe
	 iF/3aFR1ldM8N7oJsYFSsF67OznJlu5WLzZ4kVSlE2Z9aQhTpnsgdgiHJen/rPewSXYQG
	 Ympli2RvpsdsEsq5oxjgraF9uchFeJB/aBe2wm+MFuVRxGeCypxjb5hHO0WilkFGV47Hx
	 xatYCIy6bHxwiBVIvW/Yv6ocFyZ+lsvQqYW0aCg2Kjy9iwZ8jgAl/bQM3NMN3CE8nebKi
	 Auy0nyU2gOEgANwuuIgYIpmpoy+PqjJ8mOe41+TFqSo8yirWVGsL2xdDqSTVeUj0DBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777443;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=JnN/Yz7Q91WwwNU3vMJcga3EeC0hEd+aTRvLBnq+lUw=;
	b=2+CZLnfDMsLiFORjxVZcnhKnP7W0arkPnH1Rj+rn7qhRqN6vNEAN0N9F8oHn5TFM0YCv
	 +/rvbHfZwhchBxudh//Qvv7BX2kOFqAm2g/cesoIK92CS+Q7AsfneYKMc8JPp6Qr8Xp0r
	 /sR3SoIRernblanJxfQgDjEAFORbK14kvwVwuNNCq5rcJhuKenDZiiL+z+fvA4JEs7+Wm
	 oa4mgJag3sbPOFyPQIPP0nGRbOLo6CSmLbHNpbBN16npyyd1lI080WGvuNrESyZrLN2ex
	 +//YAJhWS6x8sAVqAEd3SGUhyD/e4Vhjz0ArAnVa389nXX+iowtfqjI18MaWni491SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eFR/V0To";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EEDD606A68D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 00:50:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eFR/V0To
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2558A1F00A10;
	Wed,  9 Dec 2026 00:50:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796777442;
	bh=JnN/Yz7Q91WwwNU3vMJcga3EeC0hEd+aTRvLBnq+lUw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eFR/V0To7DfJtbQhNh4/5ZYtGrVnu4+4Nf1vIUAqNagVgA3B2sl57U/Yh4qO3sgez
	 ncad3RVgNS+24Qv9TrQoJYHFrUOZAeon5vDUeqGpfpq1YpuixkVNv4Pojm8rCoMwPd
	 qVy2EqkGBacgu+U57QQsNP2GTdz+50J+xFwP6gfH96gIIBn9SVujqk+Fou3xweq1Ot
	 kA2fH0ZZGbC1F8ebc62qcWZgjHX0frfj4k5G0Gmu0UqxX6oz3idHHBXtcF7ouP5u5f
	 kdAU4ESTVY1HIeq5SkJ/ZNso24AyGMU8Fcr40RD1e9+dZf6MF7NwDMt0nHTo/abU4h
	 7CuU9Rb9ht44A==
Subject: Re: [PATCH net v2] macvlan: reset conntrack on broadcast delivery
From: netdev-bot+sashiko@kernel.org
To: kyuwon.cho@skku.edu
Cc: kuba@kernel.org, pabeni@redhat.com, edumazet@kernel.org,
 davem@davemloft.net, andrew+netdev@lunn.ch, pablo@netfilter.org, fw@strlen.de,
 jiri@resnulli.us, marcelo.leitner@gmail.com, yossiku@mellanox.com,
 paulb@mellanox.com, juanagusnicco@gmail.com, netdev@vger.kernel.org
Date: Wed, 09 Dec 2026 00:50:41 +0000
Message-ID: <179677744165.3148.3575948125870750007@kernel.org>
In-Reply-To: <179650126445.3819839.1650251654907234826@skku.edu>
References: <179650126445.3819839.1650251654907234826@skku.edu>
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

Critical: 0 · High: 1 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.
- [Medium] macvlan: nf_reset_ct() in macvlan_broadcast_one() breaks
  br_netfilter

--

macvlan: reset conntrack on broadcast delivery

This patch adds nf_reset_ct() to the non-local path of
macvlan_broadcast_one(). Broadcast and multicast skbs delivered to a
macvlan device then no longer share an unconfirmed tc act_ct conntrack
entry with other deliveries. The bridge-mode transmit path already scrubs
the skb through __dev_forward_skb().

> diff --git a/drivers/net/macvlan.c b/drivers/net/macvlan.c
> index 4f8416bb5169b..237744d6bfc2d 100644
> --- a/drivers/net/macvlan.c
> +++ b/drivers/net/macvlan.c
> @@ -237,6 +237,7 @@ static int macvlan_broadcast_one(struct sk_buff *skb,
>  	if (local)
>  		return __dev_forward_skb(dev, skb);
>  
> +	nf_reset_ct(skb);
>  	skb->dev = dev;
>  	if (ether_addr_equal_64bits(eth->h_dest, dev->broadcast))
>  		skb->pkt_type = PACKET_BROADCAST;

[Severity: Medium]
Does this break conntrack for macvlan devices stacked on a bridge with
br_netfilter enabled?

nf_reset_ct() clears skb->_nfct here unconditionally, including for
entries that are already confirmed, but it leaves the SKB_EXT_BRIDGE_NF
extension attached. The local path avoids this because
__dev_forward_skb() goes through skb_scrub_packet(), which also calls
skb_ext_scrub().

Take a broadcast or multicast IPv4/IPv6 frame arriving on a port of br0.
br_nf_pre_routing() allocates the nf_bridge_info and runs
NF_INET_PRE_ROUTING, which attaches a ct. br_nf_pre_routing_finish()
then clears nf_bridge->in_prerouting. br_nf_local_in() confirms the ct,
and the skb is handed up to br0, where macvlan_handle_frame() picks it
up.

Before this patch the macvlan skb kept that confirmed ct. With it, the
ct is dropped. The skb then reaches ip_rcv() or ipv6_rcv() on the
macvlan device, and ip_sabotage_in() runs at NF_IP_PRI_FIRST. It sees
nf_bridge->sabotage_in_done == 0 and in_prerouting == 0, so it sets
sabotage_in_done, calls state->okfn() directly and returns NF_STOLEN.

nf_conntrack_in() never runs, so the packet reaches NF_INET_LOCAL_IN
and NF_INET_FORWARD with no ct at all. ct state rules on the macvlan
device see it as untracked, which silently breaks stateful firewalling
on macvlan-over-bridge setups.

This looks reachable in a few ways:

- the src vlan branch in macvlan_handle_frame() that calls
  macvlan_broadcast_one(skb, vlan, eth, 0) and then __netif_rx(skb)
  returns RX_HANDLER_CONSUMED, so br0 never runs ip_rcv() and the
  macvlan delivery always sees sabotage_in_done == 0
- for IPv6 multicast when br0 has disable_ipv6 set, ip6_rcv_core()
  drops br0's copy before NF_INET_PRE_ROUTING
- for clones queued by macvlan_broadcast_enqueue(), the nf_bridge_info
  is shared with br0's skb, so the result depends on whether
  macvlan_process_broadcast() reaches ip_sabotage_in() before br0 does

The commit message only talks about unconfirmed entries attached by tc
act_ct. Should the reset be limited to unconfirmed entries? Or should
the bridge extension be dropped as well, for example with
skb_ext_del(skb, SKB_EXT_BRIDGE_NF), so the macvlan device runs
conntrack again the way the __dev_forward_skb() path does?

[Severity: High]
Does the source-mode delivery path still share the conntrack entry?

macvlan_forward_source_one() in drivers/net/macvlan.c clones the skb and
queues the clone without resetting conntrack:

drivers/net/macvlan.c:macvlan_forward_source_one() {
    ...
	nskb = skb_clone(skb, GFP_ATOMIC);
	if (!nskb)
		return;
    ...
	ret = __netif_rx(nskb);
    ...
}

skb_clone()->__copy_skb_header()->__nf_copy() copies _nfct and takes a
reference. Each clone therefore holds the same unconfirmed act_ct entry
as the original.

macvlan_handle_frame() calls macvlan_forward_source() before any of the
macvlan_broadcast_one() calls. It does this on both the multicast branch
and the unicast branch:

	if (macvlan_forward_source(skb, port, eth->h_source)) {
		kfree_skb(skb);
		return RX_HANDLER_CONSUMED;
	}

If no NODST vlan matches, the original skb keeps the same ct and goes on
to one of these:

- back up the lower device via RX_HANDLER_PASS
- the matched src vlan
- on the unicast branch, the target macvlan via RX_HANDLER_ANOTHER

If several MACVLAN_MODE_SOURCE vlans match the same h_source, their
clones also share the ct with each other.

Is the race in the commit message ("Concurrent netfilter processing may
then reallocate or free conntrack extensions while another skb accesses
them") still reachable this way? For example, nf_ct_ext_add() could
reallocate ct->ext while a queued source-mode clone reads it.

The commit message says:

    Reset conntrack state on every non-local broadcast delivery before
    passing the skb to the macvlan device.

Broadcast and multicast frames delivered to source-mode vlans fit that
description, but this patch does not cover them.

The companion source-mode fix is referenced only below the --- line, as
"Juan's source-mode v2". That text is dropped when the patch is applied.
A stable backport driven by the Fixes: tag could then pick up only this
half of the fix.

Also, "The source-MAC receive path" in the commit message means the
macvlan_hash_lookup(port, eth->h_source) branch. Readers can easily
confuse it with MACVLAN_MODE_SOURCE, which is the path left unfixed.

Should this patch also call nf_reset_ct(nskb) in
macvlan_forward_source_one() before __netif_rx(), or be merged together
with the source-mode change?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179650126445.3819839.1650251654907234826%40skku.edu
