Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=145.242.11.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042377;
	b=SzssSk2ypcr6KEoRTF6jt8hHnqLQUsrPqzxHmJFxUYDuwR196KlfO91bq54xM+NOzwvF
	 sC1srX691Dm+CGV6acD0sXTkNUL2OPnxApCemt15rV8rzPdQNZtkUoJjSrjDGRgEOEq3o
	 Lt80T/BPMvduOG+Bv3BLAMniUk5g1i1iVSaDsfrswpotL8X+1qW7WZOWeAxA7DM+oIS6x
	 wil42/oSmgdw6hR19fn+28IkeiyABU/CeEhnKg7sH9BzzHwrPMTCLnMu8hjllcuZUo/xV
	 ub44w8fFc8iZDp6/iz4Jz+DJnO3z/7m9FEXJNfofGkM/CA2qavl9hHRjES9vGt1uOgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042377;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:DKIM-Filter:DKIM-Signature:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-FEAS-BEC-Info;
	bh=I/LdJQudVDamI/8V7X1M/2vsE7nWSe6UaSZ0u9p7U14=;
	b=E/eGTGEPILn0mBIfdAxmgPpkx/u2ENbRjAPrcy35eUZgT4XXKo90UPrPHgNHaW6aQsP0
	 Hmr6r9znDIrDxcA3ZFDWahbD/f8BTbKqYbZ1pySXeqh2zKI6IqxAhYTFF3MXJhHryCdcG
	 EOc0i/rGg+hXf9MKqI0856mM//JKHFnHn3V4GDAzz4ROtJ4lQ/mDibNL5u+1RvTYy8WcA
	 uMrVjoVKZvK/yfnGohUe6C7LlXO8dv533U+KeMKOaFvB43Mq2qlEp8tiYToUQPNjxgCsC
	 /g8NzHI6tE5vxGcCrJ9PtDzfX8sTAXTQeZP9shNWm9yVSaVBxSFck7W5dR6d/pCdc7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dgfip.finances.gouv.fr;
	spf=pass smtp.mailfrom=dgfip.finances.gouv.fr;
	dkim=pass header.d=dgfip.finances.gouv.fr header.i=@dgfip.finances.gouv.fr header.a=rsa-sha256 header.s=pf3 header.b=HAlTML6f;
	dkim=pass header.d=dgfip.finances.gouv.fr header.i=@dgfip.finances.gouv.fr header.a=rsa-sha256 header.s=mes-appli header.b=bJj81wIn;
	arc=none smtp.remote-ip=145.242.11.194
Received: from mail.dgfip.finances.gouv.fr (bdmprod002-2.dgfip.finances.gouv.fr [145.242.11.194])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CAAA606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 16:12:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CAAA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=dgfip.finances.gouv.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dgfip.finances.gouv.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dgfip.finances.gouv.fr header.i=@dgfip.finances.gouv.fr header.a=rsa-sha256 header.s=pf3 header.b=HAlTML6f;
	dkim=pass (2048-bit key, unprotected) header.d=dgfip.finances.gouv.fr header.i=@dgfip.finances.gouv.fr header.a=rsa-sha256 header.s=mes-appli header.b=bJj81wIn
DKIM-Filter: OpenDKIM Filter v2.11.0 pf3pgsi002-a.pfz3 4jvcTQ6dlYzMygpc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=dgfip.finances.gouv.fr; s=pf3; t=1798042346;
	bh=2vNh5bfxJf+3sl+897cWaSfoTdjam09GSVy5/h8BuzQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=HAlTML6f40x3NBjU7N6Rci5ab1StaHhxPlMnTVRsV+PEQBvhjxZX+DTrK8SO+PD/D
	 2h87Mp047csbm9G9sJNzx7PmmR+LH1TOrSbxMBMzn4m0VQ5OoT5UAnm2V0iKLg09cy
	 hdgHCO3PuppThdgVCCY2sVx6/+6I5P8TiamyVBNLnKS0XVWxSpNnFY7/i6sZC9mz6f
	 VCmVEN5sEWlZYbBKkOeC5nuxtex1EF/enF1RpZObtDcwtN5FWeihXkUaYPJSxV7M++
	 Tz852aYm3NawSl0671v3XXNX4y0m7Vu1gnh5fjqs/MdEhPQH2FsKINSotDOyrjgK4o
	 +OozvBoEmzBQw==
DKIM-Filter: OpenDKIM Filter v2.11.0 mespgsa034.dgfip.finances.gouv.fr 3B8F91404301A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=dgfip.finances.gouv.fr; s=mes-appli; t=1798042346;
	bh=2vNh5bfxJf+3sl+897cWaSfoTdjam09GSVy5/h8BuzQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=bJj81wIniB+W9vWrF+f76r1JrQ/4O8lnc5koV/WwYQVLCzkMcINlEwaMalU6U+zRE
	 QNebLpO7Aole01hmN78gzGiMNCZBdPwjQsPZn8akuqxH8Q5x5Q1/bu5Nb+T3KHcveb
	 n3hiiEaGqeujRqb1d2UKqIMaBw3WXcqop92mF5T5zhetVor8czEIuWPWWnbNaIBH7V
	 EwPyLawqfbjxwh1cKxnLuiBd+7NgHtiANfkh7+5mUKmUDt5bmZYee0Lm1bQNW9CT2g
	 WSoymu++X75Q0JX+89s+dzZ5GAAHdZCGD/TIgnjN7arraAYkj0XrrFtPHx7rJy5vPo
	 BBlI+qMmDpkeQ==
From: Erwan MALIK <erwan.malik@dgfip.finances.gouv.fr>
To: netdev@vger.kernel.org
Cc: zakinko@snowrabbit.org,
	habte.yibelo@gmail.com,
	willemdebruijn.kernel@gmail.com,
	mst@redhat.com,
	jasowangio@gmail.com,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	carges@cloudflare.com
Subject: Re: [PATCH RFC net v14 00/15] more virtio-net csum hardening
Date: Wed, 23 Dec 2026 17:11:42 +0100
Message-ID: <20261223161151.1083319-1-erwan.malik@dgfip.finances.gouv.fr>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217165415.20980-1-zakinko@snowrabbit.org>
References: <20261217165415.20980-1-zakinko@snowrabbit.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-FEAS-BEC-Info: WlpIGw0aAQkEARIJHAEHBlJSCRoLAAEeDUhZUEhYSFhIWUhZXkguLVFYWC48UVpaWFhYWFldSFtcSA0aHwkGRgUJBAEDKAwPDgEYRg4BBgkGCw0bRg8HHR5GDhpIWUha
 WUgLCRoPDRsoCwQHHQwOBAkaDUYLBwVIWEhaSFlZSFlYRlldXEZfWUZaSFBIWEhYSF5IWEhYSFhIWllICwkaDw0bKAsEBx0MDgQJGg1GCwcFSFhIWVFIDQwdBQkSDRwo
 Aw0aBg0ERgcaD0hYSFpaSAAJChwNRhEBCg0EBygPBQkBBEYLBwVIWEhZXEgFGxwoGg0MAAkcRgsHBUhYSFpaSAYNHAwNHigeDw0aRgMNGgYNBEYHGg9IWEhaWkgSCQMB
 BgMHKBsGBx8aCQoKARxGBxoPSFg=

Hi,

Commit 6785011f8b16 ("ipv4: validate checksum_start before completing
checksum", CVE-2026-99999) leaves the input layer unvalidated, allowing
its defence to be bypassed in production. I am writing to provide a
standalone OVS/VXLAN reproducer that confirms the attack surface extends
beyond the original fix.

I am not asking for an urgent merge. What I would like is for a complete
fix to land at some point, and for the remaining gap to stay visible to
the community in the meantime, especially for 6.1.y.

I run Debian 12 (6.1.y), so I cannot test v14 myself. What follows is what
I observed on existing kernels, and what I read in patch 08/15.

A standalone reproducer is available, no VM required.

CONTEXT
=======

6785011f8b16 was merged adding a check in ip_do_fragment before checksum
completion. It closes Paulos Yibelo's report:
https://lore.kernel.org/netdev/20260922030310.8684-2-habte.yibelo@gmail.com/

However the input layer validation was deferred at that time.
This series addresses that gap: patch 8/15 ("net: resolve uncommon partial
checksums at ingress", authored by Tsirkin and carried by Ishizaki)
validates csum_start and csum_offset against the parsed TCP/UDP header
immediately in virtio_net_hdr_to_skb(), before any protocol processing
runs, and completes the checksum in software if they do not match.

The traces below confirm this ingress fix is needed: both problems should
disappear once CHECKSUM_PARTIAL is resolved before the packet reaches OVS.

The traces are independent confirmation in a production environment based on
OVS/VXLAN, complementing Ishizaki's tap-based reproduction described in
his initial posts.

ISSUES CONFIRMED IN PRODUCTION
===============================

debian 12 / linux 6.1.195-1, KVM hypervisor, OVS 3.1.0.
A guest VM sends 2 IP fragments with VIRTIO_NET_HDR_F_NEEDS_CSUM,
csum_start=14, csum_offset=0, through an OVS/VXLAN bridge (also reproduced
on a standalone single machine + OVS setup - no VM required).

Packet structure (identical for both fragments):
  Virtio net header: 10 bytes

  Ethernet header:   14 bytes
  IP header:         20 bytes
  L4 (protocol 253):  8 bytes
  Total on wire:     42 bytes


Problem 1 - header overwrite on first send (OVS slow path):
  Each fragment reaches queue_userspace_packet marked CHECKSUM_PARTIAL.
  Checksum completion runs per-fragment and writes a guest-controlled value
  at IPv4 header (version/IHL/ToS) location, changing 0x4500 to 0x4502
  in my test. The check in ip_do_fragment happens too late: the write
  already happened in queue_userspace_packet.

  OVS processes both fragments, installs a flow entry and presents the
  reassembled packet (summed=0, CHECKSUM_PARTIAL cleared) to ip_do_fragment,
  which then refragments the packet at MTU=28 (IP + L4 = 28).
  Two modified fragments exit on the wire and reach their target.

  Observed traces (Problem 1 / slow path, kernel 6.1.195-1, kretprobe on
  queue_userspace_packet, kpatch on ip_do_fragment):


    Note: csum_start shows (142) at the tracepoint, not 14 as supplied by
    the guest. The discrepancy is expected due to OVS/VXLAN encapsulation.

    # frag 1, IP ver,ihl,tos 0x4500 overwriten 0x4502, CHECKSUM_PARTIAL set
    #         vnet csum_start=14, csum_offset=0
    #         b0: IP ver,ihl b1: IP ToS
    qup ENTRY id=0x0100 len=42 summed=3 csum_start=142 net_hdr=142 b0=45 b1=00
    qup RETURN ret=0 id=0x0100 len=42 summed=0 b0=45 b1=02

    # frag 2, IP ver,ihl,tos 0x4500 overwriten 0x4502, CHECKSUM_PARTIAL set
    qup ENTRY id=0x0100 len=42 summed=3 csum_start=142 net_hdr=142 b0=45 b1=00
    qup RETURN ret=0 id=0x0100 len=42 summed=0 b0=45 b1=02

    # reassembled packet, checksum_partial cleared,
    #  IP ver,ihl,tos already set to 0x4502 at the entry point, no change
    qup ENTRY id=0x0100 len=50 summed=0 csum_start=0 net_hdr=78 b0=45 b1=02
    qup RETURN ret=0 id=0x0100 len=50 summed=0 b0=45 b1=02

    # packet reaches ip_do_fragment with checksum_partial cleared and
    # IP ver,ihl,tos already overwriten
    kpatch ip_do_fragment RAWBYTES: id=0x0100 len=36 bytes=45 02 00 (...)
    kpatch ip_do_fragment LAYOUT: id=0x0100 nonlinear=0 nr_frags=0 frag_list=0
    # CVE-2026-99999 defence bypassed due to summed=0
    kpatch ip_do_fragment: id=0x0100 orig_summed=0 cur_summed=0 csum_helped=0
      csum_start=0 net_hdr=78 ip_hdrlen=20 ihl=5 mtu=28 headroom=78 len=36
      skb=ffff8a868d8ccb00



Problem 2 - CVE-2026-99999 defence bypassed,
            different checksum write on resend (OVS fast path)

  On resend while the OVS flow entry is cached (within ~10s), OVS takes
  the fast path: fragments are reassembled before the upcall, producing a
  single 36-byte IP datagram (20+8+8). The full frame including the
  Ethernet header is 50 bytes (14+20+8+8). This reassembled skb preserves
  CHECKSUM_PARTIAL, csum_start and csum_offset from the first fragment's
  virtio net header.

  The reassembled skb (len=50, summed=3, csum pointing at byte 0 of the IP
  header) reaches queue_userspace_packet. This time checksum completion
  computes the IP checksum over the complete 36-byte datagram, yielding
  0x8a04 instead of the per-fragment 0x4502 — leading to IHL=10 (40-byte
  header).

  The packet exits queue_userspace_packet with CHECKSUM_PARTIAL *cleared*
  (summed=0) and reaches ip_do_fragment as a normal (non-CHECKSUM_PARTIAL)
  packet.

  CVE-2026-99999's ip_do_fragment csum_start defence is bypassed since the
  check only fires on CHECKSUM_PARTIAL.
  The only remaining defence is the check "if (mtu < hlen + 8)" added by
  commit c0726f0caf8c ("ipv4: reject undersized MTUs in ip_do_fragment()").
  With hlen=40 and mtu=28, ip_do_fragment returns -EMSGSIZE.

  On a kernel without c0726f0caf8c, this path reaches a skb_copy_bits crash
  and freezes the underlying hypervisor. I reproduced this on Debian 12 /
  6.1.176-1. Debian 12 / 6.1.187-1 added c0726f0caf8c and no longer crashes
  on this input — but that commit was written against undersized MTUs, not
  against this bypass. I have not reproduced a crash on any kernel
  carrying c0726f0caf8c. The CHECKSUM_PARTIAL bypass itself is unaffected by
  c0726f0caf8c and still reproduces on 6.1.195-1 (see traces below and the
  stable branch status further down).

  Observed traces (Problem 2 / fast path, kretprobe on
  queue_userspace_packet, kpatch on ip_do_fragment):

    Note: csum_start shows (142) at the tracepoint, not 14 as supplied by
    the guest. The discrepancy is expected due to OVS/VXLAN encapsulation.

    # fast path, only the complete packet reaches queue_userspace_packet
    #         IP ver,ihl,tos 0x4500 overwriten 0x8a04,
    #         vnet csum_start=14, csum_offset=0
    #         CHECKSUM_PARTIAL set
    #         b0: IP ver,ihl b1: IP ToS
    qup ENTRY id=0x0100 len=50 summed=3 csum_start=142 net_hdr=142 b0=45 b1=00
    # IP checksum on the 36 bytes of the datagram leading to 0x8a04
    qup RETURN ret=0 id=0x0100 len=50 summed=0 b0=8a b1=04

    kpatch ip_do_fragment RAWBYTES: id=0x0100 len=36 bytes=8a 04 00 (...)
    kpatch ip_do_fragment LAYOUT: id=0x0100 nonlinear=0 nr_frags=0 frag_list=0
    kpatch ip_do_fragment: id=0x0100 orig_summed=0 cur_summed=0 csum_helped=0
      csum_start=0 net_hdr=78 ip_hdrlen=40 ihl=10 mtu=28 headroom=78 len=36
      skb=ffff8a8760cc8a00
    (...)
    # the mtu < hlen + 8 check finally kills the packet
    kpatch ip_do_fragment EMSGSIZE: mtu=28 hlen=40


The timing aspect matters: someone who sends packets within the OVS flow
cache window (~10s) targets the OVS fast path and bypasses CVE-2026-99999's
defence on CHECKSUM_PARTIAL.

Problem 3 - discrepancies due to an IP.IHL rewrite

 With a different pair of fragments producing checksum 0x4600, the write
 changes 0x45 to 0x46 (IP.IHL) instead of the ToS byte above. I ran the
 same cold/hot path test with this checksum.

 Cold path: both fragments are rewritten to 0x4600 in queue_userspace_packet,
 same as before, but this time neither reaches ip_do_fragment and nothing
 is sent:

  qup ENTRY id=0x0100 len=42 summed=3 csum_start=142 net_hdr=142 b0=45 b1=00
  qup RETURN ret=0 id=0x0100 len=42 summed=0 b0=46 b1=00
  (same for fragment 2, no further trace)

 I'm only reporting this issue, I did not investigate the reason for this
 drop.

 Hot path: a single skb reaches queue_userspace_packet already with
 summed=0 and len=46, a length that does not correspond to either one
 fragment (42) or a full reassembly (50):

  qup ENTRY id=0x0100 len=46 summed=0 csum_start=142 net_hdr=142 b0=45 b1=00
  qup RETURN ret=0 id=0x0100 len=46 summed=0 b0=45 b1=00
  kpatch ip_do_fragment RAWBYTES: id=0x0100 len=32 bytes=45 00 (...)
  kpatch ip_do_fragment LAYOUT: id=0x0100 nonlinear=0 nr_frags=0 frag_list=0
  kpatch ip_do_fragment: id=0x0100 orig_summed=0 cur_summed=0 csum_helped=0
    csum_start=0 net_hdr=78 ip_hdrlen=20 ihl=5 mtu=28 headroom=78 len=32
    skb=ffff8cdc56edbe00

 Here ip_do_fragment parses the header as ihl=5 (unmodified), but the
 datagram's own total-length field and its actual content are already
 short by 4 bytes, the amount an IHL of 6 would have consumed as header
 instead of data. On the target, the listening application reports 12
 bytes of payload instead of the 8+8=16 bytes sent.

 I do not have a full explanation for this path. I mostly want to flag
 that there is more than one such case.

STABLE BRANCH STATUS
====================

Debian 12 / 6.1.176-1:
  - csum_start=14: sendto() succeeds, the skb_copy_bits crash above
    reproduces.
  - Commit c0726f0caf8c absent from changelog.

Debian 12 / 6.1.187-1 onward, including 6.1.195-1:
  - csum_start=14: sendto() succeeds, Problems 1-3 above reproduce.
  - Commit c0726f0caf8c present (EMSGSIZE trace above; no crash).
  - Commit 49d14b54a527 ("net: test for not too small csum_start in
    virtio_net_hdr_to_skb()") absent from changelog.
  - RFC net v14 absent.

Debian 13 / 6.12.118-1:
  - csum_start=14: sendto() returns EINVAL immediately.
  - csum_start=20-23 (still inside the IP header after the 14-byte
    Ethernet header): succeeds — the corruption above did not reproduce
    with these values, but the check in 49d14b54a527 does not cover them.
  - Commit 49d14b54a527 present in changelog.
  - RFC net v14 not yet present.

REQUEST / OPEN QUESTIONS
========================

I have not reproduced a crash on any kernel that already carries
c0726f0caf8c, only the CHECKSUM_PARTIAL bypass described above (Problems
1-3), so I don't want to overstate the urgency. But c0726f0caf8c was
written for undersized MTUs, not for this bypass, so as far as I can
tell the gap CVE-2026-99999 was meant to close is still open on every
6.1.y kernel, and is only not crashing today because of an unrelated
check. I am not a vulnerability researcher, and I may be misjudging how
exposed this leaves production environments like mine, but it looks to
me like enough enough of an opening that I'd prefer to keep it visible
and ideally get it fixed properly rather than relying on an unrelated 
check to block it.

1. Is a stable backport of the ingress validation (patch 8/15) planned?
   v14 is much larger than the original, smaller series Michael S. Tsirkin
   wrote, and touches code that may not exist in 6.1.y. I would be glad
   to see just the ingress validation land there ahead of the rest of v14
   (if that's possible).

2. Commit 49d14b54a527 ("net: test for not too small csum_start in
   virtio_net_hdr_to_skb()") is also absent from 6.1.y and may be worth
   backporting on its own, regardless of this series' timeline.

STANDALONE REPRODUCER
=====================

No VM required. Single machine, Debian 12 or 13, OVS installed:

Setup:
  - veth pair as guest interface (veth-guest-a in OVS br-int with
    conntrack to force fragment reassembly, veth-guest-b written to
    by a C program)
  - Two OVS bridges (br-int + br-tun) connected via patch ports
  - Loopback VXLAN tunnel via a second veth pair with one end in a
    network namespace

The conntrack action on br-int forces OVS to reassemble fragments before
forwarding, mirroring the effect of security group rules in a typical
cloud deployment.

I can send the script, the C program, or more traces if useful.

Thank you
Erwan MALIK
