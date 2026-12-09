Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823330;
	b=kYPSayQnLc9q7HRQd7P3UOtTc3yFtTdmirAOsYVJ8WIxObXLiO2RqYgXEajOnodfA7IC
	 3FW4eu5EXrfd8rgEhwpYTM3123yWztyNWnB3z+LYd435cDwNqd+ZwRt/XiH7iGmJn5r+O
	 zibulyd4eJVOA0cs/UZU//oKipMdtg8e9FwggXEpgtt++P4lUTB29quwSA7DADPiO/KDo
	 EqAq14rBb3pECby/rGwLb9wt/vmlVdhDrXDq61N4QvKog4bXc5n5AdIXNbKMp2WDZS4q+
	 rFCTHygiPetKgqb7O0kfIQh/MbFQ3WtXnJJmiq7QGbhYvrOClqRojxhVQPyOPDLf4Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823330;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QlqJLHPTHcEU8edU5oeBdORaDy+MJADkAcJfxLs1R5c=;
	b=E1XxH3q2rKgAKltCltC5XdsUCcEwEWYvxT73Gg61BtrKfHmBiLgder/bWxbmlcn8Xk82
	 /8FEqHT1rIs+P08sRNDXPeorGh0WVGyGMQ8qWeTf1Gu4mdXcf2CuI2yeVVmJcRP6KFlMl
	 PVAYB7kABdA2rYWKyN2P6pIV5I8BfJ2c0VJmn/NvYWi3iO7po5zQVM4NPHXu2iB5v3elz
	 TbK7lEOUSMHuSjz9YgOXSc0n2Us0lTFUyassg6lDLhpYmQkmUjS2ZUavdEilcW2DugvAG
	 +m9DLHba9zLoIOuVO+zeyfgeqbZ4ewChwXli0WIJ7x9/GDsdIh/C/0dyxiwZ3npHvAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D79AF606A32D;
	Wed,  9 Dec 2026 13:35:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D79AF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 7B33BC92FC; Wed,  9 Dec 2026 22:35:27 +0900 (JST)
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
	Jiri Pirko <jiri@resnulli.us>,
	virtualization@lists.linux.dev,
	linux-um@lists.infradead.org,
	linux-doc@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH RFC net v13 00/10] more virtio-net csum hardening
Date: Wed, 09 Dec 2026 22:34:16 +0900
Message-ID: <20261209.rfcv13-reply-bot.zakinko@snowrabbit.org>
In-Reply-To: <179681179264.3307.3490057953987648970@kernel.org>
References: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
	<179681179264.3307.3490057953987648970@kernel.org>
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

This is not theoretical. The underlying issue was reported by Paulos
Yibelo, with more variants from the people credited in patch 4.
Injecting, through a tap with a virtio_net_hdr, a frame whose csum_start
and csum_offset point away from the transport checksum, a kprobe on
__dev_queue_xmit() showed the skb still CHECKSUM_PARTIAL with csum_start
inside the payload. With the series the checksum is completed at
ingress, or the frame is dropped when it is GSO.

For what changed in v13, in an arm64 VM:

- With v12, root in a user namespace could pass a writable fd of the
  sysctl to root in the initial user namespace, and the write turned
  validation off for that network namespace; with v13 the open fails.
- v12 accepted a UDP tunnel GSO packet with NSH in front of the outer IP
  header and an IPv6 packet with two Routing headers that both have
  segments left; with v13 the write fails with EINVAL.
- Plain IPIP, GRE, VXLAN and GENEVE packets from a guest without tunnel
  offload kept CHECKSUM_PARTIAL on the base kernel and were completed by
  v12; with v13 they are kept again.

The double free in vector_legacy_rx(), bond or team over an IFF_TUN
device, ppp and teql with SOCK_RAW, and the team type change race were
found by reading the code; I did not trigger them. For the race I
changed the type of a team 100 times while sending through it and saw
nothing.

Showta
