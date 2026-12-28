Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461132;
	b=Wf+BNpJS0x4OsMSo7BQZIwYIE5LElIrqnG/ccSN3yGJfQL+OqGBcO29s9jLXjqS82krF
	 +lOtAvLJrLBKEHW//MlptuVAh9nItdfB5keHtw0FyIlrzS3dF0xFoMpNfANfE4qWP5wj1
	 DXPjmVm0wipUfjctxtquo9myyY8FHRp5HIWGW1y8tsy6Bq2t/Fp6jcMPs8VdCPnAIqcNG
	 FeNyPOdVV5ywdSKwnwcDL9Cto19nw4Yb+R3BLMt7lHo1nFu456233rZp/OBusCMUYSp+G
	 R9U9us+Ygu9hvNHQHbGb2W9NbNlJHkJ7OwKFowz6OXn8VaHBVK4ntHxOhNMM5ftgtQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461132;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=EV1PNooeZf0XvEPEllASnKG4yfIAls3Fe4jmkDZO52o=;
	b=EXxoj4hSubAjnxGPBMHHzIO92UDfGs4K/uNjtKPxYfW6T1vK7NvvsektwapGtLnu9VRT
	 7ApouHa5fo3hi2y9hh6shD1GsDLDNkynVRxJgd877H4ySHIM38FmIChqP3Q+hsJdvn4/0
	 rN8vMG0GVLJbQ91eAISqn2gXcac5sVWC1PZEBWpPDBuOLeQgtK9QDf3nxYe32TULU6wxo
	 8P0Ry9Tlcw3GxSMEGCLdPLubD6pRUmnVhnAYgoRL3/m12P8mqUqSYpIu8QR7n4vEgJc+d
	 XzMxzembhL/PerlcJL9z7pgmRQJg9LgzqQYXI77sjjveedgVRnyU1G1cJnmwL5vnyCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FySZ4QEy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56E4F606A68B;
	Mon, 28 Dec 2026 12:32:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FySZ4QEy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53AE81F000DA;
	Mon, 28 Dec 2026 12:32:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798461132;
	bh=EV1PNooeZf0XvEPEllASnKG4yfIAls3Fe4jmkDZO52o=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FySZ4QEy/rFuH56+UEBACxgEakH6ul8+80VAhI2vBG3oKUlAV5eGsJ0CAQiFU/AIA
	 KP3iFwOMCYobYk8pFFcesaWL+gXLDKiS1UGK9WV9JkYo10BWiIAYehuiW+UlT/vqOf
	 7KXjdLq0l9Ahbga1Fg68AqvHQpOJYVkcHXCq6KlyDf40LybqZFnwKYy7T/w1tpJ28/
	 WIVcf3senv0htVggJNvDfRDICTtxKNzTHDv7tv4EEkKQdGCZaoCRXshxAg/lJ8u+SG
	 dAF1R0j4tkHTIQsV7jFVGJMh/EE64RYkc6C3OyJhzt7eQZXfzmvM1T30X+Gkqn4DHI
	 OGbdduDPgxjPg==
Subject:
 Re: [PATCH net 2/3] esp6: fix IPv6 ESP UDP encapsulation crypto offload
From: netdev-bot+sashiko@kernel.org
To: yuehaibing@huawei.com
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, sd@queasysnail.net, yumike@google.com,
 netdev@vger.kernel.org, ipsec@lists.linux.dev
Date: Mon, 28 Dec 2026 12:32:10 +0000
Message-ID: <179846113092.179043.16234739631048989477@kernel.org>
In-Reply-To: <20261224123757.3782888-3-yuehaibing@huawei.com>
References: <20261224123757.3782888-3-yuehaibing@huawei.com>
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

Thank you for your contribution! Sashiko AI review found 7 potential
issue(s) to consider.

Critical: 0 (1) · High: 4 (2) · Medium: 3 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] In the software crypto fallback path, UDP-encapsulated IPv6 ESP
  packets are now sent with a zero UDP checksum.
- [High] On the hardware offload path, esp6_xmit() hands the driver an
  IPv6 packet with next header UDP and uh->check == 0.
- [High] Software segmentation of UDP-encapsulated GSO skbs on the IPv6
  offload path is still broken.
- [High] Forcing esp6_output_head() for hardware-offloaded GSO UDP-encap
  skbs also appends one software ESP trailer (padding, pad length, next…
- [Medium] Hardware GSO skbs with UDP encapsulation now go through the
  `len > U16_MAX` check in esp6_output_udp_encap(), which tests the…
- [Medium] Every hardware-offloaded GSO packet with UDP encapsulation now
  goes through esp6_output_head().
- [Medium] The new hardware GSO UDP-encap path writes the UDP header into
  skb data that may be shared with a clone.

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but
  esp6_xmit() reuses AEAD nonces for software-encrypted ESP.
- [High] This problem wasn't introduced by this patch, but the IPv4 code
  it mirrors is broken on the software fallback path.
- [High] This problem wasn't introduced by this patch, but an ESP-in-TCP
  (TCP_ENCAP_ESPINTCP) SA with crypto offload can crash the kernel on…
- [Medium] This problem wasn't introduced by this patch, but
  validate_xmit_xfrm() leaks skbs when x->type_offload->xmit() fails…

--

esp6: fix IPv6 ESP UDP encapsulation crypto offload

This commit adds UDP encapsulation handling to the IPv6 ESP crypto offload
path, following what IPv4 got in 447bc4b1906f. It forces esp6_output_head()
for hardware-offloaded GSO packets with UDP encapsulation, and sets the outer
next header to UDP and the ESP sequence number in esp6_xmit(). It also skips
the skb_mac_header() write in esp6_output_udp_encap() on the offload path.

> diff --git a/net/ipv6/esp6.c b/net/ipv6/esp6.c
> index b287c807b0186..7b5a2d8841fac 100644
> --- a/net/ipv6/esp6.c
> +++ b/net/ipv6/esp6.c

[ ... ]

> @@ -362,7 +363,8 @@ static struct ip_esp_hdr *esp6_output_udp_encap(struct sk_buff *skb,
>  	udp_set_len_short(uh, len);
>  	uh->check = 0;
>  
> -	*skb_mac_header(skb) = IPPROTO_UDP;
> +	if (!xo || encap_type != UDP_ENCAP_ESPINUDP)
> +		*skb_mac_header(skb) = IPPROTO_UDP;

[Severity: High]
Does this leave software fallback packets with a zero UDP checksum?

esp6_xmit() keeps xo set when it falls back to software crypto, for example
when NETIF_F_HW_ESP is off or the skb was rerouted:

	if (!(features & NETIF_F_HW_ESP) || x->xso.dev != skb->dev) {
		xo->flags |= CRYPTO_FALLBACK;
		hw_offload = false;
	}

so the new !xo test in esp6_output_udp_encap() can't tell fallback apart from
hardware offload, and the write is skipped in both cases.

esp_output_encap_csum() in net/ipv6/esp6.c still uses that same byte to decide
whether to compute the checksum:

	/* UDP encap with IPv6 requires a valid checksum */
	if (*skb_mac_header(skb) == IPPROTO_UDP) {

On the fallback path the byte is the first octet of the destination MAC, so
the test fails when called from either esp6_output_tail() or
esp_output_done(). uh->check stays 0 while esp6_xmit() sets the outer next
header to UDP, and udpv6_rcv() drops such packets by default.

The old write made the test true but corrupted the destination MAC. Could
esp_output_encap_csum() use something other than the mac header byte to
recognize UDP encapsulation here?

>  
>  	return (struct ip_esp_hdr *)(uh + 1);
>  }
> diff --git a/net/ipv6/esp6_offload.c b/net/ipv6/esp6_offload.c
> index d70895aea4cee..6b0b2c492c2d5 100644
> --- a/net/ipv6/esp6_offload.c
> +++ b/net/ipv6/esp6_offload.c

[ ... ]

> @@ -343,7 +344,11 @@ static int esp6_xmit(struct xfrm_state *x, struct sk_buff *skb,  netdev_features
>  
>  	esp.esph = ip_esp_hdr(skb);
>  
> -	if (!hw_offload || !skb_is_gso(skb)) {
> +	if (x->encap)
> +		encap_type = x->encap->encap_type;

[Severity: High]
This isn't a bug introduced by this patch, but can a TCP_ENCAP_ESPINTCP state
with crypto offload hit a NULL pointer dereference on the software fallback
path?

xfrm_dev_state_add() doesn't check the encapsulation type, and esp6_xmit()
only handles UDP_ENCAP_ESPINUDP specially. If hw_offload is false and an
established espintcp socket exists, the call chain is:

esp6_xmit()
  esp6_output_tail()
    esp_output_tail_tcp()
      xfrm_trans_queue_net(..., esp_output_tcp_encap_cb)

The callback then takes the state from the dst:

	struct dst_entry *dst = skb_dst(skb);
	struct xfrm_state *x = dst->xfrm;

At the device layer the skb carries the child dst, whose xfrm is NULL, or the
dst has already been dropped by __dev_queue_xmit(). In the first case
esp6_find_tcp_sk() dereferences x->encap with x == NULL, and in the second
case dst itself is NULL.

> +
> +	if (!hw_offload || !skb_is_gso(skb) ||
> +	    (hw_offload && encap_type == UDP_ENCAP_ESPINUDP)) {
>  		esp.nfrags = esp6_output_head(x, skb, &esp);

[Severity: High]
Will this append a software ESP trailer to un-segmented hardware GSO skbs?

After the encapsulation step, esp6_output_head() always adds tailen bytes,
either through the page frag branch or here:

	esp_output_fill_trailer(tail, esp->tfclen, esp->plen, esp->proto);
	pskb_put(skb, trailer, tailen);

esp_output_fill_trailer() only writes the padding, pad length and next header
bytes. The ICV bytes are normally filled in by the AEAD, but the hw_offload
branch of esp6_xmit() returns before esp6_output_tail(), so they stay
uninitialized.

Drivers with ESP GSO support expect no trailer on GSO skbs. From
ixgbe_ipsec_tx():

	 * ... but if we're doing GSO, don't bother as the stack
	 * doesn't add a trailer for those.
	 */
	if (!skb_is_gso(first->skb)) {

ixgbe_tso() then computes paylen from the enlarged skb->len, which counts the
extra bytes as TCP payload.

Can this put stray bytes, including old tailroom or page contents, at the end
of the data sent to the peer? The final wire result depends on how the NIC
handles TSO for UDP-encapsulated ESP, which couldn't be confirmed from the
source.

Would it work to only write the UDP header and advance esph for this case,
without calling esp6_output_head()?

[Severity: Medium]
Can large GSO aggregates now be dropped by the length check in
esp6_output_udp_encap()?

	len = skb->len + esp->tailen - skb_transport_offset(skb);
	if (len > U16_MAX)
		return ERR_PTR(-EMSGSIZE);

For hardware GSO skbs this tests the whole un-segmented skb rather than each
resulting segment. xfrm_dev_offload_ok() accepts GSO skbs based on the
per-segment length, so nothing filters these out earlier.

validate_xmit_xfrm() frees the skb when -EMSGSIZE comes back, with no fallback
to software segmentation.

This needs a device with NETIF_F_GSO_ESP that accepts crypto offload states
with UDP encapsulation and has gso_max_size raised above 64K. No in-tree
driver was found that combines all of these, but the core code permits it.

[Severity: Medium]
Does this copy the full payload for most hardware-offloaded GSO packets with
UDP encapsulation?

esp6_output_head() takes the cow path for cloned skbs, which includes normal
TCP transmits, and for skbs with more than about a page of paged data:

	if (ALIGN(skb->data_len + tailen, L1_CACHE_BYTES) >
	    PAGE_SIZE)
		goto cow;

skb_cow_data() then calls __pskb_pull_tail(skb, __skb_pagelen(skb)), which
pulls all page fragments into the linear area. That usually needs a GFP_ATOMIC
allocation of up to about 64KB per packet.

If the allocation fails, esp6_xmit() returns -ENOMEM and validate_xmit_xfrm()
drops the whole GSO packet. The IPv4 code from 447bc4b1906f has the same cost.

[Severity: Medium]
Can this write the UDP header into data shared with a clone?

esp6_output_head() runs the encapsulation step before it looks at
skb_cloned() or calls skb_cow_data():

	if (x->encap) {
		int err = esp6_output_encap(x, skb, esp);

If a tc egress mirred action cloned the skb in tcf_mirred_to_dev(), and the
clone is still queued, both skbs share the header area. The UDP header then
overwrites the ESP SPI and sequence number that the clone still references.

The clone's outer next header still says ESP, so the mirrored copy is
corrupted. The later skb_cow_data() call copies the header after it has
already been modified.

Should the header be made writable before esp6_output_encap() runs for this
case?

>  		if (esp.nfrags < 0)
>  			return esp.nfrags;

[Severity: Medium]
This is a pre-existing issue, but does validate_xmit_xfrm() leak already
processed segments when an error like this one is returned partway through a
segmented list?

In net/xfrm/xfrm_device.c, validate_xmit_xfrm() does:

	} else if (err != -EINPROGRESS) {
		XFRM_INC_STATS(xs_net(x), LINUX_MIB_XFRMOUTSTATEPROTOERROR);
		skb2->next = nskb;
		kfree_skb_list(skb2);
		return NULL;

This frees the failing segment and those after it. Segments that succeeded
earlier are still linked from skb, and validate_xmit_skb() overwrites its only
pointer to them with the NULL return value.

A synchronous -ENOMEM from esp6_output_head() or esp6_output_tail() on a later
segment would be enough to trigger it.

> @@ -370,6 +375,11 @@ static int esp6_xmit(struct xfrm_state *x, struct sk_buff *skb,  netdev_features
>  
>  	esp.seqno = cpu_to_be64(xo->seq.low + ((u64)xo->seq.hi << 32));

[Severity: Critical]
This isn't a bug introduced by this patch, but can this line cause AEAD nonce
reuse for software-encrypted ESP?

For software-segmented GSO packets, xo->seq.low has already been incremented
by the time esp.seqno is built from it:

	if (xo->flags & XFRM_GSO_SEGMENT) {
		esph->seq_no = htonl(seq);

		if (!skb_is_gso(skb))
			xo->seq.low++;

With k segments starting at sequence number N:

	segments on the wire:   N   ... N+k-1
	IV input (esp.seqno):   N+1 ... N+k

xfrm_replay_overflow_offload() advances oseq by gso_segs, so the next non-GSO
packet on the SA gets sequence number N+k and also uses N+k as its IV input.

esp6_output_tail() copies esp->seqno into the request IV, and seqiv only xors
it with a salt that is fixed for the transform. Doesn't that give two packets
the same nonce under one key with AES-GCM and other counter-based AEADs?

This doesn't need UDP encapsulation or an offload device. Plain IPv6 ESP with
software GSO through esp6_offload also takes this path.

The IPv4 version in esp_xmit() uses the saved value:

	esp.seqno = cpu_to_be64(seq + ((u64)xo->seq.hi << 32));

Should esp6_xmit() do the same? Blame points to 3dca3f38cfb8 for this line.

>  
> +	if (encap_type == UDP_ENCAP_ESPINUDP) {
> +		ipv6_hdr(skb)->nexthdr = IPPROTO_UDP;
> +		esph->seq_no = htonl(seq);
> +	}

[Severity: High]
Who fills in the outer UDP checksum on the hardware offload path?

esp6_output_udp_encap() sets uh->check = 0. With hw_offload true, esp6_xmit()
sets XFRM_XMIT and returns 0 before esp6_output_tail(), which is the only
route in this function to esp_output_encap_csum(). Nothing here asks the
device to insert the checksum either.

A zero UDP checksum is fine for IPv4, but udpv6_rcv() rejects it by default:

	if (!uh->check && !udp_get_no_check6_rx(sk))
		goto report_csum_error;

Unless the peer socket opted in to zero checksums, or the device inserts the
checksum without being asked, won't every packet sent this way be dropped
before the encap handler sees it?

The tcpdump check described in the commit message is on the transmit side, so
it wouldn't show this.

[Severity: High]
Does esp6_gso_segment() in net/ipv6/esp6_offload.c also need to account for
the UDP header?

When the device lacks NETIF_F_GSO_ESP, or the skb was rerouted, segmentation
happens in software before esp6_xmit() runs, so the changes here can't help.
esp6_gso_segment() only pulls the ESP header and IV:

	__skb_pull(skb, sizeof(*esph) + crypto_aead_ivsize(aead));

but esp6_init_state() also reserves room for UDP_ENCAP_ESPINUDP:

	x->props.header_len += sizeof(struct udphdr);

That leaves skb->data 8 bytes before the payload.

In tunnel mode, the inner segmenter called from xfrm6_tunnel_gso_segment()
parses the wrong bytes as an IP header and normally fails, so the packet is
dropped.

In transport mode, xfrm6_transport_gso_segment() advances transport_header by
the full header_len while skb->data is 8 bytes short. skb_segment() derives
the header length to replicate from skb->data, so can the resulting segments
be corrupted?

nfp offers NETIF_F_HW_ESP without NETIF_F_GSO_ESP and has no x->encap check,
so its GSO traffic would take this path.

[Severity: High]
This is a pre-existing issue, but the IPv4 code this mirrors looks broken on
the software fallback path. The new IPv6 block applies the fixup in both
modes, while esp_xmit() in net/ipv4/esp4_offload.c only does it for hardware
offload:

	if (hw_offload && encap_type == UDP_ENCAP_ESPINUDP) {

esp_output_udp_encap() in net/ipv4/esp4.c skips the protocol write whenever xo
is set, which includes fallback:

	if (!xo || encap_type != UDP_ENCAP_ESPINUDP)
		*skb_mac_header(skb) = IPPROTO_UDP;

When hw_offload is false, does the packet go out with outer protocol ESP even
though a UDP header precedes the ESP header?

For non-GSO packets the shifted esph->seq_no also isn't written, since that
only happens when XFRM_GSO_SEGMENT is set.

Would dropping the hw_offload condition in esp_xmit() be the right fix there?
The behavior dates from 447bc4b1906f.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224123757.3782888-1-yuehaibing%40huawei.com
