Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797978165;
	b=HYOANAUHcmdZT79HHAdOzsYJ4cLujmJy2wPoSlwmZkJStJ+YVmRAQXb3HAsWMsj9iOt7
	 r4ZQqeKTmrO/kyeL2VyHXy8DveiEjMKC4Q+SiwCLJuT9JYoVmnwzLGgVaCCSopQdfPxpt
	 Btku1n9BjGWKP7j0wdlQwZA//0Rc/u7SiWcp7FdeQhNgyO1mlXhfn2yGL+YvFSXp3HdKe
	 azK0NLXT2TrOJDWyHLBc/y7IgPNSgVB+ooviiJ622u2CHJIA7Mq4sWIj3jeWooxq/hwS7
	 UiPmnUUqMS0HP1CkaGLVeeKWBG7bD0xEhhf2Jm2xi1YclvKMPMlozu/ZsAoAug4wUTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797978165;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9ug1MzCzwGug8FTFXAt8cO/LZ5L5QkYbpuPgJF89p/A=;
	b=fg97AA8Hq/ZDcwK5D0L//p7eJ2reV6IiZxvrPhCP8C3TVo2EsuQIvlUXNlh04ruH+r/4
	 w/2E8tI3wBA/Lo5n4UFAfEtdYMCZJxmkfO0BYtuB3/oDfy0ZivtiTmBBEdQTiNGTnvGI8
	 FEMHeHBJd3wPCAHm+Yl4NB+0welqJbYXZV2cD71eLUSVLKJ7dHj7mmgERnxnzpNd4+YDc
	 JcqjLV2Pu65UrN9VqWTMgCWDXE8EpmdbQR6zAfr9Au3zAr80UFJTokDeJMLZRbLRF4KFe
	 3xr2Ff/ojwBVP6QT4P6mJKI5sVqAYQeEGn3F8nntaQ1DY5TAnyGTtqgpxKKbjQLh2aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oNPvp/Ol";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A0C7606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 22:22:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oNPvp/Ol
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE45E1F000D9;
	Tue, 22 Dec 2026 22:22:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797978165;
	bh=9ug1MzCzwGug8FTFXAt8cO/LZ5L5QkYbpuPgJF89p/A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=oNPvp/OlLZjKij+HYIWlgmsDvQ1NX4cfHDmPgEFxxShXQEfPQgrvTopUlkL7MbXqz
	 jm0hcIxd0XQn12cSGgtvlNh4aZVDARc+8U+EXvE2TC4EJez4dufc+R4Vw7USbuBPTe
	 xQkytgTA3YboLfJ5TyvS9GwS3fAEhKY4OFA6VEPyHDklZk1bf+sjyucxMm32+GkwWO
	 xpjaEJmbLNCki8bh9fKQqDxV2iSeixoP27hKdwsKtliC5cqRjvYdPa9ZI8Hw5D8Iu8
	 YYTSqpYzRu4xULtnn/ZlbQenq7jtI1CInIOMob2sN45Y2IuaVJ1rnJHai2wGzHhOqN
	 ryXe9EcTLF3DQ==
Subject: Re: [PATCH net v2 2/3] net/sched: act_ct: recompute network offset
 after defragmentation
From: netdev-bot+sashiko@kernel.org
To: z2ad0nam@gmail.com
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, aconole@ovn.org, echaudron@ovn.org, i.maximets@ovn.org,
 netdev@vger.kernel.org, dev@openvswitch.org, marcelo.leitner@gmail.com,
 paulb@mellanox.com, yossiku@mellanox.com, zdi-disclosures@trendmicro.com,
 aconole@redhat.com, echaudro@redhat.com
Date: Tue, 22 Dec 2026 22:22:43 +0000
Message-ID: <179797816349.179043.16352055182935623749@kernel.org>
In-Reply-To: <20261218102225.148646-3-z2ad0nam@gmail.com>
References: <20261218102225.148646-3-z2ad0nam@gmail.com>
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

- [High] In net/sched/act_ct.c, tcf_ct_act() (lines 1048-1053) handles a
  reassembled skb by setting nh_ofs = skb->data - skb_mac_header(skb),…
- [Medium] net/sched: act_ct: stale skb->mac_len on ingress after defrag
  in tcf_ct_act()

--

net/sched: act_ct: recompute network offset after defragmentation

This patch changes tcf_ct_act() for skbs that complete a fragmented
datagram on a hook that pulled a link-layer header. In that case nh_ofs
is recomputed from the reassembled skb's mac_header, which belongs to
the first fragment, so out_push restores that header. The packet is
dropped when the reassembled skb has no MAC header.

> diff --git a/net/sched/act_ct.c b/net/sched/act_ct.c
> index 96df055d80e11..4f740be39e696 100644
> --- a/net/sched/act_ct.c
> +++ b/net/sched/act_ct.c
> @@ -1039,6 +1039,19 @@ TC_INDIRECT_SCOPE int tcf_ct_act(struct sk_buff *skb, const struct tc_action *a,
>  		goto out_frag;
>  	}
>  
> +	/* Reassembly leaves the skb with the head, headroom and link-layer
> +	 * header of the first fragment, which may have been queued on another
> +	 * hook or device. If we pulled a link-layer header, push back the one
> +	 * the reassembled skb has; if it has none, there is nothing to send
> +	 * it with.
> +	 */
> +	if (defrag && nh_ofs) {
> +		nh_ofs = skb_mac_header_was_set(skb) ?
> +			 skb->data - skb_mac_header(skb) : 0;
> +		if (nh_ofs <= 0)
> +			goto drop;
> +	}

[Severity: Medium]
What keeps skb->mac_len consistent on the ingress side? At clsact
ingress, __netif_receive_skb_core() has already reset the network
header and mac_len. That makes nh_ofs 0, so this new block is skipped
entirely.

The skb still goes through skb_morph(skb, head) in
inet_frag_reasm_prepare(), though. __skb_clone() copies mac_len along
with mac_header. If the first fragment was queued at clsact egress,
the reassembled skb carries that fragment's mac_len.

On egress, __dev_queue_xmit() calls skb_reset_mac_header() but never
skb_reset_mac_len(), so the head's mac_len need not describe its MAC
header at all. Two examples:

  - A locally generated Ethernet frame has a 14 byte MAC header with
    mac_len == 0.
  - A packet received on Ethernet and forwarded out of a tun device has
    mac_header == network_header with mac_len still 14.

The previous patch in this series restores skb->tc_at_ingress after
the morph. Later actions therefore take their ingress branch and trust
skb->mac_len:

  - tcf_vlan_act() and tcf_mpls_act() push skb->mac_len.
  - tcf_mirred_to_dev() uses it as mac_len when redirecting to egress.
  - sch_handle_ingress() does the same for TC_ACT_REDIRECT.

With mac_len == 0 and a real Ethernet header, mirred would send the
packet onto an Ethernet device without any L2 header. skb_vlan_push()
would hit its WARN_ONCE because skb->data is not at the MAC header and
drop the packet. VLAN pop and eth pop would edit the IP header instead.

With mac_len == 14 and mac_header == network_header, the same pushes
expose 14 bytes of stale headroom in front of the packet. If the head
came from a headerless device, the reassembled skb carries on through
Ethernet ingress with no MAC header. That is exactly the case this
patch drops on egress.

Setting this up needs CAP_NET_ADMIN to attach act_ct at both clsact
egress and ingress in the same netns and zone. After that, fragments
from a remote peer are enough to trigger it. The openvswitch patch that
follows does not touch act_ct, so nothing later in the series handles
this.

Should the ingress path be reconciled after defrag too? For example,
mac_len could be recomputed from the reassembled skb with
skb_reset_mac_len(). That would still leave a header built for another
device, so the packet might also need to be dropped when the head's L2
state does not match skb->dev. Or would it be better to keep fragments
seen at different hooks from completing each other at all?

[Severity: High]
Is it safe to push the first fragment's link-layer header on whatever
device the skb is leaving from? The new comment says the first fragment
may have been queued on another hook or device. The only check, though,
is that the offset is positive. Nothing compares it with skb->dev or
with the length that was pulled in the first place.

act_ct at ingress and egress, openvswitch and nf_defrag PRE_ROUTING all
use the same IP_DEFRAG_CONNTRACK_IN + zone queue, and the device is not
part of that key.

inet_frag_reasm_prepare() calls skb_morph(skb, head), so the reassembled
skb gets the head's mac_header and headroom. ip_frag_reasm() then puts
the completing fragment's device back:

net/ipv4/ip_fragment.c:ip_frag_reasm() {
    ...
	skb->dev = dev;
    ...
}

So the skb_push_rcsum(skb, nh_ofs) at out_push can expose a header that
was built for a different type of device.

Here is one example. The first fragment arrives on a GRE device that
uses ipgre_header_ops. ipgre_tunnel_init() picks these ops for
multipoint or multicast GRE. __ipgre_rcv() then does:

	if (tunnel->dev->header_ops == &ipgre_header_ops)
		skb_pop_mac_header(skb);

After that, mac_header points at the outer IPv4 header and nh_ofs is
20 + GRE hlen, which passes the nh_ofs <= 0 check.

Suppose the datagram completes at clsact egress on an Ethernet device.
The outer IP and GRE bytes then go out as the Ethernet header. Bytes
12-13, which the receiver reads as the ethertype, are the upper half of
the outer saddr. Multipoint GRE accepts any remote saddr. Could a remote
sender choose the ethertype, for example 0x8100 with a VLAN TCI taken
from the low saddr bytes, seen on the egress segment?

The reverse case also looks wrong. The head came in on Ethernet
(nh_ofs = 14) and the datagram completes at egress of a GRE device with
header_ops. ipgre_xmit() treats skb->data as the outer iphdr:

	tnl_params = (const struct iphdr *)skb->data;

	/* ip_tunnel_xmit() needs skb->data pointing to gre header. */
	skb_pull(skb, pull_len);

Wouldn't the tunnel daddr then be read from the inner IP tot_len and id
bytes, which the sender controls? And wouldn't the pull remove 10 bytes
of the inner IP header?

Even with Ethernet on both sides, the received header of the head (our
MAC as destination, the remote MAC as source, possibly with different
VLAN tags) would be sent on the egress device. In the VLAN example from
the commit message, the reassembled packet would go out with the first
fragment's untagged header instead of the tagged header the egress path
built.

The commit message says:

  "After defragmentation on a hook that pulled a link-layer header, push
  back the link-layer header the reassembled skb actually has"

As far as I can see, only the case with no MAC header at all is
rejected. That covers tun, ipip, sit and GRE without header_ops: there,
mac_header is reset to the network header, so the offset is 0.

Could the completing fragment's own L2 header be saved before defrag and
rebuilt afterwards? sch_frag.c already does this with l2_len,
l2_data[VLAN_ETH_HLEN] and skb_cow_head().

At a minimum, could the recovered header be accepted only when its
length matches what was originally pulled and it fits skb->dev (for
example dev_has_header() and the device type), with the packet dropped
otherwise?

> +
>  	err = nf_ct_skb_network_trim(skb, family);
>  	if (err)
>  		goto drop;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218102225.148646-1-z2ad0nam%40gmail.com
