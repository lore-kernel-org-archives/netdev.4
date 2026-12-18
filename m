Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589374;
	b=VoWozddwp82FmlQVp2gfnTF6yIsDexBUUJgTyKktsU1OpSFZhwaPxDPpksyLf9wh5DQt
	 wpsqayd/q24qaTQ2rKQ1xn5yx9uZYfsf2FR1JYvXtOVihWdrJc2WSs8n2EclRQyY5ooDK
	 Nu546+JtFHR3LsKuS/do9W+/qZ+uzZAv2CGTSucvxG2NrZSN+exTCvAGCFmPTs+hByFnE
	 TetsknYlpbNm930HNi7BvsTgX3XWBqH9HU9OVRPilVxOjLuIqbB4aocEU0g4SkPJZmhh5
	 5kl0+NQtHBXW0t7E8uvAdva08lZHyNx9wgIJhX3hjkgXHmZOKJEFT13eNJZlMEDijCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L7P4pPFAXLga6tOJPiYzYKLRKJniaP8CFcVBQk6qWwE=;
	b=bNaTIVtLg1UNSOnXNzbLqkhhWc7Ri0j4k8MXDqERfqiOVovBIFzdYiUWd67W1rVckqsr
	 fKCRaxR1ARvVKekvED+GkSicu/RzehxnQGa0wnY0Hdtxta6eZLeLV4C04FBNsY/1HWK6k
	 5PmzpT9t9hR/xeIBxksTl5pQruMuUJtIY8YmgbCOsna79OdyzyzZxZwl7wsrPj6ofeKGa
	 UDfyUvWwS0HHIijJemSGiGxmS1dw/ooGCQYL4vYK73/h9SKsHPk7T5NshHJ1W/USo9BKV
	 ggWxbgX+RL1zreZFWcQaGfOkCSS6gcv8tUEUgWZ+4XeSilDVWMX48iGugYcqLvzNv5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=oK7ghoVr;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61798606A332
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61798606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=oK7ghoVr
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6c507d540a1so2439337a12.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:22:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797589372; x=1798194172; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L7P4pPFAXLga6tOJPiYzYKLRKJniaP8CFcVBQk6qWwE=;
        b=oK7ghoVrP/OxmTGde8Uc8pY56RbG5I45lQsSdXrEzjGy0e1gznZnhbQgUf1kt32Rwb
         y9whTt8jzStWm/jfygzQusdohR8IU6P3YHH2C56jLEln95ejXFew0i9Ypc66PN4i6AAV
         ZuxjQyYQHnZsKfpD9iDJ8ILRoGIFvEONTppQmsM9kQbP9DHlEZMrFTyFT9xyhpjgm4zL
         jkNWguLO3GS7ypsTj12EOcrUypNAjkd1vz11l+W7zyL8CXNnk5U6JqW7dHeEPvpgQRoS
         pnZq7CCy0bbAk3OoE5S+/zp9gsFYk7PJqqIn5XaYJ/Hqx2AR9LD3PgLKvk8RFKazVyXX
         pRvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589372; x=1798194172;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L7P4pPFAXLga6tOJPiYzYKLRKJniaP8CFcVBQk6qWwE=;
        b=tcXr23dO3OQH8Hd9aJ46eaw7mbr5E0rZN5+ZeZyLA77lWg8z5EOR3WdCYWAhyAfB4v
         BCdynwE6g303Z8rSLchA+hr0JbeLFIN604BpxLzWeVrx1dbFHPvKvyLs9e0yanST1yHx
         gm6aS4W3zLqkWx7yLLBbxYJ/9a+OJjdcgVPWxn4WaQSlXIEGWyNQWpOuTbJQJaHTpxRb
         Eq4or/0OUVXt4gox3oIbKZOuJ1R8hizLb2BpXt+F3AsGm3mYwXr+q9x4hLkQIlwOoSPe
         ChWq/0u342xieks7DkF9XLlKXx7FPdd5jVyObT7Yna2L9jcj7I2MkAfgoCi02p33bUzK
         ddRQ==
X-Forwarded-Encrypted: i=1; AL+hErFZ82syNalRA18Ol+T2r0ppcY0UVt7A6j60aYLc2h5VGwgnB1ZadLd5AQvukQssuXXHbsYSTlE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmWc0KtGelTSDE+x2+DNdP7niZg+LmEGmrxtH2ZqSMNsjIolak
	7HZIDLEgzoMl5AP5cKcaLIjuPf+YxW3cl8Rambppn4tcMptpKJKzEu6xK+0PNU0nXA==
X-Gm-Gg: AZFdTZc3NF/kaC4Z5EmnGOQsfjgfpsb9mQKY6K/hzR++2cSIKeDdmtCSTKk6VmSkJTO
	+cjgWk3VM8RRzXdghIhYfvMHztsNfoCplFHA1gOJJMjEz0RCCAaIMJRNOSpNDBSHUnOAGqmA94P
	UEiUTeNu5u1nRipgxr34rSIVjQkotOHSZdJ9rBrjptZDI7lxfWkMfHMKy4T5AoPUmSEL8/X6YCr
	0ffnUIv0NquiOJgAzMC7T9YfYVoDOfrI4NqMLjWZg8bQC9MVkQPZ8YRa7D2ESFL3l9g1kiHGMFp
	nSabIbYsVZAXBNdKSbUmLCIkhaipWeK+PXeH6ltkknumRWlBFJp97E6HrZb3/hhjCNIRzRfk+uk
	ov5r6ITrBG2V5Ow38O467N8U9TXV0eUz+jhiVj/YP3Mjjrv/kuk17g3fT7scm1uQuZgcJ4fYtVp
	g7qaFlweFwevC2AxVcutQmfsc0dkLkbuoHig/5giG01FVkbCH092AaIpcf7dx8Y8zdj00Yz0Swl
	af1z6BB9kdx4g3JkWDR07RJAcVM937FcD6FxlZ6kTO184Is7z8FnG82A1WaiuHCOVUFg+gjWb+K
	aghxhcUPbYkkYU65t5P6dkpgUy5yEyRMDbQud9bujWfm/RZe7bynqKg+Kzo2ECC9di2vtNcgWit
	AWlEnsPLfV7ECom/I8I9VU7029dbmZt74kQHG6hvFSgLvVuTQhr/moZOBrQjKUMTngjkjQy9ETn
	0STTimqFndB8PicVKRGbRu0gq+eHURf5U11EG0oG4YroSNmKNhP6Rm2PKDsNjPzjGp16ULNSkpf
	PFlPud5Y9J8HTRgWcoV9aSmvSLaRm3zCDUY+FYY64TrA43ji4RJWzWf12PU5sQXNvGXkbZ1vm/2
	1xCkTG1TLzli0M4sbbSWHXoa1mmNWnV18gc=
X-Received: by 2002:a05:6402:4442:b0:6bb:ea98:5111 with SMTP id 4fb4d7f45d1cf-6cb36342934mr2718855a12.28.1797589371673;
        Fri, 18 Dec 2026 02:22:51 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3891592a12.21.2026.12.18.02.22.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:22:51 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Ilan Tayari <ilant@mellanox.com>,
	Antony Antony <antony@phenome.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ipsec-next v3 0/2] xfrm: set the inner transport header in BEET mode
Date: Fri, 18 Dec 2026 11:22:50 +0100
Message-ID: <cover.1797588978.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A BEET SA drops every forwarded TCP GSO packet that takes the ESP GSO
path, with an offload device and also in software once esp4_offload or
esp6_offload is registered: the BEET encap functions leave
inner_transport_header unset and qdisc_pkt_len_segs_init() drops the
packet as SKB_DROP_REASON_SKB_BAD_GSO. Patch 1 saves the inner
transport header in BEET mode as transport mode does. Patch 2 adds
IPv4 and IPv6 cases for it to xfrm_state.sh, without an offload device.

Found while chasing GSO drops on forwarded tunnel traffic. In QEMU on
ipsec-next 4d12fa4df5c1, with tools/testing/selftests/net/config, the
two new cases fail without patch 1 in 3 of 3 runs (237 to 599 packets
dropped on s1's egress) and pass with it in 3 of 3; the ten existing
xfrm_state.sh cases pass with it. On a kernel without the ESP offload
types the v2 cases passed without patch 1 (3 of 3 runs); they now skip.

The inner transport header comes from skb_transport_offset(), as in
transport and tunnel mode. For forwarded IPv6 with a Destination Options
or Routing header that offset is the extension header, which plain IPv6
forwarding hands to qdisc_pkt_len_segs_init() and
skb_gso_validate_network_len() as well; that is for a core fix, outside
this series. The segmentation of a BEET packet walks the inner headers
itself and does not read this offset.

I used Claude (Anthropic) to help write these patches.

Changes in v3:
- Patch 1: Fixes: f1bd7d659ef0 back; forwarded BEET TCP GSO worked until
  7fb4c1967011 (Sashiko)
- Patch 2: load the ESP offload module of each case before its SAs are
  added and skip with a reason when it is not available, since an SA
  takes the offload type only when it is added; print a reason when
  socat is missing; stop the listener when the sender failed; remove
  the temporary file in cleanup() (Sashiko)
v2: https://lore.kernel.org/all/cover.1797092914.git.julius@bairaktaris.de/

Changes in v2:
- target ipsec-next instead of ipsec: the bug was reproduced in QEMU
  only, not on a real setup; the Fixes: tag is gone and the message
  names f1bd7d659ef0 instead
- add the xfrm_state.sh cases (Antony Antony)
- name 7fb4c1967011 in the commit message as the commit since which
  the packets are dropped (Sashiko)
v1: https://lore.kernel.org/all/20261206230503.627379-1-julius@bairaktaris.de/

Julius Bairaktaris (2):
  xfrm: set the inner transport header in BEET mode
  selftests: net: xfrm_state: test TCP GSO forwarded into a BEET SA

 net/xfrm/xfrm_output.c                    |  8 +++
 tools/testing/selftests/net/config        |  2 +
 tools/testing/selftests/net/xfrm_state.sh | 85 ++++++++++++++++++++++-
 3 files changed, 94 insertions(+), 1 deletion(-)


base-commit: 4d12fa4df5c15cebc587644e84b8f972874e66f1
-- 
2.53.0

