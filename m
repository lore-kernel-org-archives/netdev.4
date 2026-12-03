Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796262869;
	b=agefWhocoLC8t/mJAYddIXWtdhXNTzvughQ2RVSLVu7PuIGInngredk6D2tYIGdiCfAg
	 nMA5JJNn/q9K4Bvl2h0v+MQF1HzXu9Uj+X2qp/yejlLT/S77GCYaduzXP6KUGSdL8D2ZF
	 l97q4xekCHmvtUJSGJztvorTzMWCWWrblbcaTDQiVIerMqq8VF8WapLy2E5ryNmayGXP4
	 V7GAIsmI86yzO6aId19Xg7h6PSsgvxTpX58rF/zyJIvkiOXGfvQyTtLfPZRMt3JdJTrXC
	 Eme7eaooeJ98x2hIVdi3uKKkXShg7XI6ByMfm33hfpcMkso++bPyhjNtdj4J/OJNx9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796262869;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=StpfUQ8phXbVcIsPIi/7I+q/26/xbol3Ihj2ooaoOWM=;
	b=UQ4RMOwGzXCZ9PjsKWGqEFg8MbmT1Uo7OkETEzHYfMXWMZyTlN9Jwyi4O1nbTqVlGNoB
	 AJFSBEtCugegDeHC901f3woUf5cM0WgPEYQPna6ky43h2bA0R8vxwRXRcbKaRvTiP7XgE
	 GjJciE2wxbf4FxbjXzvCdHqBqjqXFJy8RnJqCfPQyUv/SSho48ctnY1sgYyvAHKgFCa7f
	 dZzWNTq4p+yVz5KHb3uIuormiG3YnhRnBDuNi3YVxhFDMGs0g8rkeq5RwwVxTFWzuxCk2
	 2Sq/Y4BjGoDF76X9glg4+LcgSpNgnpvGK+UDXHwTtC3XlZrBuq7J0QdXEkpOavTTaTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 043E1606A322;
	Thu,  3 Dec 2026 01:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 043E1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 2FEB9C92FC; Thu,  3 Dec 2026 10:54:27 +0900 (JST)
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
Subject: [PATCH RFC net v10 0/6] more virtio-net csum hardening
Date: Thu, 03 Dec 2026 10:53:19 +0900
Message-ID: <20261203.rfcv10.52108.0.zakinko@snowrabbit.org>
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

Michael's series again, now v10. Patches 1-4 and 6 are his; patch 5 is
mine. The only change since v9 is in patch 5.

Changes since v9:
- Patch 5: the non-GSO fallback summed skb->len - outer_th for the outer
  UDP checksum, which also covers trailing Ethernet padding, so a frame
  with non-zero padding got a wrong outer checksum. Sum uh->len instead,
  bounded so a length from the frame cannot over-read. Chris Arges found
  this in testing and sent the fix.

The two issues Michael listed as open in v7 are still open, hence the
RFC: the inner packet of a tunnel can have a valid header at
inner_nh_offset that overlaps the real transport header, and completing
the checksum at input breaks nf/BPF programs that edit the payload and
rely on CHECKSUM_PARTIAL.

Patches 1-4 and 6 are unchanged from v9 and were tested as described
there. For patch 5 I sent, through a tap bridged to a tap with no
offloads, a non-GSO UDP tunnel frame whose inner checksum is completed
in software (an inner more-fragments bit) with non-zero Ethernet
padding; without the fix the outer UDP checksum comes out wrong for both
a v4 and a v6 outer, with it they verify. Based on net e6474ead54b8, the
same base as v9; it also applies to current net (c1c39137dcc3).

Michael S. Tsirkin (5):
  net: account for ingress-resolved virtio net hdr state
  um: vector: trim skbs before verifying the header
  virtio_net: parse tunnel csum_start little-endian
  net: resolve uncommon partial checksums at ingress
  net: add a sysctl to opt out of virtio net hdr checksum validation

Showta Ishizaki (1):
  net: virtio: compute the outer checksum of non-GSO tunnel packets

 Documentation/admin-guide/sysctl/net.rst |  19 ++
 arch/um/drivers/vector_kern.c            |   6 +-
 arch/um/drivers/vector_transports.c      |   4 +-
 drivers/net/tap.c                        |   4 +-
 drivers/net/tun.c                        |  44 +++-
 drivers/net/tun_vnet.h                   |   4 +-
 drivers/net/virtio_net.c                 |   2 +-
 include/linux/virtio_net.h               | 263 ++++++++++++++++++++++-
 include/net/netns/core.h                 |   1 +
 net/core/dev.c                           |   7 +
 net/core/net_namespace.c                 |   1 +
 net/core/sysctl_net_core.c               |  50 +++++
 net/packet/af_packet.c                   |  21 +-
 13 files changed, 402 insertions(+), 24 deletions(-)


base-commit: e6474ead54b8acecb8b0462dde2d77f46d2b7dc1
-- 
2.54.0 (Apple Git-157)

