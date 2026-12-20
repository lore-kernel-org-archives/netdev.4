Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727347;
	b=Jsjhm36I5heTDUUmKEIllpxblN4qBxg8+uZXA7EgvYlLThuQJn6Meuc21ObOjFk0CgEQ
	 j2bfiUQFILrDah+OWUSJ6gag0AxNmU51YL9QCQx0gK463gveMYjj1subDiUIGL3PNCKaf
	 TNMmd6+nbv53RdxfEe9P4nr0bKgwctlGa8+MMm2LxelmdD2g4n2BURyQY0ATZo+8j3tqe
	 LGg3uO31ODgxYZZarBBE+KeMqux7DmfJiQ1PiNpcs8UTj5z9BTnHr42DnQ38dW8N0b4HW
	 uUtKwEsZwvWRAHzLI9QLDHhwXWOwgcemxKBkTTWT1MD+DL7q3clIKiwp8k7cnZKLnow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727347;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ucGudrUt412MisiQfsgu4KNYhWLXjZoM1h8guUtfnoI=;
	b=ItWUFS1w/3R5127dWTJn38DU8lsjdzLOfJit0OlIyiEf5kqetIPAqgfNUE1ZbDNmK8Gq
	 TK84rfcB7v/HRQFFD1PP9MVhRb3+ZTgtK26PHgu7muznEeH9PgqKpEJbJsOt12dTYjosI
	 H5bV9kwEMyjwTr3l+sKB1nBQeB0IjoZWyPoceRaTwZS3/MCIyluEeL8hr9WBd562DdM16
	 54r2WJjcFlVEsM8UuGtt9OTr+cQ9l+ctU0OrzE6xcPGFPQ/vQI32gpnHoL6deP/q5R4+6
	 PRF8QWlJGF0FL9wk/tc3ptxC9BfrOg/RVTP2OY7S75qQ9tkyKS8UOLensnPeMMEp1yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ewo7vawe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89899606A333
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:42:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ewo7vawe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A0811F000D9;
	Sun, 20 Dec 2026 00:42:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727347;
	bh=ucGudrUt412MisiQfsgu4KNYhWLXjZoM1h8guUtfnoI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Ewo7vawePborxIchMkBxqA21XahG8CVKE0puayHpamEOPh6bVixsysz0wyonnOwJ/
	 bHIhDH9SoukpDSy8D2teBWCg7A0CA8CmVfhhFRMBvgquRHxVZ0afZ5c4VMYMB8KFPx
	 AQIgPw7FhkFaX1MAHsKL+f6sMCbZyz633KvVBnlKtkBW/dCwWi4KnzWZAXPKGExVlA
	 7wmjwzyUPln+sR3Fd5q2fnpTwJEx4nHQIhAvBRLeLYzaYT3IYzVf+EH19CUaV76RS8
	 WGqmMnrm4OoXFVmgjaUx414c6WpWnH2Zl8tWozv05ICqsizPu0RCMIYwywBsqISIVX
	 nJPz/bFsis7xA==
Subject:
 Re: [PATCH net-next v16 3/8] hsr: Add a magic header for sending PTP packets
From: netdev-bot+sashiko@kernel.org
To: bigeasy@linutronix.de
Cc: netdev@vger.kernel.org, j-rameshbabu@ti.com, andrew+netdev@lunn.ch,
 danishanwar@ti.com, d-qiu@ti.com, davem@davemloft.net, fmaurer@redhat.com,
 kuba@kernel.org, neelima@ti.com, pabeni@redhat.com, praneeth@ti.com,
 pratheesh@ti.com, richardcochran@gmail.com, horms@kernel.org, vigneshr@ti.com,
 willemdebruijn.kernel@gmail.com, daniel.machon@microchip.com,
 edumazet@kernel.org
Date: Sun, 20 Dec 2026 00:42:25 +0000
Message-ID: <179772734575.3147.14097457197345857500@kernel.org>
In-Reply-To: <20261216-hsr_ptp-v16-3-4e49015e0e14@linutronix.de>
References: <20261216-hsr_ptp-v16-3-4e49015e0e14@linutronix.de>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] hsr_ptp_parse_header() (net/hsr/hsr_device.c) fails every
  ETH_P_1588 frame on a PRP device before it reads the inline header:…
- [Medium] hsr: hsr_ptp_parse_header() sets transport_header before
  network_header
- [Medium] hsr: hsr_ptp_parse_header() skips inner protocol and VLAN
  header validation
- [Low] The new UAPI ties the 'mandatory' inline header to skb->protocol
  metadata, not to the frame contents, and several preconditions are not…

--

hsr: Add a magic header for sending PTP packets

This commit adds struct hsr_inline_header in a new UAPI header. The header
must be prepended to ETH_P_1588 frames sent through an HSR master device.
It selects the egress port and says whether an HSR header is already
present. hsr_dev_xmit() parses and strips it, drops PTP frames that lack
it, and passes the parsed values to hsr_forward_skb().

> diff --git a/net/hsr/hsr_device.c b/net/hsr/hsr_device.c
> index 59df647d2fd45..215f986713305 100644
> --- a/net/hsr/hsr_device.c
> +++ b/net/hsr/hsr_device.c

[ ... ]

> @@ -221,26 +223,96 @@ static netdev_features_t hsr_fix_features(struct net_device *dev,
>  	return hsr_features_recompute(hsr, features);
>  }
>  
> +static int hsr_ptp_parse_header(struct hsr_priv *hsr, struct sk_buff *skb,
> +				bool *has_hsr_header,
> +				enum hsr_port_type *req_tx_port)
> +{

[ ... ]

> +	if (hsr->prot_version == PRP_V1)
> +		return -EINVAL;

[Severity: Medium]
Does this silently drop every L2 PTP frame sent through a PRP device?

HSR and PRP masters share hsr_dev_xmit(). It calls this parser whenever
skb->protocol == htons(ETH_P_1588). This check fails before the inline
header is read, so a frame with a correct struct hsr_inline_header is
dropped too. hsr_dev_xmit() then bumps tx_dropped, frees the skb and
returns NETDEV_TX_OK, so sendmsg() still reports success.

After the earlier "hsr: Add header_ops::parse_protocol" commit, an
AF_PACKET SOCK_RAW socket bound to ETH_P_ALL or 0 gets skb->protocol from
the frame's EtherType. linuxptp uses sockets like this:

packet_snd()
  packet_parse_headers()
    dev_parse_header_protocol()   /* skb->protocol = ETH_P_1588 */
...
hsr_dev_xmit()
  hsr_ptp_parse_header()          /* -EINVAL for PRP_V1 */
  goto drop;

Before this series, these frames were sent on both LANs with an RCT
appended.

The commit message only talks about HSR. It says the header is "expected
and mandatory if the ether type is ETH_P_1588". The kernel-doc in
include/uapi/linux/hsr_ptp.h does not say PRP is excluded.

The intent only appears later in the series, in the commit message of
"hsr: Assign a socket for cloned skbs" ("PTP-PRP packets ... can be sent
directly from userland skipping the stack"). This early return is still
there at the end of the series.

Should the UAPI header and commit message say that PRP is not supported?
Alternatively, could PRP PTP frames keep their previous behaviour instead
of being dropped?

> +	if (skb_is_gso(skb))
> +		return -EINVAL;
> +	if (skb->ip_summed == CHECKSUM_PARTIAL)
> +		return -EINVAL;
> +	if (!skb->sk)
> +		return -EINVAL;

[ ... ]

>  static netdev_tx_t hsr_dev_xmit(struct sk_buff *skb, struct net_device *dev)
>  {

[ ... ]

> +	if (!master)
> +		goto drop;
> +
> +	skb->dev = master->dev;
> +	if (skb->protocol == htons(ETH_P_1588) &&
> +	    hsr_ptp_parse_header(hsr, skb, &has_hsr_header, &req_tx_port))
> +		goto drop;

[Severity: Low]
Is skb->protocol a reliable way to detect the inline header? The UAPI
treats magic and eth_type as fixed in-band identifiers. Here, though, the
parser only runs when the skb metadata says ETH_P_1588.

AF_PACKET only takes skb->protocol from the EtherType when the protocol is
0 or ETH_P_ALL. A sender that binds to another protocol skips the parser,
for example ETH_P_HSR for a pre-tagged frame. Its inline header bytes are
then forwarded as if they were the Ethernet header.

hsr_dev_setup() also advertises NETIF_F_HW_VLAN_CTAG_TX. A PTP frame from
a VLAN upper such as hsr0.N arrives here with the tag in metadata.
vlan_parse_protocol() has set skb->protocol to ETH_P_1588, so the inline
header is required.

With txvlan off, validate_xmit_vlan() pushes the tag inline and
skb->protocol becomes ETH_P_8021Q. The same frame then takes the old path
unchanged. Should whether the header is mandatory depend on the VLAN
offload setting?

The GSO, CHECKSUM_PARTIAL and !skb->sk checks in hsr_ptp_parse_header()
also drop PTP skbs silently:

- skbs without a socket, such as bridged or tc-redirected traffic
- GSO skbs
- CHECKSUM_PARTIAL skbs, which are possible with PACKET_VNET_HDR

The commit message's "PTP packets missing this information will be
dropped" partly covers the forwarded-frame case. Neither these
preconditions nor the skb->protocol-based detection is described in
include/uapi/linux/hsr_ptp.h. Each rejection happens in ndo_start_xmit and
only increments tx_dropped, so userspace gets no error back. The detection
logic and the documentation are unchanged at the end of the series.

Could the kernel-doc spell out these requirements, or could detection rely
on the in-band magic instead of skb->protocol?

[ ... ]

> @@ -221,26 +223,96 @@ static netdev_features_t hsr_fix_features(struct net_device *dev,
>  	return hsr_features_recompute(hsr, features);
>  }
>  
> +static int hsr_ptp_parse_header(struct hsr_priv *hsr, struct sk_buff *skb,
> +				bool *has_hsr_header,
> +				enum hsr_port_type *req_tx_port)
> +{
> +	struct hsr_inline_header *hsr_inline_hdr;
> +	struct ethhdr *eth_hdr;
> +	unsigned int hdr_len;
> +
> +	BUILD_BUG_ON(sizeof(struct hsr_inline_header) != sizeof(struct ethhdr));
> +	BUILD_BUG_ON(HSR_PT_SLAVE_A != HSR_INLINE_HDR_PORT_A);
> +	BUILD_BUG_ON(HSR_PT_SLAVE_B != HSR_INLINE_HDR_PORT_B);
> +
> +	if (hsr->prot_version == PRP_V1)
> +		return -EINVAL;
> +	if (skb_is_gso(skb))
> +		return -EINVAL;
> +	if (skb->ip_summed == CHECKSUM_PARTIAL)
> +		return -EINVAL;
> +	if (!skb->sk)
> +		return -EINVAL;
> +
> +	skb_reset_mac_header(skb);
> +
> +	/* need to access the magic header */
> +	if (!pskb_may_pull(skb, sizeof(struct hsr_inline_header)))
> +		return -EINVAL;
> +
> +	hsr_inline_hdr = (struct hsr_inline_header *)skb_mac_header(skb);
> +	if (hsr_inline_hdr->magic != htonl(HSR_INLINE_HDR))
> +		return -EINVAL;
> +	if (hsr_inline_hdr->eth_type != htons(ETH_P_1588))
> +		return -EINVAL;
> +	if (hsr_inline_hdr->__pad0 != 0 || hsr_inline_hdr->__pad1 != 0)
> +		return -EINVAL;
> +	if (hsr_inline_hdr->has_hsr_header > 1)
> +		return -EINVAL;
> +
> +	*has_hsr_header = hsr_inline_hdr->has_hsr_header;
> +	*req_tx_port = hsr_inline_hdr->req_tx_port;
> +	if (*req_tx_port != HSR_PT_SLAVE_A && *req_tx_port != HSR_PT_SLAVE_B)
> +		return -EINVAL;
> +
> +	hdr_len = ETH_HLEN;
> +	if (*has_hsr_header)
> +		hdr_len += HSR_HLEN;

[Severity: Medium]
hdr_len is derived only from has_hsr_header, and skb->protocol is
copied from eth_hdr->h_proto without checking that the two agree.
Nothing here checks that the inner EtherType is ETH_P_HSR when
has_hsr_header is set. Nothing accounts for an 802.1Q tag, and
nothing checks that the encapsulated frame is PTP at all.

Take a 34 byte AF_PACKET frame with has_hsr_header = 1,
h_proto = ETH_P_8021Q and an encapsulated ETH_P_HSR. It leaves a
20 byte skb with mac_len = 20.

fill_frame_info() sets is_vlan, pulls only 18 bytes and hands
ETH_P_HSR to hsr_fill_frame_info(). The mac_len check there compares
against sizeof(struct hsr_ethhdr), not sizeof(struct hsr_vlan_ethhdr),
so the skb is accepted as skb_hsr. hsr_get_skb_sequence_nr() and
hsr_create_tagged_frame() then treat VLAN bytes as the HSR tag.

On a RedBox, forwarding to HSR_PT_INTERLINK then goes through
create_stripped_skb_hsr():

create_stripped_skb_hsr()
  skb_pull(skb_in, HSR_HLEN)     /* 14 bytes left */
  __pskb_copy()                  /* 14 byte copy */
  memcpy(dst, src, copylen)      /* 2 * ETH_ALEN + VLAN_HLEN = 16 */

That writes two attacker controlled bytes past skb->tail. When
tail == end, they land in skb_shinfo(skb)->flags and meta_len. If
SKBFL_ZEROCOPY_ENABLE gets set that way, skb_release_data()
dereferences an uninitialized destructor_arg. A user with only a user
and net namespace can set up such a RedBox.

"hsr: Use the port and header information in hsr_forward_skb()"
later stops has_hsr_header frames from reaching
create_stripped_skb_hsr(). The overflow therefore only exists until
that patch, but it is a trap for anyone bisecting through this range.

The other problems are still there at the end of the series:

- has_hsr_header = 1 with a non-HSR inner EtherType puts
  network_header and mac_len 6 bytes into the payload. The frame then
  goes onto the ring untagged, skipping HSR tagging and the MAC
  substitution.
- has_hsr_header = 1 with a VLAN tagged HSR frame linearizes only 20
  bytes rather than sizeof(struct hsr_vlan_ethhdr). It also places
  network_header in the middle of the HSR tag.
- has_hsr_header = 0 with ETH_P_8021Q leaves network_header pointing
  at the VLAN header.
- Neither case checks that the payload is ETH_P_1588. IPv4, IPv6, ARP
  or even supervision frames can use this single-port, no-tag path.

Should hsr_ptp_parse_header() check h_proto against the expected
value? When has_hsr_header is set, should it also check
hsr_tag.encap_proto, and either handle or reject VLAN tags? Or is the
plan to rely on hsr_forward_skb() for this?

> +
> +	/* Ensure the real header after the stripped one can be
> +	 * accessed
> +	 */
> +	if (!pskb_may_pull(skb, sizeof(struct hsr_inline_header) +
> +			   hdr_len))
> +		return -EINVAL;
> +
> +	eth_hdr = skb_pull_rcsum(skb, sizeof(struct hsr_inline_header));
> +	skb_reset_mac_header(skb);
> +	skb_set_network_header(skb, hdr_len);
> +	skb_reset_transport_header(skb);
> +	skb->protocol = eth_hdr->h_proto;
> +	return 0;
> +}
> +
>  static netdev_tx_t hsr_dev_xmit(struct sk_buff *skb, struct net_device *dev)
>  {
> +	enum hsr_port_type req_tx_port = HSR_PT_NONE;
>  	struct hsr_priv *hsr = netdev_priv(dev);
> +	bool has_hsr_header = false;
>  	struct hsr_port *master;
>  
>  	rcu_read_lock();
>  	master = hsr_port_get_hsr(hsr, HSR_PT_MASTER);
> -	if (master) {
> -		skb->dev = master->dev;
> -		skb_reset_mac_header(skb);
> -		skb_reset_mac_len(skb);
> -		spin_lock_bh(&hsr->seqnr_lock);
> -		hsr_forward_skb(skb, master);
> -		spin_unlock_bh(&hsr->seqnr_lock);
> -	} else {
> -		dev_core_stats_tx_dropped_inc(dev);
> -		dev_kfree_skb_any(skb);
> -	}
> +	if (!master)
> +		goto drop;
> +
> +	skb->dev = master->dev;
> +	if (skb->protocol == htons(ETH_P_1588) &&
> +	    hsr_ptp_parse_header(hsr, skb, &has_hsr_header, &req_tx_port))
> +		goto drop;
> +
> +	skb_reset_mac_header(skb);
> +	skb_reset_mac_len(skb);
> +	spin_lock_bh(&hsr->seqnr_lock);
> +	hsr_forward_skb(skb, master, req_tx_port, has_hsr_header);
> +	spin_unlock_bh(&hsr->seqnr_lock);
>  	rcu_read_unlock();
>  
> +	return NETDEV_TX_OK;
> +drop:
> +	rcu_read_unlock();
> +	dev_core_stats_tx_dropped_inc(dev);
> +	dev_kfree_skb_any(skb);
>  	return NETDEV_TX_OK;
>  }
>  

[Severity: Medium]
After skb_pull_rcsum(), this resets the mac header and puts the
network header hdr_len bytes after it. It then calls
skb_reset_transport_header(), which sets transport_header to
skb->data. That is the same offset as mac_header, so transport_header
ends up 14 or 20 bytes before network_header.

skb_transport_header_was_set() is now true for every frame that went
through this parser. skb_network_header_len() computes
transport_header - network_header as a u32 and wraps to 0xfffffff2
or 0xffffffec. Pushing HSR_HLEN later in hsr_create_tagged_frame()
does not repair the ordering.

The inner EtherType is copied into skb->protocol unchecked, so it
can be ETH_P_IP or ETH_P_IPV6. Slave drivers that inspect the
transport header on transmit then misbehave. One example is
efx_ptp_is_ptp_tx() in drivers/net/ethernet/sfc/ptp.c:

efx_ptp_is_ptp_tx()
  skb_transport_header_was_set(skb)                    /* true */
  skb_network_header_len(skb) >= sizeof(struct iphdr)  /* wraps */
  ip_hdr(skb)->protocol              /* may be past skb_headlen() */
  udp_hdr(skb)->dest                 /* reads dest MAC bytes */

Only hdr_len bytes past the inline header were linearized. On a
non-linear skb the ip_hdr() read can therefore go beyond the linear
area. In the core, skb_has_ipv6_extension_hdr() can also report
extension headers for ETH_P_IPV6 frames that have none.

Reaching sfc needs CAP_NET_RAW in the namespace that owns the
physical HSR interface. The inverted offsets, however, are produced
for every frame that carries an inline header. hsr_device.c is not
touched again later in the series, so this is still present at the
end.

Was skb_reset_transport_header() intended here? Two options would
keep the offsets ordered: leave the transport header unset, or set it
with skb_set_transport_header(skb, hdr_len) to match the network
header.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216-hsr_ptp-v16-0-4e49015e0e14%40linutronix.de
