Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020995;
	b=gcp7IpGqWanzxdo/IBMhhoT6dzfliM1CuXlViKQpRVe+IZtDj139i5XRtQmLCGq/5T0R
	 7ZyjDccMTFO3SMinR7FTUzdnoyj6CN8FfNziTjigGyXrGhVisBgLed/z/0yYH3fHwc94f
	 6ydCtTjkQA/c8DpKoehhTHLF1R4lRrjtaPlWqPeNr3e+S+1AKZ1yYaAQ4Ara2c6HOqVoe
	 /rViK78zWiil32u4jXuzFBHJoU+gcZNIvUugLjxndYXBPUU4y6fpreVvLw7GrWsfur/8h
	 v+vpunGFgJKmcMNJYZCR/edgwgaJbMQfkON78ZU/1TyAAV/TaRvKCP+TgS5BeE8z1uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020995;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yCe5K41nxIYmEawgjv7IZPt4ypeM1CmGfN27nPZe3FU=;
	b=G8aNMfHL6UPN/WD0/VwhGTuRfSLLbqwfhhtAz9jwOQbVmIdQL6uF5zNW8+4Tyv3dfFpC
	 2tK0mj3a23TqAmmkjfqzK7b25zyaxfx+3nqq/eNRYnmzuBeHPyNUxO3xOBhjfzCWOWJPg
	 mqHSV2ARCSfBONBRxiaTL3raecngb1WMExjsHdDNrN9yJ7lyXQJ51nkDvypv1acXsjzpK
	 KRap2NMgdtA/y5ik25r8m249w62lU1UW9v75F4Tuxmo8X7wBdx+V3xe0qwBIYrwGLxO/l
	 d8K8JumJJvJPzhw+iQQP3sxFh3H047h5q7xBWGZq9Awddo7dQ90tckxCkRDSfU0UjLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kohiblock.com;
	spf=pass smtp.mailfrom=kohiblock.com;
	dkim=pass header.d=kohiblock.com header.i=@kohiblock.com header.a=rsa-sha256 header.s=protonmail3 header.b=OhKerR8h;
	arc=none smtp.remote-ip=185.70.43.20
Received: from mail-4320.protonmail.ch (mail-4320.protonmail.ch [185.70.43.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DAE0606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 20:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DAE0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kohiblock.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kohiblock.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kohiblock.com header.i=@kohiblock.com header.a=rsa-sha256 header.s=protonmail3 header.b=OhKerR8h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kohiblock.com;
	s=protonmail3; t=1797020990; x=1797280190;
	bh=yCe5K41nxIYmEawgjv7IZPt4ypeM1CmGfN27nPZe3FU=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=OhKerR8hn9ISt7gi1RW8ejBRGokh6k4G80fsrNI/DxrrHobF+P5+uXe8G12wkqNTY
	 MH5Z12L1AjtsrgmOLVMXNfmSv2rDmiU2geiBFeF0VjhUSPirR9ypemzQNuP7tazDS0
	 joa1S6gFdkMo1J5nWiieEst6OM+yQVbjrxTXdglpaS+HVa09K3yNAk6CnN1VJ2p0Rl
	 x9MYl+854BTAWQO7h7Rffs9ihwJ7v2Pjd40q1Vzp4XEdK/EFgGKNSIc61s5NX7G/nm
	 Iiqs3dCa9MfgxfhawzqPlUBcRCVo0lzqDre6Ug5gnsef/DNv3VSOwCqo3ApDaNSycM
	 ZE1UYr7GUlzkA==
Date: Fri, 11 Dec 2026 20:29:47 +0000
To: Sukhdeep Singh <sukhdeeps@marvell.com>
From: =?utf-8?Q?Timoth=C3=A9e_Girard?= <contact@kohiblock.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Richard Cochran <richardcochran@gmail.com>, Tim Richardson <tim@growthpath.com.au>, netdev@vger.kernel.org
Subject: atlantic: receive dies after RX buffer allocation failures
Message-ID: <atlantic-rx-report.1796871468.contact@kohiblock.com>
Feedback-ID: 100603121:user:proton
X-Pm-Message-ID: 3dccf953e282d5aba3b40f12b6001b0bebd1d790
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

Hello,

On an AQC100, receive died twice in three days while memory was
exhausted, on Arch Linux's 7.3.6 and 7.3.7 kernels (same atlantic
srcversion): the IOMMU logged IO_PAGE_FAULTs for the NIC, then the
interface received nothing more (DHCP got no lease), with TX still
working (netconsole kept reaching another host), until reboot.

  atlantic 0000:0f:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT domain=3D0x001=
a address=3D0xeb3ca5340a980044 flags=3D0x0030]

I am not a kernel developer. I asked an AI coding assistant (Claude
Code, with Anthropic's Claude models) to find out why receive died on
this machine and to propose a fix: it analysed the logs and the driver,
wrote this report and a fix, and ran the tests below on my machine. It
found two bugs in the RX refill path, both still present in net at
commit 39938b43216c.

1. Stale descriptors, since commit 970a2e9864b0 ("net: ethernet:
   aquantia: Vector operations"). aq_ring_rx_fill() moves sw_tail past
   every RX buffer it attaches, and returns -ENOMEM as soon as one
   buffer cannot be allocated or DMA-mapped. aq_vec_poll() then bails
   out without calling hw_ring_rx_fill(), so the descriptors of the
   buffers that were attached are never written: they still hold the
   writeback of the frames they last carried. The next successful refill
   moves the hardware tail past them, and the NIC uses their stale
   writeback words as buffer addresses: the faults above. aq_ptp_poll()
   follows the same pattern, and aq_vec_init() a variant of it. The
   stale writeback still has the DD bit set, which is all that
   hw_ring_rx_receive() checks, so the driver can also take those
   descriptors for received frames and pass their buffers up the stack,
   although the NIC never wrote to them (the counters of a test below
   fit this). If the driver takes them before the NIC has used them, the
   driver gets ahead, and the NIC loses the frames it puts in them until
   it catches up. From reading the code only, two more things can
   follow. If a complete refill runs before the NIC has caught up, it
   puts the tail one short of sw_head, before the descriptor the driver
   waits for: the NIC stops at that tail, and that ring receives nothing
   until the interface is brought down and up. With LRO, a stale
   writeback that is not end-of-packet also makes the driver follow its
   old next_desc_ptr; the driver can then join unrelated buffers into
   one frame.

2. Stalled ring. aq_vec_poll() refills an RX ring only after frames
   were received on it. A ring that runs out of buffers while
   allocations fail receives no more frames, so it stays empty, even
   after memory becomes available, until the interface is brought down
   and up. Since commit be6cef69ba57 ("net: aquantia: fix out of
   memory condition on rx side"), the poll completes NAPI after such a
   failure, but no later poll refills the ring. In one test, one such
   ring stopped receive on the whole interface, with no frame counted
   even at the MAC (flow control was on, the driver default, so the
   NIC probably paused its link partner; I did not check). In the
   outages too, the whole interface stopped receiving; no counters
   were read then, and either bug may have caused it.

A stall may also be what the report in [1] ran into (AQC113CS, RX
stalled after a global OOM, one queue with AllocFails), although there
the MAC kept counting frames that DMA dropped.

Tests: on that NIC ([1d6a:00b1] rev 02, firmware 3.1.58, AMD IOMMU in
translation mode), on Arch Linux's 7.3.7 kernel with the driver of
v7.3.7 rebuilt as a module, using error injection (a test-only change
that makes aq_get_rxpages() fail):
- unpatched driver: IO_PAGE_FAULTs of the same form within 60 ms of
  failing 1 call in 20 on one ring, and 18 of 20 pings to the gateway
  lost 3 to 5 s after the failures stopped; with every call failing on
  one ring for 8 s, that ring ran dry, then no frame was counted as
  received, at the MAC or in any queue, for 22 s: the last 5 s of the
  failures and the 17 s after them, until the test ended;
- with only the first of the two patches described below: no fault in
  94,130 injected failures, and no ping lost after them; with every
  call failing on all rings, nothing was received in the 15 s after
  the failures stopped;
- with both patches: no fault in 227,367 injected failures; with every
  call failing on all rings, receive came back 21 ms after the
  failures stopped.
The faults and the stall of the whole interface were reproduced in
separate tests, not together as in the outages, and the one-ring cases
were run with the unpatched driver only. In the one-ring case at 1 call
in 20, three faults were logged while the 20 pings ran (the IOMMU driver
rate-limits these messages), 0.1 s apart as the pings were, the last one
4.8 s after the failures stopped. Counters read just before the failures
and 3 s after they stopped, before the pings, show that the sum of the
per-queue InPackets counters rose by 18 more than InPacketsDma did, as
many as the pings then lost; within each of the other tests, both rose
by the same amount. This fits the driver taking 18 stale descriptors
before the NIC used them, and the NIC losing the next 18 frames in them
before catching up. No test showed the stall described in point 1. The
atlantic driver of v7.3.7 differs from net in two files (aq_nic.c and
aq_pci_func.c), outside the RX refill path. All on x86_64. Traces logged
less than 2 s before the first fault of each outage read "Not tainted";
in the tests, the rebuilt module tainted the kernel as out-of-tree and
unsigned.

The fix is two patches against net, with changelogs and Fixes tags.
The first writes the descriptors of the buffers that were attached,
and moves the tail, before acting on the refill error. The second lets
the poll refill a ring even when nothing was received and, as commit
b65352a1bac6 ("gve: fix Rx queue stall on alloc failure") did for gve,
arms a 20 ms timer that schedules NAPI again while a ring is short of
buffers; it also schedules one NAPI poll per vector at the end of
aq_nic_start(), for a ring whose initial fill failed. I am not posting
them: I cannot judge driver code, and generated-content.rst asks not
to submit changes one cannot defend. They were tested only as above,
on this NIC (no PTP, no AQC113), and built on net. If a maintainer
wants them as a starting point, or Tim wants to try them on his
AQC113CS (hw_atl2, which I cannot test), I will post them in this
thread rather than send them privately. I will test any fix on this
NIC. Sukhdeep, could you take this over?

Separately, from reading the code only: aq_ptp_poll() returns without
completing NAPI on any error (since commit 04a1839950d9 ("net:
aquantia: implement data PTP datapath")), as aq_vec_poll() did before
commit be6cef69ba57: PTP receive then stops, and a later close waits
forever in napi_disable(). This NIC has no PTP to test it. The two
patches do not change this: with the first one, aq_ptp_poll() still
returns without completing NAPI after a failed refill.

The steps to reproduce are not in this message: security-bugs.rst asks
never to share publicly the reproducer of a bug found with AI
assistance. The injection change and the steps to reproduce go to the
driver maintainer in a separate message; other maintainers can ask me
privately for them and for the full test script.

[1] https://lore.kernel.org/netdev/97d99927-5b54-431d-a670-ce4e8c413439@gro=
wthpath.com.au/

Thanks,
Timoth=C3=A9e Girard

