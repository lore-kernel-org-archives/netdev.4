Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797092707;
	b=352qS9IQ0a0yW44K7YgDCKComOH1xNvwlmvpLu+6TEJTD2CUVb+HOoNjIMeafBwUksiy
	 M+2JoEOXWwnV9KCv8HnBu4A9j8qU5TRSEczxV8D+NNXSVuu8loLk+fYQup8avYBt14Qjn
	 PSRcWAxGo2GZZ9p9RksjPXcqlY/XzaF/7sBaHHOo1HnxdDrwav1zPuALDhkWJgq+X9JJs
	 jFEXzalJ4otiYBAegKoOL1m0CgeNZYD+JCb9FCF06qQdxsCRptvZfy7FpNRtcUTwxLm3H
	 LOOAEWRWVcT8tr1C3RNjoMnKIB87f1MCYDtrvaYm+0uLwB/qQn12gW4/yJor+on5ILg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797092707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DVSKuvRT/rUlPi5nYz5ppXZpwY8O8HEEEbKrgrTtX7I=;
	b=IoHIwBbGLhAP0bNjMGVLefbt3/Gu88tI3/jiGNx9bl7fDXdPwqOfRZKW4x1vUxNBSe+c
	 r0GVTEFITIiaCfXw0ZHrdtcej9siPv5A1QN+OfqJyKv4zwnHuCzXHqRJNFHfh+GS157MB
	 SbWijFgYXgMS0RBUxdTspjMsBV7lcKVK5RdLe2Eji2vyZiN0cjQIsKGFCazwvN5+AKGM6
	 IHqxXjUKuvZ8EzrtCvEQWqwRDJYVujST+/qyQzuPki4nfNRgR/tIS911oMf3i+JaLlC9r
	 OB2+LcDEAD/hB3BzoG3tNMx05PN7On77g4ssrLaphOCdgusvj0+vKRx6tOJtsKIIK1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hGHguTcP;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D770606A31D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 16:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D770606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hGHguTcP
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso2620640a12.2
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 08:25:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797092706; x=1797697506; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DVSKuvRT/rUlPi5nYz5ppXZpwY8O8HEEEbKrgrTtX7I=;
        b=hGHguTcPM/YOfajpUavgugMhVCX/KFzdYMMt/DzW8LPeM1jivQOVK/z2f2THEcTQYQ
         5sfhVDpOyHrp9GNpRM+pZpHvQGngCkDu6yQUCIioNZj4MvKJZPpB3CsaPtec1sxRCWAQ
         h6/dHEvWuPfdRssW/jn5xiEenuxLjBzcFfD4Z7lm/wDhFmjcDZLfbn03L3BrvBIMmTWv
         EXRSJ2xOqS12uFQphxWkVRcj27O8ppNPKIRQShL3nHTCf7iRW3T5+/xFf/8zkF4WE71s
         dQF2/8Az5aNS1miYsBNgKsBosuyjH0vW131oaC1xi43bEawyOqVg01KP/CBWzMoRErQy
         EAXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797092706; x=1797697506;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DVSKuvRT/rUlPi5nYz5ppXZpwY8O8HEEEbKrgrTtX7I=;
        b=uZZBdYKRColKOl3J/0W0OX+E2q7PFSXjHGhvMCLVqz9pAmxj4UM5jYVpMmd0aZRitx
         lJcTHvFnDnGgIj2yV91PpBvNiCFH7L70lPwI1AvGy9+FGfE9a5ULQ2ueYAh4ZBE+gkl7
         KNwxy3asSWUNPV0iVEJ08E2lvG4xYCb3OnF9FT+gHO6Fpnt26eD5fhclI21ibuIXVzXX
         lAmzAWuMIm4MO1560Hsi1iXjoUGO2nKu8rwuZ3T+XPdq1W60ISLr+huO4D9I6F4nivAc
         RQ+6JdkiLAvvXdv4p+xW5Zs0a5qWb037m3htrMHJyiPmzxPSiF1SggmhS1XNguohnv85
         iYBg==
X-Gm-Message-State: AB4q+uHtg9LYJngh2TZKceX/dRXg+gblcaiSXW12aMteAaTywpDb6pNU
	v2CXHQPwMQa7F5LfIz1Abkgw/NyqpluU4SsRqduk7RFMhRSMw2aeLWIVrtKlcTqj2QIFbmni54f
	voKpuGSxh
X-Gm-Gg: AZFdTZcUeBpkgs7MWSa2zF1rtH4VDgbVz5yAwyTk45CTzl9BOVUGK7gnxusVROCL0pP
	Bco8jpiDJ8db5yQfTo9Ps7I/DTv/lpiOUlwCa7Wp/PprXgNaSwpO9kNmM1e1M5o0pIuDWUYmWth
	ghEGqpQTHafa2ub/TNxfBMH8yHstBF9bw8op4Uiz3YckgS2ApKdIY6bQYTaCT0UgLGVxD5rP0QX
	ceNFKpYhiIoMBpzk7LqKwnAEXTYc94p+vOfnuQt8IEsdPXrASx6lvsPAT4oEITkTvD5nunw1xB+
	Jb6R3DS2uW3YK72dtRxFk9xZTzcDvklY44tkDudQJouYtmBDXfJyYt1ZcJhyoj7mqMzmodNf0NI
	YLVcYPD7aCVk/doDv2mTmlpzehX+xZiDg+CaVYjto0mcWkUbiU3+esoymiEo+XLGPo6cgZGtQmA
	Xf7IfbOcCXH4IEyxl1I6l7GjEr2me+3eBrT6/oPP19wsOkpe3+EXM1AZD34ugbaH0zxkUB2ozKe
	t/ZAJjleAmijwIdtl/N/xCSAc2ETkYWKMichA0GPmyiBnduUcQYN5fYjgKnGmXvKHiRCU7P7PPk
	d1U+XJXEN5OLrpc6mnLwbcTVOZKTM7lpY65LFeuUwIaPqa/VqZDJn214bA+AQPhg2DZCWfzkRCH
	l8xkGwSaMSSgvOacx7H2YRJdFRoFjILDFx+Q2iMbzP0/jMGFPmfGLzWBd/qBdKafekqc0JBE+p3
	NmvnSXmEflJ1itjFaFjTgwH8zYg/4zlSF/uLgpC7eyFaQZ7L9C3/Oq6D4fcurAAhW3Tj5Uk9601
	CvkAS9mlr1ZHSe7Po0dsQrlnUJJfhgwxxirwdAluO7zXL8agDHPGbjyAjEYYnPhy+P5YwiuhhwB
	HdySBkL6ynA=
X-Received: by 2002:a05:6402:4518:b0:6b5:74dd:37ec with SMTP id 4fb4d7f45d1cf-6c3698eb112mr1002633a12.1.1797092705541;
        Sat, 12 Dec 2026 08:25:05 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([202.71.146.25])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40e5d883esm233190a12.37.2026.12.12.08.25.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:25:04 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	dsahern@kernel.org,
	idosch@nvidia.com,
	ncardwell@google.com,
	kuniyu@google.com,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	ecree.xilinx@gmail.com,
	andy.moreton@amd.com,
	alex.austin@amd.com,
	linux-net-drivers@amd.com,
	saeedm@nvidia.com,
	tariqt@nvidia.com,
	mbloch@nvidia.com,
	leon@kernel.org,
	linux-rdma@vger.kernel.org,
	alexei.starovoitov@gmail.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	nhudson@akamai.com,
	mboone@akamai.com,
	izaiahsun@gmail.com,
	zirajs7@gmail.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	shuah@kernel.org,
	bpf@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v7 0/3] net: keep the TCP fixed-ID flags on the header they describe
Date: Sat, 12 Dec 2026 17:24:58 +0100
Message-ID: <20261212162501.3576906-1-julius@bairaktaris.de>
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

GRO sets SKB_GSO_TCP_FIXEDID for a TCP packet whose IPv4 IDs do not
change. Since commit 3271f19bf7b9 ("net: gso: restore ids of outer ip
headers correctly") the flag describes the outermost header and
SKB_GSO_TCP_FIXEDID_INNER the inner one, so every path that adds or
removes a header would have to move the flags. None does, and a TCP
stream that GRO merged and that crosses a tunnel boundary is segmented
with the fixed-ID state of the wrong header.

Patch 2 lets SKB_GSO_TCP_FIXEDID describe the innermost header again and
replaces the inner flag with SKB_GSO_TCP_FIXEDID_OUTER, as Alexei
suggested in review of v1. iptunnel_handle_offloads() and the BPF LWT
encapsulation clear the outer flag when they add a header,
iptunnel_pull_offloads() and bpf_skb_adjust_room() at the MAC layer when
they remove one; at the network layer bpf_skb_adjust_room() keeps the
outer header and hands its flag to SKB_GSO_TCP_FIXEDID once the packet is
no longer encapsulated. ESP transport mode with crypto offload, which
keeps the IPv4 header, copies the inner flag to the outer one. GRO
of an IPv6 stream in an IPv4 tunnel sets the outer flag as it does for
an IPv4 stream, and xfrm_output() no longer treats a decapsulated packet
as an encapsulated one. Two flags cannot describe the middle header of a
packet with three IPv4 headers: software segmentation uses
SKB_GSO_TCP_FIXEDID for it, as it used SKB_GSO_TCP_FIXEDID_INNER before,
and geneve keeps that for the nested header its GRO hint decapsulation
leaves outermost. Patch 3 adds a selftest.

Patch 1 makes the xfrm output path expand a header-cloned head before it
writes to it: the mode and ESP outputs rewrote such a packet under its
clone, which a packet socket on an xfrm interface then read, and the
crypto offload path changes gso_type in the shared info, which it
already did for SKB_GSO_ESP and which patch 2 does for the outer flag as
well.

A host with GRO on its ingress device that forwards a TCP stream into or
out of an IPIP, GRE, VXLAN or crypto-offloaded ESP tunnel sends IPv4 IDs
that repeat across the segments of a tunnel's outer header, or that
change on a header whose IDs the sender kept fixed.

The hosted Sashiko AI review of v2 2/3 of my "ipmr: forward GSO multicast
packets" series reported the issue [1], its reviews of the later
versions the IPv6, xfrm_output() and selftest points, and the selftest
in patch 3 reproduces each.

Tested in QEMU (KVM, netdevsim for ESP offload, no hardware), the
selftest with 27 cases of 400 segments each:
- net-next (d5cf954cebe4, run for v6), the ESP cases, 1 run: 7 of 8
  fail; the ESP tunnel mode cases and the transport mode cases after
  VXLAN decapsulation, with fixed inner IDs or fixed VXLAN outer IDs,
  renumber 390 of 400 inner IDs, ESP tunnel mode after fraglist GRO
  increments no outer ID, and ESP transport mode after fraglist GRO
  loses 399 of 400 segments.
- v6 with iptunnel_pull_offloads() left without the clear of the outer
  flag, the ESP cases, 1 run: both new cases with fixed VXLAN
  outer IDs fail (no outer ID increments in tunnel mode, 390 inner IDs
  renumbered in transport mode), the rest pass.
- this series, the whole selftest, 3 runs: every case passes.
Two harnesses beside the selftest, on v6 rebased onto net-next
82560a7ce5dd7 and on this series, 1 run each:
- TCP SYNs forwarded into an xfrm interface with a BEET mode SA, read by
  a packet socket on the interface: with v6, 5 of 10 IPv4 and 5 of 10
  IPv6 headers start with the outer destination address and the ESP
  header; with this series none.
- An IPIP stream with fixed inner and incrementing outer IDs whose inner
  header a tc BPF program removes with bpf_skb_adjust_room() at the
  network layer, forwarded with software segmentation: with v6 the 400
  segments carry 10 distinct IDs; with this series 400.

Changes in v7:
- Patch 1: expand a header-cloned head in xfrm_skb_check_space(), before
  the mode and ESP outputs write to it, and unclone the GSO packet of the
  crypto offload path after the xfrm_output_gso() return (Sashiko).
- Patch 2: geneve copies SKB_GSO_TCP_FIXEDID to the outer flag instead of
  setting it for every TCP GSO packet; bpf_skb_adjust_room() at the
  network layer moves the outer flag to SKB_GSO_TCP_FIXEDID instead of
  clearing it; the outer flag copy in xfrm_output() is for transport mode
  only; the flowtable's tunnel pop is named in the message (Sashiko).
- Patch 3: build and parse the headers without unaligned accesses; wait
  for the receiver before writing a timeout message; skip the ESP cases
  when the netdevsim ports cannot be linked; handle "none" in capture()
  (Sashiko).
- Rebased onto net-next 82560a7ce5dd7.
- v6: https://lore.kernel.org/netdev/20261206165742.2696132-1-julius@bairaktaris.de/

Changes in v6:
- New patch 1: unclone the header of a GSO packet in the crypto offload
  path of xfrm_output() before gso_type is changed (Sashiko).
- Patch 2: its write of the outer flag in that path now comes after the
  unclone; geneve sets the outer flag for the nested IPv4 header that
  its GRO hint decapsulation leaves outermost.
- Patch 3: compare each inner ID with the one the sender wrote for that
  segment; add ESP cases with fixed IDs in the VXLAN header, which catch
  a decapsulation that keeps the outer flag; give every skip its reason;
  open the packet socket without a protocol and bind the receiver only
  (Sashiko).
- Rebased onto net-next 76c4fde24582.
- v5: https://lore.kernel.org/netdev/cover.1796423662.git.julius@bairaktaris.de/

Changes in v5:
- Patch 1: in xfrm_output(), clear skb->inner_protocol in the crypto
  offload path for a packet that is not encapsulated, so that the tunnel
  and transport mode outputs record its inner headers; after fraglist
  GRO and a decapsulation v4 dropped the ESP packet as SKB_BAD_GSO
  (Sashiko, Willem).
- Patch 2: check the 6in4 outer IDs against the values the sender wrote
  (Sashiko); add ESP cases after VXLAN decapsulation with fraglist GRO
  and in transport mode.
- Rebased onto net-next d5cf954cebe4.
- The flowtable's IPIP and IP6IP6 decapsulation keeps the encapsulation
  state of the removed header, with and without this series (Sashiko);
  that is a separate netfilter fix.
- v4: https://lore.kernel.org/netdev/cover.1795869698.git.julius@bairaktaris.de/
- v3: https://lore.kernel.org/netdev/cover.1795284858.git.julius@bairaktaris.de/
- v2: https://lore.kernel.org/netdev/cover.1794139176.git.julius@bairaktaris.de/
- v1: https://lore.kernel.org/netdev/cover.1792857378.git.julius@bairaktaris.de/

[1] https://lore.kernel.org/netdev/179182559332.434549.18294510093742639467@kernel.org/

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (3):
  xfrm: make the head private before the output path writes to it
  net: keep the TCP fixed-ID flags on the header they describe
  selftests: net: check TCP IP IDs across tunnels after GRO and GSO

 .../networking/segmentation-offloads.rst      |   8 +-
 .../net/ethernet/mellanox/mlx5/core/en_rx.c   |   8 +-
 drivers/net/ethernet/sfc/ef100_tx.c           |  12 +-
 drivers/net/geneve.c                          |   8 +
 include/linux/netdevice.h                     |   2 +-
 include/linux/skbuff.h                        |  15 +-
 include/net/ip_tunnels.h                      |   1 +
 include/uapi/linux/bpf.h                      |  10 +
 net/core/filter.c                             |  26 +-
 net/core/lwt_bpf.c                            |   2 +
 net/ipv4/af_inet.c                            |   9 +-
 net/ipv4/ip_tunnel_core.c                     |   2 +
 net/ipv4/tcp_offload.c                        |   7 +-
 net/ipv6/tcpv6_offload.c                      |   5 +-
 net/xfrm/xfrm_output.c                        |  32 +-
 tools/include/uapi/linux/bpf.h                |  10 +
 tools/testing/selftests/net/.gitignore        |   1 +
 tools/testing/selftests/net/Makefile          |   2 +
 tools/testing/selftests/net/tcp_fixedid.c     | 573 ++++++++++++++++++
 tools/testing/selftests/net/tcp_fixedid.sh    | 530 ++++++++++++++++
 20 files changed, 1230 insertions(+), 33 deletions(-)
 create mode 100644 tools/testing/selftests/net/tcp_fixedid.c
 create mode 100755 tools/testing/selftests/net/tcp_fixedid.sh


base-commit: 82560a7ce5dd73a01856b11124e81fd868e7bf54
-- 
2.53.0

