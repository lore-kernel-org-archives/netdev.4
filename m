Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702690;
	b=Ky3Ku8d45vQcSGsJWcOKZ3YF9y+US0/lxmU8QPNOthUku8mZUFfjKuv21AYNH7dKjpAc
	 +HyARfIIAcvS/gCe2zJhzIsOFoldpMln77FFAD6sp1AtpA+gacsyJq8bYpzUow9X1hieT
	 y6WiYRNw7n3tSesvRfH/qhtC4AOopYGbHNOIMpTV9aZsjrKJDD3OyFFnUCPoJy5kmliK8
	 soGsJg37OpsZIBAEOS9B3IsoLYMPfZ2OhWIcapZpSMONuyAQ1UXB+gxmZ3EodWRiOJx0o
	 U2/3AL5JEEZzHP/5xGrYuCms1W0pQ6565e0ncRHoMflG3RwTeJmyUxtqbK3dhFg3b3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702690;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=fsGCY3/pg9BEc+Ew6Bs4oQie3gsEtY421/Gkz2rx8XE=;
	b=zCCkqQwSany9zxRpzQ6cXroUN0ZfWjKh1y+sth2wdtAw2KebCYp0ii9563SBbW1JQ3FO
	 /OBC1i0o1oxONXqZry5kxVPFDggF2ICLkqBmCT6mkzZRoezblT7urGvKMCVRybvHUJZjc
	 zzflQ1rWLpqn04OS4e1enDrd0si+Nnmd9mPdG5kfKiIsUp9cX3k1av9N9dMIW9nRDQ91D
	 S/PrxAv6LxQ6A8rVe258VwuDnb1alZomgb+rWLZFQ1b1hHt5VDWdRhmUMZVqweCYkDmSW
	 Pkdc9Ew7wq7eT1cUDkGETtTLTT4eTec6AeRYRiMByQWj9yvXL/rMBu8SLW/GT2kF47A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bRg3c43l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD4D2606A685
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 07:38:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bRg3c43l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 727EC1F000DA;
	Thu, 31 Dec 2026 07:38:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798702690;
	bh=fsGCY3/pg9BEc+Ew6Bs4oQie3gsEtY421/Gkz2rx8XE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bRg3c43lUVTiX+BqzgoDVjq6xDy/lmN7mG/K5EA454gpWq2LJwyMalb+DxB6dVm7E
	 jMvd5Z+GXebuGHdPqnrxRoFamOm7SU+zszldUf3LBRwToG40UN4QPW53Yl5pz52t/P
	 WOsaddp8D128Eq8Pntij7459hW5kwDKGuC3MWSvmlPbkxxYDUgeJolMY4D5gXr/rG1
	 4V8AQKG58ZxgxTZKZfq+GbIJKZhr1AZ/H/VAcSOy1G56iPXEaHR6AC+ielMWfNUH3i
	 lF8kKkeyMqHPpH68lnav+RlroN0Iw+PBlRh0LkqXFWqIaQMZFF29MFtjNMUcu5AsqO
	 99Ahj3hIw400g==
Subject: Re: [PATCH net 3/3] packet: fix VLAN TCI extraction on SOCK_DGRAM
From: netdev-bot+sashiko@kernel.org
To: willemb@google.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com
Date: Thu, 31 Dec 2026 07:38:10 +0000
Message-ID: <179870269006.2435140.7323435242189249786@kernel.org>
In-Reply-To: <20261229164035.659440-4-willemb@google.com>
References: <20261229164035.659440-4-willemb@google.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 3 (2) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] vlan_get_tci() now treats dev->type == ARPHRD_ETHER or
  ARPHRD_LOOPBACK as proof that a 14-byte Ethernet header is present.
- [Medium] The new link-type check covers only vlan_get_tci().
- [Medium] packet_recvmsg() now takes the link type from
  PACKET_SKB_CB(skb)->sa.ll.sll_hatype.
- [Medium] vlan_get_tci() returns true whenever four bytes are readable
  at MAC + ETH_HLEN.
- [Low] The commit message lists "zeroed TP_STATUS_COPY skbs" among the
  cases that misbehave because "callers unconditionally set TP_STATUS…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but the comment
  in vlan_get_tci() says SOCK_DGRAM skb data starts after the VLAN…
- [Medium] This problem wasn't introduced by this patch, but
  packet_recvmsg() overwrites sll_family and sll_protocol in…

--

packet: fix VLAN TCI extraction on SOCK_DGRAM

This commit replaces the min_header_len/hard_header_len heuristic in
vlan_get_tci() with a link type check for ARPHRD_ETHER and ARPHRD_LOOPBACK,
reading the VLAN header at offset ETH_HLEN. The helper now returns a bool so
that callers set the VLAN valid flags only on success. packet_recvmsg()
passes sll_hatype instead of looking up the device under RCU.

> The function returns zero on failure and callers unconditionally set
> TP_STATUS VLAN valid flags.
>
> As a result,

[ ... ]

> - So can non-Eth devices, truncated frames, and zeroed TP_STATUS_COPY skbs

[Severity: Low]
Is the zeroed TP_STATUS_COPY case accurate here?

For these skbs, tpacket_rcv() clears the whole sockaddr_ll, including
sll_ifindex. The old packet_recvmsg() only set the valid flags after a
successful device lookup:

	dev = dev_get_by_index_rcu(sock_net(sk), sll->sll_ifindex);
	if (dev) {

No device is registered at ifindex 0, because dev_index_reserve() treats 0 as
a request for automatic allocation and that allocation starts at 1. The
lookup would have returned NULL, and the else branch cleared tp_vlan_tci and
tp_vlan_tpid without setting any valid flags.

The new sll_hatype check gives the same result for these skbs. Could the
changelog drop this case or describe it as unchanged?

> diff --git a/net/packet/af_packet.c b/net/packet/af_packet.c
> index 22e6447980702..278e1b7fd4966 100644
> --- a/net/packet/af_packet.c
> +++ b/net/packet/af_packet.c
> @@ -547,34 +547,25 @@ static void *packet_current_frame(struct packet_sock *po,
>  	return packet_lookup_frame(po, rb, rb->head, status);
>  }
>  
> -static u16 vlan_get_tci(const struct sk_buff *skb, struct net_device *dev)
> +static bool vlan_get_tci(const struct sk_buff *skb, unsigned short type,
> +			 u16 *tci)
>  {
>  	struct vlan_hdr vhdr, *vh;
> -	unsigned int header_len;
>  
> -	if (!dev)
> -		return 0;
> +	if (type != ARPHRD_ETHER && type != ARPHRD_LOOPBACK)
> +		return false;

[Severity: High]
Is dev->type enough to show that a 14-byte Ethernet header is present?

On tun, userspace can set the type independently of the header layout. With
an IFF_TUN device that is down, ioctl(TUNSETLINK, ARPHRD_ETHER) reaches this
in drivers/net/tun.c:__tun_chr_ioctl():

	tun->dev->type = (int) arg;

Apart from addr_len, nothing else is updated. hard_header_len stays 0 and
header_ops stays &ip_tunnel_header_ops, which has no create callback.

If an AF_PACKET sender then transmits on that device with sll_protocol =
htons(ETH_P_8021Q):

packet_snd()
  dev_hard_header() returns 0, no link-layer header is added
xmit_one()
  dev_queue_xmit_nit()
    skb_reset_mac_header(), so the MAC header is the payload start
    tpacket_rcv() or packet_rcv() on a SOCK_DGRAM tap
      dev_has_header() is false, no pull, skb_mac_offset() is 0

Would vlan_get_tci() then pass the type check and return payload bytes 14-15
as the TCI, with TP_STATUS_VLAN_VALID | TP_STATUS_VLAN_TPID_VALID set?

The commit message lists headerless devices such as tun reading payload as
TCI among the cases being fixed. In this configuration the read seems to move
from payload offset 0 to offset 14.

Could the check also establish that a link-layer header exists, for example
with dev_has_header() where the device is available, or by validating the
EtherType in the MAC header?

>  
>  	/* In the SOCK_DGRAM scenario, skb data starts at the network
>  	 * protocol, which is after the VLAN headers. The outer VLAN
> -	 * header is at the hard_header_len offset in non-variable
> -	 * length link layer headers. If it's a VLAN device, the
> -	 * min_header_len should be used to exclude the VLAN header
> -	 * size.
> +	 * header is at the ETH_HLEN offset from the MAC header.
>  	 */

[Severity: Medium]
This is a pre-existing issue, but does the statement that skb data starts
after the VLAN headers hold for ARPHRD_LOOPBACK, which the check above
accepts?

packet_parse_headers() in net/packet/af_packet.c moves the network header
past VLAN tags only for ARPHRD_ETHER:

	if (likely(skb->dev->type == ARPHRD_ETHER) &&
	    eth_type_vlan(skb->protocol) &&
	    vlan_get_protocol_and_depth(skb, skb->protocol, &depth) != 0)
		skb_set_network_header(skb, depth);

When a VLAN-tagged frame is sent with SOCK_RAW on lo, the network header
stays at MAC + 14. An outgoing SOCK_DGRAM tap then does:

	skb_pull(skb, skb_network_offset(skb));

This removes only 14 bytes, so the data starts at the 4-byte VLAN header.

The tap still gets a valid TCI, and sll_protocol holds the inner protocol.
Can userspace be told that the payload is IPv4, for example, while it begins
with VLAN header bytes?

> -	if (dev->min_header_len == dev->hard_header_len)
> -		header_len = dev->hard_header_len;
> -	else if (is_vlan_dev(dev))
> -		header_len = dev->min_header_len;
> -	else
> -		return 0;
> -
> -	vh = skb_header_pointer(skb, skb_mac_offset(skb) + header_len,
> +	vh = skb_header_pointer(skb, skb_mac_offset(skb) + ETH_HLEN,
>  				sizeof(vhdr), &vhdr);
>  	if (unlikely(!vh))
> -		return 0;
> +		return false;
>  
> -	return ntohs(vh->h_vlan_TCI);
> +	*tci = ntohs(vh->h_vlan_TCI);
> +	return true;

[Severity: Medium]
Should vlan_get_tci() check the EtherType in the MAC header before returning
true?

It currently succeeds whenever four bytes are readable at MAC + ETH_HLEN. The
callers, prb_fill_vlan_info(), tpacket_rcv() and packet_recvmsg(), use
skb->protocol both to decide that a tag exists and to report the TPID.

On the AF_PACKET transmit path that value comes from the sender. packet_snd()
does:

	skb->protocol = proto;

packet_parse_headers() derives the protocol from the frame only when
skb->protocol is 0, so a mismatch persists until the taps run.

Two cases look affected:

(a) A SOCK_RAW sender supplies sll_protocol = htons(ETH_P_8021Q) with an
untagged Ethernet frame. A SOCK_DGRAM tap on that device would report the
first two network header bytes, 0x4500 for a typical IPv4 header, as a valid
TCI.

(b) An ETH_P_8021Q datagram is sent through an 802.1AD VLAN device with
REORDER_HDR disabled. vlan_dev_hard_header() sets skb->protocol to
vlan->vlan_proto, but packet_snd() then overwrites it. The tap would report
the outer 802.1AD TCI with TPID 0x8100 instead of 0x88a8.

In both cases TP_STATUS_VLAN_VALID and TP_STATUS_VLAN_TPID_VALID are set. The
mismatch was possible before this patch, but the new return value now gates
those flags.

__vlan_get_tag() in include/linux/if_vlan.h already has this check:

	if (!eth_type_vlan(veth->h_vlan_proto))
		return -ENODATA;

Could vlan_get_tci() do the same, and also return the TPID it read from the
frame?

>  }
>  
>  static __be16 vlan_get_protocol_dgram(const struct sk_buff *skb)

[Severity: Medium]
Does vlan_get_protocol_dgram() need the same link type check?

It still parses an in-band VLAN header based only on skb->protocol:

	if (unlikely(eth_type_vlan(proto)))
		proto = vlan_get_protocol_offset_inline(skb, proto,
							skb_mac_offset(skb),
							NULL);

tpacket_rcv() and packet_recvmsg() call it for the same SOCK_DGRAM packets to
fill sll_protocol.

On a headerless device such as tun (ARPHRD_NONE), take a packet transmitted
with skb->protocol = htons(ETH_P_8021Q). mac_len is 0, so
__vlan_get_protocol_offset() uses:

	vlan_depth = ETH_HLEN;

sll_protocol is then read from payload bytes 16-17, or is 0 if the payload is
too short.

That parse predates this patch, but the two helpers now disagree. The VLAN
metadata reports no tag and tp_vlan_tpid = 0, while sll_protocol comes from a
VLAN header that does not exist.

Previously tp_vlan_tpid at least carried the real skb->protocol. Is the
original EtherType now lost to userspace in this case?

Could vlan_get_protocol_dgram() fall back to skb->protocol when the link type
rules out an in-band header?

[ ... ]

> @@ -3617,7 +3615,9 @@ static int packet_recvmsg(struct socket *sock, struct msghdr *msg, size_t len,
>  	}
>  
>  	if (packet_sock_flag(pkt_sk(sk), PACKET_SOCK_AUXDATA)) {
> +		const struct sockaddr_ll *sll = &PACKET_SKB_CB(skb)->sa.ll;
>  		struct tpacket_auxdata aux;
> +		u16 tci;
>  
>  		aux.tp_status = TP_STATUS_USER;
>  		if (skb->ip_summed == CHECKSUM_PARTIAL)

[Severity: Medium]
This is a pre-existing issue, but can aux.tp_len be wrong after a MSG_PEEK
read?

In struct packet_skb_cb, sa.origlen shares storage with sll_family and
sll_protocol. Earlier in packet_recvmsg() in net/packet/af_packet.c:

	origlen = PACKET_SKB_CB(skb)->sa.origlen;
	sll->sll_family = AF_PACKET;
	sll->sll_protocol = (sock->type == SOCK_DGRAM) ?
		vlan_get_protocol_dgram(skb) : skb->protocol;

With MSG_PEEK, __skb_try_recv_from_queue() only takes a reference and leaves
the same skb on the receive queue:

	refcount_inc(&skb->users);

The first reader therefore overwrites origlen. The next recvmsg() on that skb
would report a tp_len made up of AF_PACKET and the protocol value:

	aux.tp_len = origlen;

A plain peek followed by a read with PACKET_AUXDATA enabled looks sufficient,
with no race needed. The sll_hatype field that this patch now reads is outside
the shared bytes and is not affected.

> @@ -3636,21 +3636,12 @@ static int packet_recvmsg(struct socket *sock, struct msghdr *msg, size_t len,
>  			aux.tp_vlan_tci = skb_vlan_tag_get(skb);
>  			aux.tp_vlan_tpid = ntohs(skb->vlan_proto);
>  			aux.tp_status |= TP_STATUS_VLAN_VALID | TP_STATUS_VLAN_TPID_VALID;

[ ... ]

> +		} else if (unlikely(sock->type == SOCK_DGRAM &&
> +				    eth_type_vlan(skb->protocol) &&
> +				    vlan_get_tci(skb, sll->sll_hatype, &tci))) {

[Severity: Medium]
Is sll_hatype populated for TP_STATUS_COPY skbs?

packet_rcv() sets it from dev->type, but for copy_skb, tpacket_rcv() only
clears the structure and never fills it in:

	memset(&PACKET_SKB_CB(copy_skb)->sa.ll, 0,
	       sizeof(PACKET_SKB_CB(copy_skb)->sa.ll));

So this becomes vlan_get_tci(skb, 0, &tci), which always returns false, even
on ordinary Ethernet devices.

Consider an oversized frame with an in-band tag on a TPACKET_V2 SOCK_DGRAM
socket with PACKET_COPY_THRESH set. tpacket_rcv() passes dev->type, so the
ring header has the TCI, the TPID and both valid flags. PACKET_AUXDATA from
recvmsg() for the full copy of the same frame reports no VLAN tag.

The previous code also reported no VLAN here, because the ifindex 0 lookup
failed, so this isn't new behavior. However, the commit message lists these
skbs as an affected case, and the patch makes sll_hatype the new input.

Would setting sll_hatype = dev->type on copy_skb after the memset make the
two paths agree?

> +			aux.tp_vlan_tci = tci;
> +			aux.tp_vlan_tpid = ntohs(skb->protocol);
> +			aux.tp_status |= TP_STATUS_VLAN_VALID | TP_STATUS_VLAN_TPID_VALID;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229164035.659440-1-willemb%40google.com
