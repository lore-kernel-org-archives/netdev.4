Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665854;
	b=us6qahXDj7/6VUZB81XaIQ0gSGplB3GX+IfjL0UeuySabin1J6BNyjbYYI/7j148RrOa
	 JFLT2QJxw3CZUYa/67e4crfQI1fSVj7vSq4gMxyNZJgjmEBW8hoTJYvVOQFjwSf1Un+pg
	 UVMC5bT2jz7AWh3reQySP58WMrgFyhppftVUL5DCkGXm9dKJZRsdv8i/OkwmMxqgNPX6B
	 jzvxDQTIS9lC77NjIfa6zsNohynHUREv6U/PYaAWRSK2+7SENwpC/Xm/fI42JB515s6ni
	 vYrVtX2Twwa3l9K7s79mkV///kKDha84Beab7TpBew3T6FDZgafc4J6048/zUQmAcWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665854;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0Y8sPUj/KCtMfkaxGEJ//eotYL4QA9mOGIvAkJKiHp8=;
	b=oLdKaB0GdpMPYf/a2xqPp/8OZlXArIsYbAOtO2vkupp+aiOMfwiwR3yPVhdEYERJ/7al
	 dlaSk8GDeJKstHM7mOdl6r3ioz9HUiWEArYWrn8/1MjjLzajcv0eNVRJ483oBC6M2bNdT
	 JgBPw7JvuBqeKgZD1loap5SbFVhWbnphBIbpYj3IL+cX4bPBY6OBFjP/1TQ6MkkGn7UEX
	 Y6kHZY9KY4kpfogEeDhaAU/Fu/oAr4wQJ8eNFi6CngkCvL2Q7rUL0P+oN0pmgxDTTxY7r
	 pnqUWlXBpiu6FZlre3eZX5oSQTpbkpOVUs7F7pYGKgvAqsQEX8DgjNCD1M1fuaMD2MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5909A606A330;
	Mon,  7 Dec 2026 17:50:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5909A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 788A9C92FE; Tue,  8 Dec 2026 02:50:47 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Michael S. Tsirkin <mst@redhat.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Jason Wang <jasowangio@gmail.com>,
	netdev@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	David S. Miller <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	Eugenio Pérez <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Richard Weinberger <richard@nod.at>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chris Arges <carges@cloudflare.com>,
	Paulos Yibelo <habte.yibelo@gmail.com>,
	Björn Töpel <bjorn@kernel.org>,
	virtualization@lists.linux.dev,
	linux-um@lists.infradead.org,
	linux-doc@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH RFC net v12 0/7] more virtio-net csum hardening
Date: Tue, 08 Dec 2026 01:34:20 +0900
Message-ID: <20261207.rfcv12.87594.0.zakinko@snowrabbit.org>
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
Content-Transfer-Encoding: 8bit

Michael's series again, now v12. Patches 1-4 and 6 are his; patches 5
and 7 are mine. v11 did not link with CONFIG_PACKET=m, sorry about
that. The other changes come from Sashiko's review of v11.

Changes since v11:
- Rebased on net 6902a2bb708c. 7ea2308ccebc changed the conditions
  around the two pskb_trim() calls that patch 2 moves.
- Patch 4: has_eth compares header_ops->parse_protocol with
  eth_header_parse_protocol(). eth_header_ops is not exported.
- Patch 4: skb->protocol is put back when validation fails. On an
  IFF_TUN device, a frame with proto 0 in the packet info header that
  failed validation went on as ETH_P_IP.
- Patch 4: af_packet reads dev->header_ops and dev->type once.
- Patch 4: on a device whose link layer header is not Ethernet,
  AF_PACKET no longer validates; the checksum is completed and GSO is
  dropped. On an NBMA ipgre device the sender writes the template the
  outer IP header is built from, and a frame that validated as IPv4/UDP
  left as another IP protocol, still CHECKSUM_PARTIAL.
- Patch 5: with an odd number of bytes between the outer UDP header and
  the inner transport header, or with padding behind the datagram,
  lco_csum() gave a wrong outer checksum. The inner checksum is
  completed then, and the outer one summed in full. A UDP length that
  does not fit the frame is refused on both paths.
- Patch 5: with a Routing header in the outer IPv6 header, the
  pseudo-header takes the final destination from it (RFC 8200, 8.1).
  Type 2 and segment routing headers are read; a packet with another
  type is dropped, where it used to leave with a wrong checksum.
- Patch 6: the netns is read under RCU.
- Patch 7 is new. The validation dropped GSO packets with NSH in front
  of the IP header, and tools/testing/selftests/net/nsh_gso.sh sent
  nothing. It is a separate patch so that it is easy to drop, or to
  fold into patch 4.

I replied to Sashiko with what I measured for each finding, and why
some are left as they are.

The two issues Michael listed as open in v7 are still open, hence the
RFC: the inner packet of a tunnel can have a valid header at
inner_nh_offset that overlaps the real transport header, and completing
the checksum at input breaks nf/BPF programs that edit the payload and
rely on CHECKSUM_PARTIAL.

For the bot that asked on v10 and v11: the issue is not theoretical.
It was reported by Paulos Yibelo, with more variants from the people
credited in patch 4. Injecting, through a tap with a virtio_net_hdr, a
frame whose csum_start and csum_offset point away from the transport
checksum, a kprobe on __dev_queue_xmit() showed the skb still
CHECKSUM_PARTIAL with csum_start inside the payload.

I ran the checks from v9 to v11 and the new ones on the base, on v11
rebased and on v12, in a VM. Apart from the changes above, the only
difference between v11 and v12 is that a tagged frame that fails
validation on a vlan device now leaves with the skb->protocol it has
without the series. nsh_gso.sh passes with patch 7. The um vector
driver builds at each patch with W=1; I did not run it.

Michael S. Tsirkin (5):
  net: account for ingress-resolved virtio net hdr state
  um: vector: trim skbs before verifying the header
  virtio_net: parse tunnel csum_start little-endian
  net: resolve uncommon partial checksums at ingress
  net: add a sysctl to opt out of virtio net hdr checksum validation

Showta Ishizaki (2):
  net: virtio: compute the outer checksum of non-GSO tunnel packets
  virtio_net: validate checksum metadata behind NSH headers

 Documentation/admin-guide/sysctl/net.rst |  19 ++
 arch/um/drivers/vector_kern.c            |   6 +-
 arch/um/drivers/vector_transports.c      |   4 +-
 drivers/net/tap.c                        |   4 +-
 drivers/net/tun.c                        |  44 ++-
 drivers/net/tun_vnet.h                   |   4 +-
 drivers/net/virtio_net.c                 |   2 +-
 include/linux/virtio_net.h               | 395 ++++++++++++++++++++++-
 include/net/netns/core.h                 |   1 +
 net/core/dev.c                           |   7 +
 net/core/net_namespace.c                 |   1 +
 net/core/sysctl_net_core.c               |  50 +++
 net/packet/af_packet.c                   |  37 ++-
 13 files changed, 550 insertions(+), 24 deletions(-)


base-commit: 6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2
-- 
2.54.0 (Apple Git-157)

