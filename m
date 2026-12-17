Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465915;
	b=b9S+ecPZvoUGy0X8C6uNdpbx8sKtQMPZxvcneD3SQJkxZnxYfhfRLftoI0SbbxVHDNC8
	 KL3jw7rXPtbQBOOArE0UO/OuMB+/jJeClBO7YmZexWbRj3+130BsRkaCq7WLsreraCy0w
	 1cnfoXza7LD84Bfe+lgz5KSrN6o3mLhGSg+iJ4Rz5TxXUDsPhEx2+Y9EZUBB0aH5UGnKN
	 qrM63JP81u6/H9jVx1DnqbdS0M9Z2eE/w6mU+UphUlEgJyeDghOW2vlR+6UzN6ypVbdJ+
	 xwPFT7m6vmLO0XMOfuA2eMwV5sxoIjRKLlsWYQlCydjTMvRhNU8CR+IvLxP9mvE3GQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465915;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ksBTFmFpONabG2hpB/FUyALketqO856SBWRP1jIeN6s=;
	b=LQCJIQd2Wuc39lQ0TI2wreOpFcK+B3VR36MhD+OUDtWsDm59fN+q++CXOkEOjjp7tFIA
	 kSqf1LRgcnAMlMOWIXdsC6RvjyMJUsWa9723Z119xEndySiyCnMgr6X+7Q0h4ZPwWbcFD
	 o7l/DelAuQIGQBopPf8WETeDz05fiv4an2ZzGSaiSwoylD1BGn/nb4yORcCBpRxcPNiFs
	 h+vejrAEC1quFb59LEAyP+/ozq4n+BJMcDzoTdUQDBxDSeWzYGijuNlczRamT3amFnMeM
	 TLE8W37b4uO4dn5xUGo+3YZ5Gz390hzIXKPzFH7BHsUbMIz+CcDBET/p8l0kSmnWZ+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GnxNgN9z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C21606A32C;
	Thu, 17 Dec 2026 00:05:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GnxNgN9z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 353FC1F00936;
	Thu, 17 Dec 2026 00:05:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797465914;
	bh=ksBTFmFpONabG2hpB/FUyALketqO856SBWRP1jIeN6s=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=GnxNgN9zs56tp+PIEZTNmFkA1Q1Tpl09W4DHVgnmHJZu1JXeGp4OWgQRUCLGj8QmN
	 Q5jP/N/W458cdp3id8KjQ7KJoFolFj2OqlWduNbmFO+gfJzRQZzuQZnOzm16Qt6rye
	 TeNx15il7qVNreaEcYI/hjGQ16cgJEKTHG83NT5dw79eo3nx7N4ZcbLZOUFjBaySdO
	 YWuiInZCHxCg0oAPXzC16lIIVP/9r4MFuEXx44n+7iLxcjgMwg/c8+m8+ptkIMml0A
	 HulS1pB7mCnom/BsW2vvtf2yyw+WlwKov23qW+Cos/KjcIyHZ4Qfc8OCb6rUspPKmy
	 P+HccczhfRzHg==
Subject: Re: [PATCH net-next v21 02/15] net: homa: create homa_wire.h
From: netdev-bot+sashiko@kernel.org
To: ouster@cs.stanford.edu
Cc: netdev@vger.kernel.org, pabeni@redhat.com, edumazet@google.com,
 horms@kernel.org, kuba@kernel.org, skhan@linuxfoundation.org,
 bagasdotme@gmail.com, linux-doc@vger.kernel.org, corbet@lwn.net
Date: Thu, 17 Dec 2026 00:05:13 +0000
Message-ID: <179746591380.3147.5792657944623333640@kernel.org>
In-Reply-To: <20261215214635.67984-3-ouster@cs.stanford.edu>
References: <20261215214635.67984-3-ouster@cs.stanford.edu>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The @doff comment for struct homa_common_hdr in
  net/homa/homa_wire.h (lines 111-117) says that in DATA packets the TCP…
- [Low] HOMA_MAX_HEADER (net/homa/homa_wire.h:61-63) is documented as
  "Number of bytes in the largest Homa header" but is 90.
- [Low] Several comments in net/homa/homa_wire.h refer to code or
  features that do not exist anywhere in the series.
- [Low] enum homa_packet_type in net/homa/homa_wire.h (lines 15-30) adds
  unprefixed identifiers (DATA, RESEND, RPC_UNKNOWN, BUSY, NEED_ACK,…
- [Low] The definitions of HOMA_ETH_FRAME_OVERHEAD and HOMA_ETH_OVERHEAD
  in net/homa/homa_wire.h (lines 40-51) contradict each other.
- [Low] In net/homa/homa_wire.h the block comment that begins "struct
  homa_data_hdr - Contains data for part or all of a Homa message" (line…

--

net: homa: create homa_wire.h

This commit adds net/homa/homa_wire.h, which defines the on-the-wire
packet formats for Homa. It covers the TCP-like common header, the
DATA/RESEND/RPC_UNKNOWN/BUSY/NEED_ACK/ACK headers, and the related size
constants and helpers.

> diff --git a/net/homa/homa_wire.h b/net/homa/homa_wire.h
> new file mode 100644
> index 0000000000000..39759b6fbf59c
> --- /dev/null
> +++ b/net/homa/homa_wire.h
> @@ -0,0 +1,371 @@

[ ... ]

> +enum homa_packet_type {
> +	DATA               = 0x10,
> +	RESEND             = 0x12,
> +	RPC_UNKNOWN        = 0x13,
> +	BUSY               = 0x14,
> +	NEED_ACK           = 0x17,
> +	ACK                = 0x18,
> +	MAX_OP             = 0x18,

[Severity: Low]
This isn't a bug, but these enumerators have generic names with no
prefix. They live in a header that every Homa source file includes, and
that header also pulls in net/tcp.h.

Some of these names are already macros elsewhere in the tree:

include/scsi/sg.h:
#define BUSY                 0x04

include/sound/emu10k1.h:
#define DATA			0x04

include/linux/parport_pc.h:
#define DATA(p)     ((p)->base    + 0x0)

Homa's includes don't reach any of these today. Would a HOMA_ prefix
(for example HOMA_DATA) be safer? Without one, a later include change
could break the build or quietly change these values.

> +	/* If you add a new type here, you must also do the following:
> +	 * 1. Change MAX_OP so it is the highest valid opcode
> +	 * 2. Add support for the new opcode in homa_print_packet,
> +	 *    homa_print_packet_short, homa_symbol_for_type, and mock_skb_alloc.
> +	 * 3. Add the header length to header_lengths in homa_plumbing.c.
> +	 * 4. Add length validation for the header in homa_load.
> +	 */
> +};

[ ... ]

> +/**
> + * define HOMA_ETH_FRAME_OVERHEAD - Additional overhead bytes for each
> + * Ethernet packet that are not included in the packet header (preamble,
> + * start frame delimiter, CRC, and inter-packet gap).
> + */
> +#define HOMA_ETH_FRAME_OVERHEAD 24
> +
> +/**
> + * define HOMA_ETH_OVERHEAD - Number of bytes per Ethernet packet for Ethernet
> + * header, CRC, preamble, and inter-packet gap.
> + */
> +#define HOMA_ETH_OVERHEAD (18 + HOMA_ETH_FRAME_OVERHEAD)

[Severity: Low]
Is the CRC counted twice here? HOMA_ETH_FRAME_OVERHEAD already includes
the CRC (7 + 1 + 4 + 12 = 24). HOMA_ETH_OVERHEAD then adds another 18,
and its comment lists only the Ethernet header, CRC, preamble and
inter-packet gap.

If the 18 is ETH_HLEN plus the FCS, the 42-byte total is 4 bytes more
than the untagged overhead of 38. If the 18 is the header plus an
802.1Q tag, the comment doesn't mention VLAN.

Neither macro seems to be used anywhere in net/homa/ by the end of the
series. Should they be fixed or removed?

[ ... ]

> +/**
> + * define HOMA_MAX_HEADER - Number of bytes in the largest Homa header.
> + */
> +#define HOMA_MAX_HEADER 90

[Severity: Low]
Does this value match the comment? The largest header defined in this
file looks like struct homa_ack_hdr:

  28 (homa_common_hdr) + 2 (num_acks) + 5 * 10 (homa_ack) = 80

homa_data_hdr is 56 bytes and homa_resend_hdr is 36.

Later in the series ("net: homa: create homa_plumbing.c"), homa_load()
adds BUILD_BUG_ON checks against HOMA_MAX_HEADER, so 90 is still a safe
upper bound. The only effect is pulling or allocating a few extra bytes.

Should the value be 80, or should the comment call it an upper bound?

[ ... ]

> +	/**
> +	 * @doff: High order 4 bits correspond to the Data Offset field of a
> +	 * TCP header. In DATA packets they hold the number of 4-byte chunks
> +	 * in a homa_data_hdr; used by TSO to determine where the replicated
> +	 * header portion ends. For other packets the offset is always 5
> +	 * (standard TCP header length); other values may cause some NICs
> +	 * (such as Intel E810-C) to drop outgoing data packets when TCP
> +	 * hijacking is enabled. The low-order bits are always 0.
> +	 */
> +	u8 doff;

[Severity: Low]
Does this describe what the sender actually puts in doff?
sizeof(struct homa_data_hdr) is 56 bytes (14 words), because it
includes the trailing seg field.

The GSO diagram below and homa_msg_bytes() both assume the replicated
header ends before seg, which makes it 52 bytes (13 words). The sender
in homa_tx_skb_alloc() later in the series does the same:

  homa_set_doff(skb, sizeof(struct homa_data_hdr) -
                sizeof(struct homa_seg_hdr));

Suppose doff were set the way this comment says. TSO/GSO would then
copy segment 0's seg.offset into every generated packet. The receiver
would treat each later segment's own homa_seg_hdr as 4 bytes of
payload.

Could the comment say "excluding the trailing homa_seg_hdr"? A named
constant for the replicated header length would also work.

[ ... ]

> +/* struct homa_data_hdr - Contains data for part or all of a Homa message.
> + * An incoming packet consists of a homa_data_hdr followed by message data.
> + * An outgoing packet can have this simple format as well, or it can be
> + * structured as a GSO packet with the following format:

[ ... ]

> + * TSO may not adjust @homa_common_hdr.sequence in the segments, so Homa
> + * sprinkles correct offsets (in homa_seg_hdrs) throughout the segment data;
> + * TSO/GSO will include a different homa_seg_hdr in each generated packet.
> + */
> +struct homa_seg_hdr {

[Severity: Low]
This isn't a bug, but this comment describes struct homa_data_hdr and
sits directly above struct homa_seg_hdr. It also opens with /* rather
than /**, so kernel-doc won't attach it to either struct.

The diagram labels (data_header, seg_header) don't match any type name.
Unlike the other structs in this file, homa_data_hdr also has no member
docs for common, reserved1, reserved2 or pad.

Could this be moved onto struct homa_data_hdr as a kernel-doc comment?

[ ... ]

> +struct homa_data_hdr {
> +	struct homa_common_hdr common;
> +
> +	/** @msg_length: Total #bytes in the message. */
> +	__be32 msg_length;
> +
> +	__be32 reserved1;
> +
> +	/** @ack: If the @client_id field of this is nonzero, provides info
> +	 * about an RPC that the recipient can now safely free. Note: in
> +	 * TSO packets this will get duplicated in each of the segments;
> +	 * in order to avoid repeated attempts to ack the same RPC,
> +	 * homa_gro_receive will clear this field in all segments but the
> +	 * first.
> +	 */
> +	struct homa_ack ack;

[Severity: Low]
Where is homa_gro_receive? I couldn't find it, or any other Homa GRO
handler, in net/homa/ at the end of the series ("net: homa: create
Makefile and Kconfig").

The sender does produce the duplicates. homa_tx_skb_alloc() fills
h->ack through homa_route_get_acks() and builds SKB_GSO_TCPV4/V6 skbs,
and the ack is inside the replicated header. Each segment then reaches
this code in homa_data_pkt():

  if (h->ack.client_id) {
          const struct in6_addr saddr = skb_canonical_ipv6_saddr(skb);

          homa_rpc_ack(rpc->hsk, rpc, &saddr, 1, &h->ack);
  }

So homa_rpc_ack() runs once per segment. Each call drops and retakes
the RPC lock and does a lookup, and only the first lookup succeeds.
The result is wasted work, not wrong state, but this comment promises
de-duplication that never happens.

Other comments in this header have the same problem:

The opcode checklist in enum homa_packet_type names homa_print_packet,
homa_print_packet_short, homa_symbol_for_type and mock_skb_alloc. None
of them exist in net/homa/.

The @doff and @checksum comments refer to "TCP hijacking", which has no
implementation in the series.

Should these comments be updated to match the code being submitted?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215214635.67984-1-ouster%40cs.stanford.edu
