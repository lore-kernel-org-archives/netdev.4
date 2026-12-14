Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264792;
	b=Am4XPpp81m9vSj+RuZo4czyjmJ4eSfetX4GtOl8oKSBGcekIQrQcPwb+004JcWVRNoYV
	 RrPIYZ52CzjExBJXFCP/f7Gc4XzWZVQkn1lM7tGRXxxS/iwaCQC52lrCsIXeKWqWzGvMR
	 RT4tTL2G+rUChrt8zkLZ7g+njalDMejYcLbUOBrhmNSCjT4tBxoA4gcRDalNgjGSUTbcm
	 UNhz1qOyrVmfCm3DDnAhi7btbQuqmSeFPiF3obwpJcwb6qJcpTSjAjbJj5sr93/eWkGGj
	 xqhJkTAgHuCjZhHDv3LV7a1259otssieBWC6QVV8Qhn8EIzCB7IR60YG9Fcxyr6aUJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4p4t7ArDmtO0cJkALMmrLpqarMoRJmGfVV43ZF9gypw=;
	b=XfoBPIEwOV99/An+91dERG5++efp6heEPIXXwIRH+oylQnLcs1lleiPT2n/E8xt0BMmY
	 mmyZ8EV+Er0/GUVvbdqe0yzmi+UH4zbK1+foX2Q/mxExjqaI4fhGnXcJB/6VEafjMle56
	 02BF8PD/D1GfkT94oELFUyBvoJPYifcKqepocCIwdcmQ7UH0SFjPuomwtKqx5O0Bakm2N
	 HnBVc6YHbFTQnALcOJU7F2a+X2GB8RX/pq5IXPWXa8WaMXIYEbE3bXfXSZYv76g499628
	 okyk6Sy/Z+mjub7MpvmiduFXA/xz6WGtdeK1OrXgxVLPpg7nSPplCaSrG3ZZXQvas6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lf/OuC+p";
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6604D606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 16:13:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6604D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lf/OuC+p
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38699cf08dfso5405895eec.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 08:13:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797264791; x=1797869591; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4p4t7ArDmtO0cJkALMmrLpqarMoRJmGfVV43ZF9gypw=;
        b=lf/OuC+p4BPND1SRAWgJsqVFBy5k0Lmo+HgJHxaqLSbtMumVhNNSuKOCfM1ZFScqN3
         hx3yAQW0SLI/h94J4p35LAfUTUdu+Ji8rtOxf8iWGO6E0A9hqaAJj6O/Jf/IUZmaQpm2
         h4KnQKGZPAU3rIzbRSRGEAwCNDNjNhDdJgWFNDQ1ZJoxDmf6FZdBUJmkxYl17FHAA4x/
         fH8IcXWV47pKzf5dsb4q/wbXFu3qfNVidTcX0A0h3V8lEnM8bFgG8ubUwugWNwrBx0lk
         sjf4NUPS/l8YcCsXX8PHwrwvBaRDujuh05YeuWOVnP6t5tRsY7WcViNvMxWJ/Fch/IrM
         JsDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264791; x=1797869591;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4p4t7ArDmtO0cJkALMmrLpqarMoRJmGfVV43ZF9gypw=;
        b=wgEXWRocOMYnZSPtct0+7EJaytFcv1IYeVKnGVIGIm1w4GQ/3U0fY0VXL/BiC66OPh
         WpL8Z4uscXyy7Gtjnfy1yV7AwR7n0iUuIbgSbSquhwhvLMKUYdBq4lSsDtzNKkXmwizr
         8bA724DZaQM2Xux6zF0G7+hvkOQxo1HDmDR0lw7uY+eX2Pko7Bo+HcnLbVVoA6S1pjEE
         2RqsvfWNnK30piI7Y/1XZFCQcTUZZcjMBPOdcU5TxmoO1Dr4xu4NmF2r6Bp0vY3Xttac
         hGAIpiz0qHtGKVUUePbCoO80q6xGGSEg1M3D4KHcllqas+CGsHdxxwirdjg/7Kas+0fz
         gPtA==
X-Forwarded-Encrypted: i=1; AL+hErFCtlRwnrRa5wtTZr7RmcNZrATF9apeyPEcQEYpNx0Qf2YyaImLWLx76cMOQsPOTIV/eSk8k1Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEltlNPvwpggVHlOuz8XC8CKHA4lPXcp1eU+BlS//OPJxUEWUE
	82+Y1qHu0K2IT48N113cON0UOesScjunIsL0gVBezX+r2Jx0nYGEpdhJ
X-Gm-Gg: AZFdTZeKyo6GjQKedkjzGV4Ch6bgvBKdVWNVx4VA3uD4Z8mGCFFesFI26eMSfEUNYhk
	+1wGvPH+ukjT/n5UnsD6V7n2WB8FolGfbSVA8vzwn7iYvnlqeXs4v+DJ4yDdEqaGtTy9oanC3QU
	glTPkxChhNzBRhmjkJTsdIsgJXaN5+yPFEbEhE/lzQ2zXzOgguMFkiVhd9sRqJ1+xA8I0SeI1cL
	1v1OQePfpobtG4FSEoR43TuNeFSF9/jEdjMyMCaJtmr+dWjsPuTvkiH/QAIn9mAPGlMoV22cMwZ
	swYl5S/u4xW2HP3uOco1aQ0/WOcOaaSrPPPaQloUiK5WwDBRK3p89M2U0Y4m8j2HvE+34syZa/W
	e0eiKG0YBnGdU96xXo+LoWQljO+2H+TphOODgwgCa4OidqSC23CkK4dl11N5q5nKhxoDxi1adcl
	g64TlbJH/LmLnTuBBl96AZYW/XvNzcWE9vorTKyzHFFJ27vOs/2JJt71N+4epzdquZW4Ee9kOll
	7ozHnGQmGD93V1J9l97GiRJEXPI+58Dy2b705lsTOBPcpMWlZr9aOYhVYOUMvRMpvE8uLUhts8O
	Q/tL0nLuhnEXacJi9l2xRV6Ac5nlxScZGgc4tbHozMQnaQJOjdTuQ1DoPUkN8qU1Ybm1
X-Received: by 2002:a05:7300:4352:b0:386:b99:8ff9 with SMTP id 5a478bee46e88-389fc9925cbmr7965901eec.40.1797264791061;
        Mon, 14 Dec 2026 08:13:11 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aad68sm25985135eec.12.2026.12.14.08.13.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:13:10 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Ilya Maximets <i.maximets@ovn.org>,
	Jiri Benc <jbenc@redhat.com>,
	Edward Cree <ecree@solarflare.com>,
	Edward Cree <ecree.xilinx@gmail.com>,
	Jesse Gross <jesse@kernel.org>,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	David Lebrun <david.lebrun@uclouvain.be>,
	Alexander Aring <alex.aring@gmail.com>,
	Nick Hudson <nhudson@akamai.com>,
	Max Tottenham <mtottenh@akamai.com>,
	Anna Glasgall <aglasgal@akamai.com>,
	Mathieu Xhonneux <m.xhonneux@gmail.com>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH net v3 0/5] net: clear stale encapsulation metadata after decapsulation
Date: Tue, 15 Dec 2026 01:12:57 +0900
Message-ID: <cover.1797260836.git.kyuwoncho18@gmail.com>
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

Hi,

Decapsulation paths currently clear skb->encapsulation individually while
leaving the associated inner protocol and checksum metadata behind.  A
nested IPIP packet can therefore leave an inner header record pointing
before skb->data.  MPLS push and OVS fragmentation can later consume that
stale record and trigger an out-of-bounds access.

Ilya suggested replacing the individual bit clears with a generic helper
that invalidates all encapsulation fields which no longer have meaning
after decapsulation.  Patch 1 adds skb_clear_encap(), which clears the
encapsulation and checksum flags and the inner protocol union and its type
discriminator.  It deliberately preserves inner header offsets: a Geneve
GRO hint can expose a remaining nested tunnel whose offsets are still
valid, while the cleared validity fields keep dormant offsets inactive.
Callers which destroy the referenced bytes continue to clear the offsets
themselves.

Patch 2 saves the inner protocol before the Geneve header is pulled and
restores it when a GRO hint reactivates the remaining tunnel metadata.
The rest of the series converts the IP tunnel, SRv6/RPL and BPF
decapsulation sites to the helper.  BPF also drops an inactive inner
header record on every bpf_skb_adjust_room() shrink, because a shrink
without the L4 or IPXIP decap flags does not say which layer it removed.

xfrm_output() has the same pattern.  It is left out here because Julius
Bairaktaris' net-next series already clears inner_protocol there:
https://lore.kernel.org/netdev/20261206165742.2696132-1-julius@bairaktaris.de/

A reproducer is available on request.

Testing (x86_64 KASAN kernel on net 548a0565220f, QEMU/KVM):

- The nested-IPIP/OVS/MPLS reproducer completed without a KASAN, warning,
  or crash verdict, and the plain IPIP/GRE sanity test passed.
- Geneve with a GRO hint for a nested VXLAN tunnel, forwarded to a device
  without GSO: a UDP-tunnel GSO packet written to a tap device with a
  virtio net header, and the same flow aggregated by GRO from plain frames
  on a NAPI tap, are both segmented and forwarded as without the series.
  With v2 the tap GSO packet was dropped.
- A tc program that strips both IPv4 headers of the nested IPIP packet
  with bpf_skb_adjust_room() and only BPF_F_ADJ_ROOM_DECAP_L3_IPV4, or no
  decap flag, no longer reaches the OVS out-of-bounds access; with v2 it
  still did.  BPF_F_ADJ_ROOM_DECAP_IPXIP4 was already covered by v2.

Changes in v3:

- geneve: restore the inner protocol the skb carried before decapsulation
  instead of the hinted ethertype.  virtio_net_hdr_tnl_to_skb() gives a
  tun/tap/vhost packet an L3 inner protocol with inner_mac_header equal
  to inner_network_header, and ETH_P_TEB from the hint of a nested VXLAN
  tunnel made software GSO drop it (Sashiko).
- ip_tunnel: Fixes now names a09a4c8dd1ec, which added
  iptunnel_pull_offloads() (Sashiko).  Cc Jesse Gross.
- bpf: drop the inner header record on every shrink of a packet without
  active encapsulation, which also covers shrinks with only the L3 decap
  flags or with no decap flag; bpf_skb_clear_encap() keeps its early
  return.  The commit message no longer says the helper is always called
  for an adjust-room decapsulation (Sashiko).
- Rebase on current net.

Changes in v2:

- Replace the IP tunnel-only change with skb_clear_encap(), as suggested by
  Ilya Maximets.
- Clear the protocol union, protocol type, and encapsulation checksum state
  together with skb->encapsulation while preserving reusable offsets.
- Restore Geneve's hinted inner protocol before re-enabling encapsulation.
- Convert the SRv6/RPL and BPF decapsulation sites found during v1
  review.
- Retest the reproducer and plain tunnel sanity check on the complete series.

v1:
https://lore.kernel.org/netdev/179643988093.2222342.18243841781566981638@gmail.com/
v2:
https://lore.kernel.org/netdev/cover.1797024885.git.kyuwoncho18@gmail.com/

Review of v2:
https://lore.kernel.org/netdev/179717921980.3136.9828052222336027994@kernel.org/
https://lore.kernel.org/all/sashiko-outbox-266898@kernel.org/
https://lore.kernel.org/netdev/179717922244.3136.9445191879335004441@kernel.org/

Review of v1:
https://lore.kernel.org/netdev/20261211135817.78425c74@jbenc-thinkpadp1gen4i.rmtcz.csb/
https://lore.kernel.org/netdev/dd35cd1e-731a-4305-93df-7f91ed280532@ovn.org/
https://lore.kernel.org/netdev/179680550482.3148.3977482052125443948@kernel.org/

Kyuwon Cho (5):
  skbuff: add skb_clear_encap()
  geneve: restore inner protocol after GRO-hint decapsulation
  ip_tunnel: clear encapsulation metadata on decapsulation
  ipv6: clear encapsulation metadata after SRH decapsulation
  bpf: clear encapsulation metadata after decapsulation

 drivers/net/geneve.c     | 8 +++++---
 include/linux/skbuff.h   | 8 ++++++++
 include/net/ip_tunnels.h | 2 +-
 net/core/filter.c        | 7 +++++--
 net/core/skbuff.c        | 3 +--
 net/ipv6/exthdrs.c       | 4 ++--
 6 files changed, 22 insertions(+), 10 deletions(-)

-- 
2.43.0

