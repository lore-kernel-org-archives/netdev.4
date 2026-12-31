Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798722080;
	b=siogNYkVv0LnmH/fMyV6zEdnEihlDm1w37S8+Uwm0sYa6QQiidajrXHtG9RtHGhrVZpO
	 vEVOAe/vmnrvlMmUqKpcJqpQsMDBJ1CMBYUzYl0oUpMobKBcOB9OgyqsckYd9vdXxzokX
	 KQAKVdye2zNnU64DEarWB3wdX+3N2wMDbU8SE1oc4LkrTQlaMRXyjualhBSQiQUDS8U9U
	 T/O76ECrxQQ7q1G3lErJup5WBwk8bAzpP4au9CZ5Mj16MPs5hL3IIA2qDlVkL42fta+5d
	 f51dOREKN+bmhtQbnJdLBnqpM2MDluiCzF3m3fbeUkk3qCOOWY8p0ZHWje0AUsvcIvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798722080;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=8/ow20xsu7PPyW+iEJYLtPCfgMmMUikYdfae19CEh0A=;
	b=1h3JEvCZNWCXRu29ElK30h5yIRxEo5EXGveduMPrqIFb5q/+sw8vaYqbxxckW8ZRsowF
	 1wylbUUbduZ9Yd4yM8vos0v2n20tEPIKDhu8+CYPW5v9ewPqI99KpZrpns3VypSWGELSX
	 /3gxYvLCkS3EK+/7NXosUnnpmy1IY/I9gztKCrlR/1VLqUpxFurc8p3KP/+8lhym+o2ng
	 fpEcI8XxWT0hvvJnoziI/Gt8dCjeWB4TYG5q8bozbOC+9CmgsuX4UL9NAYnX/XSjQhvHc
	 GRsd0srqHvACP5XpGoeb5+FJ6GyqLse4wZ1ahMDKFgx3rR3YGGcjuRkbJRfq+7jhvmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=lJhgHRjd;
	arc=none smtp.remote-ip=113.46.200.221
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com [113.46.200.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A8D8606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 13:01:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A8D8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=lJhgHRjd
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=8/ow20xsu7PPyW+iEJYLtPCfgMmMUikYdfae19CEh0A=;
	b=lJhgHRjdqXgep9XKtoYAywkE+0eCqF0KEZ047mV7ip2Jz2er14Nr+gROPrlb8YPrI6aqHnV8U
	EAlhHQzk+FHb5DMbJ6QKVEPLpVh0gFp8BU41G9e4XiC80WUF/1EoVFI0YPd3jpEV7V3nCk4IUTA
	Eepx2XqibJ3AWpYMb0dCils=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4k0Rq74kBKzRhSV;
	Thu, 31 Dec 2026 20:59:31 +0800 (CST)
Received: from kwepemk100014.china.huawei.com (unknown [7.202.194.62])
	by mail.maildlp.com (Postfix) with ESMTPS id AA21A4058F;
	Thu, 31 Dec 2026 21:01:13 +0800 (CST)
Received: from [10.174.176.236] (10.174.176.236) by
 kwepemk100014.china.huawei.com (7.202.194.62) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 31 Dec 2026 21:01:12 +0800
Message-ID: <801f637c-02cc-4e7c-b732-1e2d8be3ec68@huawei.com>
Date: Thu, 31 Dec 2026 21:01:12 +0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 2/3] esp6: fix IPv6 ESP UDP encapsulation crypto
 offload
To: <netdev-bot+sashiko@kernel.org>
CC: <steffen.klassert@secunet.com>, <herbert@gondor.apana.org.au>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <willemb@google.com>, <horms@kernel.org>,
	<sd@queasysnail.net>, <yumike@google.com>, <netdev@vger.kernel.org>,
	<ipsec@lists.linux.dev>
References: <20261224123757.3782888-3-yuehaibing@huawei.com>
 <179846113092.179043.16234739631048989477@kernel.org>
Content-Language: en-US
From: Yue Haibing <yuehaibing@huawei.com>
In-Reply-To: <179846113092.179043.16234739631048989477@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 kwepemk100014.china.huawei.com (7.202.194.62)

On 2026/12/28 20:32, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 7 potential
> issue(s) to consider.
> 
> Critical: 0 (1) · High: 4 (2) · Medium: 3 (1) · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] In the software crypto fallback path, UDP-encapsulated IPv6 ESP
>   packets are now sent with a zero UDP checksum.
> - [High] On the hardware offload path, esp6_xmit() hands the driver an
>   IPv6 packet with next header UDP and uh->check == 0.
> - [High] Software segmentation of UDP-encapsulated GSO skbs on the IPv6
>   offload path is still broken.
> - [High] Forcing esp6_output_head() for hardware-offloaded GSO UDP-encap
>   skbs also appends one software ESP trailer (padding, pad length, next…
> - [Medium] Hardware GSO skbs with UDP encapsulation now go through the
>   `len > U16_MAX` check in esp6_output_udp_encap(), which tests the…
> - [Medium] Every hardware-offloaded GSO packet with UDP encapsulation now
>   goes through esp6_output_head().
> - [Medium] The new hardware GSO UDP-encap path writes the UDP header into
>   skb data that may be shared with a clone.
> 
> Pre-existing issues:
> - [Critical] This problem wasn't introduced by this patch, but
>   esp6_xmit() reuses AEAD nonces for software-encrypted ESP.
> - [High] This problem wasn't introduced by this patch, but the IPv4 code
>   it mirrors is broken on the software fallback path.
> - [High] This problem wasn't introduced by this patch, but an ESP-in-TCP
>   (TCP_ENCAP_ESPINTCP) SA with crypto offload can crash the kernel on…
> - [Medium] This problem wasn't introduced by this patch, but
>   validate_xmit_xfrm() leaks skbs when x->type_offload->xmit() fails…
> 
> --
> 
> esp6: fix IPv6 ESP UDP encapsulation crypto offload
> 
> This commit adds UDP encapsulation handling to the IPv6 ESP crypto offload
> path, following what IPv4 got in 447bc4b1906f. It forces esp6_output_head()
> for hardware-offloaded GSO packets with UDP encapsulation, and sets the outer
> next header to UDP and the ESP sequence number in esp6_xmit(). It also skips
> the skb_mac_header() write in esp6_output_udp_encap() on the offload path.
> 
>> diff --git a/net/ipv6/esp6.c b/net/ipv6/esp6.c
>> index b287c807b0186..7b5a2d8841fac 100644
>> --- a/net/ipv6/esp6.c
>> +++ b/net/ipv6/esp6.c
> 
> [ ... ]
> 
>> @@ -362,7 +363,8 @@ static struct ip_esp_hdr *esp6_output_udp_encap(struct sk_buff *skb,
>>  	udp_set_len_short(uh, len);
>>  	uh->check = 0;
>>  
>> -	*skb_mac_header(skb) = IPPROTO_UDP;
>> +	if (!xo || encap_type != UDP_ENCAP_ESPINUDP)
>> +		*skb_mac_header(skb) = IPPROTO_UDP;
> 
> [Severity: High]
> Does this leave software fallback packets with a zero UDP checksum?
> 
> esp6_xmit() keeps xo set when it falls back to software crypto, for example
> when NETIF_F_HW_ESP is off or the skb was rerouted:
> 
> 	if (!(features & NETIF_F_HW_ESP) || x->xso.dev != skb->dev) {
> 		xo->flags |= CRYPTO_FALLBACK;
> 		hw_offload = false;
> 	}
> 
> so the new !xo test in esp6_output_udp_encap() can't tell fallback apart from
> hardware offload, and the write is skipped in both cases.
> 
> esp_output_encap_csum() in net/ipv6/esp6.c still uses that same byte to decide
> whether to compute the checksum:
> 
> 	/* UDP encap with IPv6 requires a valid checksum */
> 	if (*skb_mac_header(skb) == IPPROTO_UDP) {
> 
> On the fallback path the byte is the first octet of the destination MAC, so
> the test fails when called from either esp6_output_tail() or
> esp_output_done(). uh->check stays 0 while esp6_xmit() sets the outer next
> header to UDP, and udpv6_rcv() drops such packets by default.
> 
> The old write made the test true but corrupted the destination MAC. Could
> esp_output_encap_csum() use something other than the mac header byte to
> recognize UDP encapsulation here?
> 
>>  
>>  	return (struct ip_esp_hdr *)(uh + 1);
>>  }
>> diff --git a/net/ipv6/esp6_offload.c b/net/ipv6/esp6_offload.c
>> index d70895aea4cee..6b0b2c492c2d5 100644
>> --- a/net/ipv6/esp6_offload.c
>> +++ b/net/ipv6/esp6_offload.c
> 
> [ ... ]
> 
>> @@ -343,7 +344,11 @@ static int esp6_xmit(struct xfrm_state *x, struct sk_buff *skb,  netdev_features
>>  
>>  	esp.esph = ip_esp_hdr(skb);
>>  
>> -	if (!hw_offload || !skb_is_gso(skb)) {
>> +	if (x->encap)
>> +		encap_type = x->encap->encap_type;

Agreed. The v2 patch of series now passes x to esp_output_encap_csum() and checks
x->encap->encap_type == UDP_ENCAP_ESPINUDP instead of *skb_mac_header(skb),
so the software fallback path computes the required IPv6 UDP checksum.
This was verified in the VM test.

> [Severity: High]
> This isn't a bug introduced by this patch, but can a TCP_ENCAP_ESPINTCP state
> with crypto offload hit a NULL pointer dereference on the software fallback
> path?
> 
> xfrm_dev_state_add() doesn't check the encapsulation type, and esp6_xmit()
> only handles UDP_ENCAP_ESPINUDP specially. If hw_offload is false and an
> established espintcp socket exists, the call chain is:
> 
> esp6_xmit()
>   esp6_output_tail()
>     esp_output_tail_tcp()
>       xfrm_trans_queue_net(..., esp_output_tcp_encap_cb)
> 
> The callback then takes the state from the dst:
> 
> 	struct dst_entry *dst = skb_dst(skb);
> 	struct xfrm_state *x = dst->xfrm;
> 
> At the device layer the skb carries the child dst, whose xfrm is NULL, or the
> dst has already been dropped by __dev_queue_xmit(). In the first case
> esp6_find_tcp_sk() dereferences x->encap with x == NULL, and in the second
> case dst itself is NULL.
> 
>> +
>> +	if (!hw_offload || !skb_is_gso(skb) ||
>> +	    (hw_offload && encap_type == UDP_ENCAP_ESPINUDP)) {
>>  		esp.nfrags = esp6_output_head(x, skb, &esp);

Agreed. Since the earlier esp.esph fix can expose the software fallback path,
the esp_output_tcp_encap_cb() fix will be kept in this series as a prerequisite,
so this commit does not make the NULL dereference reachable. The hardware
ESPINTCP path remains pre-existing and is left unchanged here.

> [Severity: High]
> Will this append a software ESP trailer to un-segmented hardware GSO skbs?
> 
> After the encapsulation step, esp6_output_head() always adds tailen bytes,
> either through the page frag branch or here:
> 
> 	esp_output_fill_trailer(tail, esp->tfclen, esp->plen, esp->proto);
> 	pskb_put(skb, trailer, tailen);
> 
> esp_output_fill_trailer() only writes the padding, pad length and next header
> bytes. The ICV bytes are normally filled in by the AEAD, but the hw_offload
> branch of esp6_xmit() returns before esp6_output_tail(), so they stay
> uninitialized.
> 
> Drivers with ESP GSO support expect no trailer on GSO skbs. From
> ixgbe_ipsec_tx():
> 
> 	 * ... but if we're doing GSO, don't bother as the stack
> 	 * doesn't add a trailer for those.
> 	 */
> 	if (!skb_is_gso(first->skb)) {
> 
> ixgbe_tso() then computes paylen from the enlarged skb->len, which counts the
> extra bytes as TCP payload.
> 
> Can this put stray bytes, including old tailroom or page contents, at the end
> of the data sent to the peer? The final wire result depends on how the NIC
> handles TSO for UDP-encapsulated ESP, which couldn't be confirmed from the
> source.
> 
> Would it work to only write the UDP header and advance esph for this case,
> without calling esp6_output_head()?

Agreed. For hardware GSO UDP encapsulation only the UDP/ESP headers should
be built and esph advanced, without appending a software ESP trailer.  The
GSO/hardware UDP encapsulation patch has been dropped from this respin and
deferred for rework; it also depends on the unresolved outer UDP checksum
policy mentioned below.

> [Severity: Medium]
> Can large GSO aggregates now be dropped by the length check in
> esp6_output_udp_encap()?
> 
> 	len = skb->len + esp->tailen - skb_transport_offset(skb);
> 	if (len > U16_MAX)
> 		return ERR_PTR(-EMSGSIZE);
> 
> For hardware GSO skbs this tests the whole un-segmented skb rather than each
> resulting segment. xfrm_dev_offload_ok() accepts GSO skbs based on the
> per-segment length, so nothing filters these out earlier.
> 
> validate_xmit_xfrm() frees the skb when -EMSGSIZE comes back, with no fallback
> to software segmentation.
> 
> This needs a device with NETIF_F_GSO_ESP that accepts crypto offload states
> with UDP encapsulation and has gso_max_size raised above 64K. No in-tree
> driver was found that combines all of these, but the core code permits it.
Agreed.  The check tests the whole GSO aggregate instead of each resulting
segment.  This is part of the deferred GSO patch; the length/UDP-length
calculation will be based on the complete per-segment length (including
repeated headers) and revalidated with large and unequal GSO payloads before
reposting.

> [Severity: Medium]
> Does this copy the full payload for most hardware-offloaded GSO packets with
> UDP encapsulation?
> 
> esp6_output_head() takes the cow path for cloned skbs, which includes normal
> TCP transmits, and for skbs with more than about a page of paged data:
> 
> 	if (ALIGN(skb->data_len + tailen, L1_CACHE_BYTES) >
> 	    PAGE_SIZE)
> 		goto cow;
> 
> skb_cow_data() then calls __pskb_pull_tail(skb, __skb_pagelen(skb)), which
> pulls all page fragments into the linear area. That usually needs a GFP_ATOMIC
> allocation of up to about 64KB per packet.
> 
> If the allocation fails, esp6_xmit() returns -ENOMEM and validate_xmit_xfrm()
> drops the whole GSO packet. The IPv4 code from 447bc4b1906f has the same cost.

For the deferred hardware GSO UDP encapsulation rework, esp6_output_head()
will not be called, so the extra skb_cow_data()/__pskb_pull_tail() copy for
hardware GSO packets will be avoided.  The large-packet cow cost on the
regular non-GSO path is pre-existing and tracked separately.

> [Severity: Medium]
> Can this write the UDP header into data shared with a clone?
> 
> esp6_output_head() runs the encapsulation step before it looks at
> skb_cloned() or calls skb_cow_data():
> 
> 	if (x->encap) {
> 		int err = esp6_output_encap(x, skb, esp);
> 
> If a tc egress mirred action cloned the skb in tcf_mirred_to_dev(), and the
> clone is still queued, both skbs share the header area. The UDP header then
> overwrites the ESP SPI and sequence number that the clone still references.
> 
> The clone's outer next header still says ESP, so the mirrored copy is
> corrupted. The later skb_cow_data() call copies the header after it has
> already been modified.
> 
> Should the header be made writable before esp6_output_encap() runs for this
> case?
> 
>>  		if (esp.nfrags < 0)
>>  			return esp.nfrags;

Agreed.  The ordering in esp6_output_head() is pre-existing and will be fixed in
separate patch that makes the header private before esp_output_encap().  In
the deferred GSO rework, will preserve the same guarantee for the direct
esp_output_encap() path.

> [Severity: Medium]
> This is a pre-existing issue, but does validate_xmit_xfrm() leak already
> processed segments when an error like this one is returned partway through a
> segmented list?
> 
> In net/xfrm/xfrm_device.c, validate_xmit_xfrm() does:
> 
> 	} else if (err != -EINPROGRESS) {
> 		XFRM_INC_STATS(xs_net(x), LINUX_MIB_XFRMOUTSTATEPROTOERROR);
> 		skb2->next = nskb;
> 		kfree_skb_list(skb2);
> 		return NULL;
> 
> This frees the failing segment and those after it. Segments that succeeded
> earlier are still linked from skb, and validate_xmit_skb() overwrites its only
> pointer to them with the NULL return value.
> 
> A synchronous -ENOMEM from esp6_output_head() or esp6_output_tail() on a later
> segment would be enough to trigger it.
> 
>> @@ -370,6 +375,11 @@ static int esp6_xmit(struct xfrm_state *x, struct sk_buff *skb,  netdev_features
>>  
>>  	esp.seqno = cpu_to_be64(xo->seq.low + ((u64)xo->seq.hi << 32));

Agreed.  This will be fixed in a separate patch outside this series.

> [Severity: Critical]
> This isn't a bug introduced by this patch, but can this line cause AEAD nonce
> reuse for software-encrypted ESP?
> 
> For software-segmented GSO packets, xo->seq.low has already been incremented
> by the time esp.seqno is built from it:
> 
> 	if (xo->flags & XFRM_GSO_SEGMENT) {
> 		esph->seq_no = htonl(seq);
> 
> 		if (!skb_is_gso(skb))
> 			xo->seq.low++;
> 
> With k segments starting at sequence number N:
> 
> 	segments on the wire:   N   ... N+k-1
> 	IV input (esp.seqno):   N+1 ... N+k
> 
> xfrm_replay_overflow_offload() advances oseq by gso_segs, so the next non-GSO
> packet on the SA gets sequence number N+k and also uses N+k as its IV input.
> 
> esp6_output_tail() copies esp->seqno into the request IV, and seqiv only xors
> it with a salt that is fixed for the transform. Doesn't that give two packets
> the same nonce under one key with AES-GCM and other counter-based AEADs?
> 
> This doesn't need UDP encapsulation or an offload device. Plain IPv6 ESP with
> software GSO through esp6_offload also takes this path.
> 
> The IPv4 version in esp_xmit() uses the saved value:
> 
> 	esp.seqno = cpu_to_be64(seq + ((u64)xo->seq.hi << 32));
> 
> Should esp6_xmit() do the same? Blame points to 3dca3f38cfb8 for this line.
> 
>>  
>> +	if (encap_type == UDP_ENCAP_ESPINUDP) {
>> +		ipv6_hdr(skb)->nexthdr = IPPROTO_UDP;
>> +		esph->seq_no = htonl(seq);
>> +	}

Agreed.  As mentioned earlier, this is fixed in a separate two-patch series:
save seq and seq_hi before advancing xo->seq, then use the saved values for
esp.seqno; a companion patch fixes the IPv4 seq_hi wrap in esp_xmit().

> [Severity: High]
> Who fills in the outer UDP checksum on the hardware offload path?
> 
> esp6_output_udp_encap() sets uh->check = 0. With hw_offload true, esp6_xmit()
> sets XFRM_XMIT and returns 0 before esp6_output_tail(), which is the only
> route in this function to esp_output_encap_csum(). Nothing here asks the
> device to insert the checksum either.
> 
> A zero UDP checksum is fine for IPv4, but udpv6_rcv() rejects it by default:
> 
> 	if (!uh->check && !udp_get_no_check6_rx(sk))
> 		goto report_csum_error;
> 
> Unless the peer socket opted in to zero checksums, or the device inserts the
> checksum without being asked, won't every packet sent this way be dropped
> before the encap handler sees it?
> 
> The tcpdump check described in the commit message is on the transmit side, so
> it wouldn't show this.

Agreed. The hardware offload path returns before esp_output_encap_csum();
netdevsim captures show UDP_CHECK=0x0000 and no in-tree driver has been confirmed
to generate the IPv6 outer UDP checksum.

Could maintainers advise whether to generate it in software, require an
explicit driver capability, or reject AF_INET6 + UDP_ENCAP_ESPINUDP + crypto
offload?  I will finalize this path and the selftest after that decision.

> [Severity: High]
> Does esp6_gso_segment() in net/ipv6/esp6_offload.c also need to account for
> the UDP header?
> 
> When the device lacks NETIF_F_GSO_ESP, or the skb was rerouted, segmentation
> happens in software before esp6_xmit() runs, so the changes here can't help.
> esp6_gso_segment() only pulls the ESP header and IV:
> 
> 	__skb_pull(skb, sizeof(*esph) + crypto_aead_ivsize(aead));
> 
> but esp6_init_state() also reserves room for UDP_ENCAP_ESPINUDP:
> 
> 	x->props.header_len += sizeof(struct udphdr);
> 
> That leaves skb->data 8 bytes before the payload.
> 
> In tunnel mode, the inner segmenter called from xfrm6_tunnel_gso_segment()
> parses the wrong bytes as an IP header and normally fails, so the packet is
> dropped.
> 
> In transport mode, xfrm6_transport_gso_segment() advances transport_header by
> the full header_len while skb->data is 8 bytes short. skb_segment() derives
> the header length to replicate from skb->data, so can the resulting segments
> be corrupted?
> 
> nfp offers NETIF_F_HW_ESP without NETIF_F_GSO_ESP and has no x->encap check,
> so its GSO traffic would take this path.

Agreed.  This is part of the deferred GSO patch; software segmentation must
pull the UDP header in addition to ESP and IV for UDP encapsulation before
the GSO handlers parse the inner packet.

> [Severity: High]
> This is a pre-existing issue, but the IPv4 code this mirrors looks broken on
> the software fallback path. The new IPv6 block applies the fixup in both
> modes, while esp_xmit() in net/ipv4/esp4_offload.c only does it for hardware
> offload:
> 
> 	if (hw_offload && encap_type == UDP_ENCAP_ESPINUDP) {
> 
> esp_output_udp_encap() in net/ipv4/esp4.c skips the protocol write whenever xo
> is set, which includes fallback:
> 
> 	if (!xo || encap_type != UDP_ENCAP_ESPINUDP)
> 		*skb_mac_header(skb) = IPPROTO_UDP;
> 
> When hw_offload is false, does the packet go out with outer protocol ESP even
> though a UDP header precedes the ESP header?
> 
> For non-GSO packets the shifted esph->seq_no also isn't written, since that
> only happens when XFRM_GSO_SEGMENT is set.
> 
> Would dropping the hw_offload condition in esp_xmit() be the right fix there?
> The behavior dates from 447bc4b1906f

Agreed.  This will be fixed in v2: the IPv4 fallback path unconditionally fixes
the outer protocol and ESP sequence number for UDP_ENCAP_ESPINUDP.
