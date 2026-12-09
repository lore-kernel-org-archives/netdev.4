Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823698;
	b=zmygQBFIe9LrtT/KnIfO7RrBt6K3QzaEm/750E9TrigH6NTYnBhXDEmvtCwVaWJcqAm0
	 oZH2KvRzWFdsrLaaR720KEtiXfkGa5oebPY++C0BujUUgNnAf47TyDQXoM8hrfmwrTXZP
	 eIUBcuzdElOTsh+PB+ibe5alyjuUWzz/YBIJEBVSQunZasacxHD/eHACFPmi42Zml0C7O
	 a5Aa5RLgnEpRcptB5TES9MrPhr08Zbfkb6EIfSv9lUu+bfj90USYcleG2pJrL0BURbhvx
	 j6BevJsQS5BuyGKEpaFcj9v9b4AoiU5190rqvsc+osae8/7+ZT5FPGqtYTGlB/Vxnlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823698;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qUVCNzd6BoqH5QacUT2uxNXyfAHVYTpZIQujkzIBmLQ=;
	b=ZyE8eDAs9C3Xs0iNJUn/clcL3NZG6cUDlTSHxdQg3jeXRqDOyP5b4Wh+vzS62th5RAhJ
	 sPtbv7LiJzJ/W4NFTD+48kJPJYrrm86GER1ODMWBXUn7BhiGkft6ai4FXKzc7vTrtdrc5
	 oWOPU8EaEmY9d+YMQOfdtRLmGFKZbpLYqJBgg66esV9D5mtBR0SCKUj9GBWlB92pYhAXD
	 R3QCDz3uu3AiI0lSPLkPz5alHu1+6phDpzlOI9XB+EEPCmqMVt8I4s+fKsRJIkk3MVsK4
	 oHqcWz+AGZ+vp7kqFXY1PRgjT0WYxdkNwBKyBre+Ugpf10GcITl8C4uQjkBue36Vu+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6rLJH+Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7BD6606A6A7
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 13:41:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6rLJH+Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B80221F0092B;
	Wed,  9 Dec 2026 13:41:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796823698;
	bh=qUVCNzd6BoqH5QacUT2uxNXyfAHVYTpZIQujkzIBmLQ=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=O6rLJH+Q+gDt4OFaZrIFrDmyim6HVxvDB2TeLbn7ahcn7ETE8vtIVxXuTK2JsZf24
	 Byr/HgrNA2tL9YBy2SAjMAWHhOLRtm+f3snuIPsfNIV1o4SkK2CyIAflQVQ7LfEQ3C
	 xEaGsZEdmb7fhPtPMwGncWrC+sQMigYwsGWcvzAMM84twuUMBLeNsF9fc/Sm9FwtYz
	 pBnjHybTOaMX+4FII7PE/JFPD2Hz6QYz0mhRWcomdpmTa5jw03osgo3UcHBtCTemwR
	 JRNYJ0iFOwDgsG5vddvcmVVdtjDush/S9MaV1NGOKpx7JFwE3VrYsdUt7ViHfztoWY
	 8OmB6/mPkLOQA==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Magnus Karlsson <magnus.karlsson@intel.com>, netdev@vger.kernel.org,
 magnus.karlsson@intel.com, magnus.karlsson@gmail.com,
 maciej.fijalkowski@intel.com, sdf@fomichev.me, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 kerneljasonxing@gmail.com
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, jacob.e.keller@intel.com
Subject: Re: [PATCH net-next v2 01/11] xsk: add USO support for skb path
In-Reply-To: <20261208120959.1194255-2-magnus.karlsson@intel.com>
References: <20261208120959.1194255-1-magnus.karlsson@intel.com>
 <20261208120959.1194255-2-magnus.karlsson@intel.com>
Date: Wed, 09 Dec 2026 14:41:35 +0100
Message-ID: <87wlpiwoz4.fsf@all.your.base.are.belong.to.us>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Magnus Karlsson <magnus.karlsson@intel.com> writes:

> Add UDP Segmentation Offload (USO) to the AF_XDP Tx metadata interface
> and implement it for copy mode. An application submits one Ethernet
> frame holding a single IP and UDP header followed by the aggregate UDP
> payload, and the device emits a train of MTU-sized UDP datagrams.
>
> The uAPI adds the XDP_TXMD_FLAGS_USO flag and splits the reserved u32 in
> the request part of struct xsk_tx_metadata into two u16 fields:
> segment_size, the L4 payload bytes per output segment, and
> network_offset, the L3 header offset. The fields are not specific to
> UDP, so that a later TCP segmentation offload can reuse them with a flag
> of its own. USO requires XDP_TXMD_FLAGS_CHECKSUM, with csum_start
> pointing at the UDP header, csum_offset at its checksum field and the
> checksum field seeded with the partial pseudoheader checksum of the
> aggregate packet. It cannot be combined with XDP_TXMD_FLAGS_TIMESTAMP or
> XDP_UMEM_TX_SW_CSUM. Launch time is supported and applies to the start
> of the segmented packet.
>
> The request is turned into a GSO skb of type SKB_GSO_UDP_L4. Before
> transmission, the headers are validated. The link layer is not parsed:
> the IP header starts at network_offset and its version selects
> unfragmented IPv4 or IPv6 without extension headers, followed by UDP.
> The IP and UDP lengths must describe the aggregate packet, every output
> datagram must fit the MTU, and the number of segments is limited to
> UDP_MAX_SEGMENTS. As skb drivers find L3 through the EtherType, the skb
> path also requires the EtherType, after any VLAN tags, to lead to the
> same IP header. A request that fits in one datagram is sent as an
> ordinary checksum offload request.
>
> network_offset is part of the uAPI because csum_start only locates L4,
> while segmentation also needs the start of L3: the device rewrites the
> IP header of every datagram and needs the L2 and L3 lengths, and on
> the skb path it becomes the network header. With it, the kernel does
> not need to understand the link layer, and the fields can be reused
> later. Any future tunnel segmentation extension to the uAPI could then
> treat network_offset as the outer L3 offset and csum_start as the
> inner L4 offset, adding only the outer L4 and inner L3 offsets.
>
> AF_XDP never segments these packets itself. A request that produces more
> than one datagram is rejected unless the bound device advertises
> NETIF_F_GSO_UDP_L4, and the GSO skb is passed to its driver unsegmented.
> As with UDP_SEGMENT sockets, how the segmentation is carried out is up
> to the driver. Stacked devices such as VLAN or bonding forward the
> packet to a lower device that may segment it in software.
>
> A new pool field, tx_uso_supported, records whether USO requests are
> accepted on a pool. It is set only for Ethernet devices (ARPHRD_ETHER)
> and a Tx metadata area large enough for a USO request, and is cleared
> when XDP_UMEM_TX_SW_CSUM is used.
>
> The metadata is copied once before it is used, as user space can change
> it at any time. A USO request that fails validation is dropped: its
> buffers are completed and counted in tx_invalid_descs. Errors in other
> Tx metadata keep failing sendmsg() and leave the descriptor on the Tx
> ring, so the existing behaviour for non-USO requests is unchanged. A USO
> request that cannot be processed for lack of memory is also left on the
> Tx ring, and sendmsg() fails with -EAGAIN, unless part of it was already
> released to user space, either by an earlier call or while peeking
> further descriptors. That part may already have been reused, so the
> request is then dropped.
>
> Zero-copy mode is not supported yet. As for any invalid Tx metadata,
> zero-copy drivers ignore the metadata of a USO request and send the
> frame unsegmented.
>
> The header validator works on a raw header copy instead of an skb, so
> that the zero-copy path in a later patch can reuse it. It lives in
> the new files net/xdp/xsk_tx_uso.c and include/net/xsk_tx_uso.h.
>
> Reviewed-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
> Signed-off-by: Magnus Karlsson <magnus.karlsson@intel.com>

Reviewed-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
