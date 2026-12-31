Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702690;
	b=LTm9r/tnRDy04Pi8KLoMVTH4CLIHlg/G+GQ8zbMC6+wqqWxt0S1U2RF/yL7UU5i0x0C2
	 u6+Ojgs65+G/BfabUDv5tDHT8O+sm8kVOVrLFseMjmMZq1rBlLiiUYjp9vt6/V4EU6TIU
	 a8wNYFbz8IEYUZoET0wahKjgAHP3GFLd/6wFVAb0Y1Is8Kg/eVNvlMWV0boqxF8MWFcEz
	 VevNf5MFNorMGnnzvoxHH2EgBkkXcCUAnViWCBpArGFAUKzKNmhpaAgynmF0Vvbe0QH66
	 Q8oVSgKuYsF2CMh/oHoZljQF28t7ckTzkBLcd/0m8fjR7qdF1eAqC+3nGBWFxdWbY7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702690;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=5BeWt1Kd0/bjuFncy9ZotDuEAIVTguzv+ZmwO/P+OPA=;
	b=TSs6/XzRSWoG+kHLi2nvU8ACI9MtLmvfe5avzJb9nOwrYytrpciiCIyPRvN8ugod4PEP
	 PlR9tsOAhRIwpT0rmG1Kt4vHZHDQAJxV5n8v0UdUal6dTzNVL7LUJUXAfzWPTElS1YYmf
	 /hmtHPTrgms+JXcoV+ZWW6AqQQiBiCQ0Mdxw0JMdb3x0CjtP4ltGAVOn3yXrHJF67Q4XU
	 ma3f6j83hffx971w8+pXGChTZrjboT03fhZV11g4eQBmn0Nb07YPMKMuTgxmFsG93Apsr
	 6tRKgkPtidfbsS5K165wGgtL+ky9Avx1npOp/YCZTJaSDaa9KdCL8a2pJM7cxKwgzcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wto4FavL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5049A606A68A
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 07:38:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wto4FavL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BDC21F000DA;
	Thu, 31 Dec 2026 07:38:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798702689;
	bh=5BeWt1Kd0/bjuFncy9ZotDuEAIVTguzv+ZmwO/P+OPA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Wto4FavLWdTQDqvcOsNsTQVm5+uWom5P+QlmRaIOh/X4A3PiazXi31Ie3TjT8Y8AQ
	 5MW0UWTBKjIgDLSAzg+nwU+nSLGMBm53ay3feXv9g1yuEkKGAJ9EBqm963HUQQW4ow
	 8PMY9TpKRi1LSeGeqgjlLxoh3X9TJjAE+MZPutn35vsEF/bg14vDMBJnaR5D44bmWm
	 4AYs2ce5FcmZlLy6/QXrR314IQrwgNJg2LjNDdpcVuHy6Qx3MKV9vNhGAthwXrxIIi
	 f9VMNC1+HutA7sij2pygrFVDo8kupDVyrZapep5QBo1Lr0iVhsi7B8+4cN1BMIP8oC
	 vP084QhOlvS/Q==
Subject: Re: [PATCH net 2/3] packet: validate TX header length against
 snapshotted hard_header_len
From: netdev-bot+sashiko@kernel.org
To: willemb@google.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com
Date: Thu, 31 Dec 2026 07:38:09 +0000
Message-ID: <179870268912.2435140.9014633708778070142@kernel.org>
In-Reply-To: <20261229164035.659440-3-willemb@google.com>
References: <20261229164035.659440-3-willemb@google.com>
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

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch fixes the case where dev->hard_header_len shrinks
  after the snapshot, but it removes the only post-copy check against…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the SOCK_DGRAM
  path of packet_snd() has a similar race with GRE key changes that can…

--

packet: validate TX header length against snapshotted hard_header_len

This commit replaces the dev_validate_header() calls in the af_packet
transmit paths with direct comparisons against the hard_header_len snapshot
that was used to lay out the skb. This avoids a mismatch when
dev->hard_header_len changes concurrently, for example on a GRE key change.

> diff --git a/net/packet/af_packet.c b/net/packet/af_packet.c
> index 019e4d11db70e..22e6447980702 100644
> --- a/net/packet/af_packet.c
> +++ b/net/packet/af_packet.c
> @@ -2074,7 +2074,7 @@ static int packet_sendmsg_spkt(struct socket *sock, struct msghdr *msg,
>  	if (err)
>  		goto out_free;
>  
> -	if (!dev_validate_header(dev, skb->data, len) || !skb->len) {
> +	if (len < hard_header_len || !skb->len) {
>  		err = -EINVAL;
>  		goto out_free;
>  	}
> @@ -2658,7 +2658,7 @@ static int tpacket_fill_skb(struct packet_sock *po, struct sk_buff *skb,
>  		err = skb_store_bits(skb, 0, data, hdrlen);
>  		if (unlikely(err))
>  			return err;
> -		if (!dev_validate_header(dev, skb->data, hdrlen))
> +		if (hdrlen < hard_header_len)
>  			return -EINVAL;
>  
>  		data += hdrlen;
> @@ -3132,8 +3132,7 @@ static int packet_snd(struct socket *sock, struct msghdr *msg, size_t len)
>  	if (err)
>  		goto out_free;
>  
> -	if ((sock->type == SOCK_RAW &&
> -	     !dev_validate_header(dev, skb->data, len)) || !skb->len) {
> +	if ((sock->type == SOCK_RAW && len < hard_header_len) || !skb->len) {

[Severity: Medium]
What happens if dev->hard_header_len grows, rather than shrinks, after the
snapshot is taken in packet_snd()?

The snapshot is taken before packet_alloc_skb() and
skb_copy_datagram_from_iter(), and both can sleep. dev_validate_header()
compared len against the live value after the copy, so a frame that had
become too short for the device was rejected with -EINVAL. With only the
snapshot compared, can such a frame now be accepted?

One sequence that seems to allow it, using an active-backup bond that is up
and took its type from an L3 tun slave, so its hard_header_len is 0:

packet_snd() on a SOCK_RAW socket, protocol 0, len 1
    hard_header_len = READ_ONCE(dev->hard_header_len);    <- 0
    skb_copy_datagram_from_iter()                         <- stalled by
                                                             userfaultfd

        tun slave released, Ethernet device enslaved
        bond_enslave()
            bond_ether_setup()                            <- now 14, IFF_UP
                                                             preserved

    len < hard_header_len                                 <- 1 < 0, passes
    packet_parse_headers()
        dev_parse_header_protocol()
            eth_header_parse_protocol()

eth_header_parse_protocol() in net/ethernet/eth.c has no length check:

	const struct ethhdr *eth = eth_hdr(skb);

	return eth->h_proto;

Would this read h_proto from uninitialized bytes past the 1-byte frame, store
the result in skb->protocol, and then pass the truncated frame to an Ethernet
ndo_start_xmit() handler?

team_setup_by_port() in drivers/net/team/team_core.c also changes
hard_header_len and header_ops on an existing device.

The other two hunks drop the live check in the same way:

- In packet_sendmsg_spkt(), a short frame can reach dev_queue_xmit() after
  sock_wmalloc() and memcpy_from_msg() have slept. The h_proto read does not
  apply there, since header protocol parsing is limited to SOCK_RAW.

- In tpacket_fill_skb(), the snapshot comes from tpacket_snd(), which takes
  it once for the whole ring loop and can sleep waiting for completions. This
  case needs a nonzero snapshot or a vnet header length, as otherwise the
  checked branch is skipped both before and after this patch.

The snapshot comparison is still needed for the skb layout. Could the check
reject len when it is below either value, for example:

	len < max(hard_header_len, READ_ONCE(dev->hard_header_len))

This sequence comes from reading the source and has not been reproduced.

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can
the SOCK_DGRAM path of packet_snd() send uninitialized heap bytes when a GRE
key change races with the send? The length check above applies only to
SOCK_RAW, so it does not cover this case.

ipgre_header() in net/ipv4/ip_gre.c sizes the pushed header from one read of
t->hlen, then reads t->hlen again for the return value:

	needed = t->hlen + sizeof(*iph);
	...
	iph = skb_push(skb, needed);
	memset(iph, 0, needed);
	...
	if (iph->daddr)
		return t->hlen + sizeof(*iph);

	return -(t->hlen + sizeof(*iph));

ipgre_link_update() can change it in between, as the af_packet transmit path
does not hold RTNL:

	tunnel->hlen = tunnel->hlen + len;

packet_snd() then uses the returned value as the payload copy offset and only
rejects negative values:

	offset = dev_hard_header(skb, dev, ntohs(proto), addr, NULL, len);
	if (unlikely(offset < 0))
		goto out_free;

If hlen drops from 8 to 4 between the two reads, 28 bytes are pushed but 24
is returned. skb_copy_datagram_from_iter() then fills bytes 24 to 24 + len of
an skb that is len + 28 bytes long.

Are the last 4 bytes then left unwritten and transmitted? It looks like this
could reach 12 bytes if the checksum, key and sequence options are all
removed at once.

Could ipgre_header() return the saved needed value on both the positive and
negative return paths, as ip6gre_header() already does?

This race also comes from reading the source and has not been reproduced.

>  		err = -EINVAL;
>  		goto out_free;
>  	}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229164035.659440-1-willemb%40google.com
