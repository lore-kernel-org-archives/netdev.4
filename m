Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.218.248
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796463974;
	b=dYKhtsctgaEp9MsD3DmLMId0QkV4T5OyjxFS+V8OvHTDrnt3z5e+8IcglKLbK4ZhYktE
	 9bkK4axlNcI/HH55GFFP/LtHW5E5njHcCd4YTAVpeBluTmaPDOy5rKOOJybgJqc/Jsp6w
	 eVt3J2PBi9KcJHxfiL1oifLBWiLeJlARRa1IRbIvbucmCK3Gq+rP8CoBy1wz5y0ZORa1G
	 GYrr1+P/esqa6O4iSqV7rnCFTeq86u3XJ6tuo8HK4Ony5Uxh7fj4mQv1GK+ecNoY3lyea
	 q4msEasC++f9rULdTAUjaeX0y6qc+I69Vn0781HJr+5+S+JxvUfWxUONq1ilj/5mjXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796463974;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Language-Tank:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:X-Hostinger-Mail-Ref:
	 X-Hostinger-Mail-Id:Received:DKIM-Signature:X-CM-Analysis:X-AuthUser:
	 X-CM-Envelope:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=PZN5JeeTYd8W9IPIMPxKbO1MeCTlq27J8S8mQ/6HvVU=;
	b=wJ76BUAOPgxTDr2zCvw4cifTYhdFUMGl1VioJTFoPW9Ma2KqWQHNPOc55eqhVbMftC6j
	 +JnMPJSbwPIVsYx8H/DvjaJFbr7kTmb1NkuqAxUH2IN+JjIimZLrlxISmt91auVf3cNaN
	 LpDZJtKXRpn4w3VH5OQOr62JRQv1Cj1bWD3RR1bw0D2f91rpqePdmuF51v3uzh9D6aTIa
	 +W1VHNT3KyYu5wacINAzwBVMUtq7VkCotL+7qvGjzopUjCkwFAqBRgHbdnNorYH5B01S4
	 VYQkPDbDj057JYMsmAhFm4mLIwMflBZ33tUnSYvB9oJGA0saV9Ds5NSKTEkyGgVx/Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kairaprime.com;
	spf=pass smtp.mailfrom=kairaprime.com;
	dkim=pass header.d=kairaprime.com header.i=@kairaprime.com header.a=rsa-sha256 header.s=hostingermail-a header.b=DFiKHarF;
	arc=none smtp.remote-ip=23.83.218.248
Received: from tiger.tulip.relay.mailchannels.net (tiger.tulip.relay.mailchannels.net [23.83.218.248])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9572A606A32F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 09:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9572A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kairaprime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kairaprime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kairaprime.com header.i=@kairaprime.com header.a=rsa-sha256 header.s=hostingermail-a header.b=DFiKHarF
X-Sender-Id: hostingeremail|x-authuser|ufuk@kairaprime.com
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id D82FD4C25F1
	for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 09:46:12 +0000 (UTC)
Received: from fir1.relay.mail.hostinger.com (trex-green-3.trex.outbound.svc.cluster.local [100.96.8.134])
	(Authenticated sender: hostingeremail)
	by relay.mailchannels.net (Postfix) with ESMTPA id F0FCD4C226B
	for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 09:46:11 +0000 (UTC)
X-Sender-Id: hostingeremail|x-authuser|ufuk@kairaprime.com
X-MC-Relay: Neutral
X-MailChannels-SenderId: hostingeremail|x-authuser|ufuk@kairaprime.com
X-MailChannels-Auth-Id: hostingeremail
X-Language-Tank: 0f3c325b399ffae7_1796463972800_3595514207
X-MC-Loop-Signature: 1796463972800:3520776490
X-MC-Ingress-Time: 1796463972799
Received: from fir1.relay.mail.hostinger.com (fir1.relay.mail.hostinger.com
 [148.222.54.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.96.8.134 (trex/8.0.2);
	Sat, 05 Dec 2026 09:46:12 +0000
X-Hostinger-Mail-Ref: eyJfQF8iOiJcXF8vIiwicmVjaXBpZW50IjoibmV0ZGV2QHZnZXIua2VybmVsLm9yZyIsInRlbmF
	udCI6InVmdWs9a2FpcmFwcmltZS5jb20iLCJ4X2N1c3RvbWVyIjoidWZ1a0BrYWlyYXByaW1lLm
	NvbSJ9
X-Hostinger-Mail-Id: b37d0f85f09011f19746bc241188ec74
Received: from smtp.hostinger.com (94.110.69.244)
  by smtp.hostinger.com (KumoMTA ::ffff:127.0.0.1) 
  with ESMTPSA (TLSv1_3:TLS13_AES_256_GCM_SHA384)  id b37d0f85f09011f19746bc241188ec74 for <netdev@vger.kernel.org>;
  Sat, 5 Dec 2026 09:46:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kairaprime.com;
	s=hostingermail-a; t=1796463970;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=PZN5JeeTYd8W9IPIMPxKbO1MeCTlq27J8S8mQ/6HvVU=;
	b=DFiKHarFCvULd2HiKWN2c0BcEjM1C1uI8BvIuQp/JTmNWpvW8K6/Ag//Q3l9FHm3A8m3WB
	YyhdnOwMAYLaqsWnE1oNI+wo+fo+3SjVISNCeUXpxeTjfVE51+IUIT7KXtov/V6uh6FhC9
	05e37cCXT2cYrLROFjUSF004Sp7HglCtdDc+9sTAu24nOb8mFtJfmIqIzEzzVZUcDOwZP1
	ugCSM1YAjktvS+y5b16/kvbcQ2QRtpyojJG7yzd0ng1jW/2DQBwEXMlUppD7sTz2Lo3qL6
	qZn5sloS18JAqqR2SvNO+hufEfm1MV/OUjFnRsqoI22M3nAmIKfpLzfnC/Tv8A==
X-CM-Analysis: v=2.4 cv=ZJmFmm7b c=1 sm=1 tr=0 ts=6b13dd62 a=j1xvbcE0a2Xj2/IcAejDdQ==:117 a=j1xvbcE0a2Xj2/IcAejDdQ==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=jLPza75IRSW0p6OnhOgA:9 a=QEXdDO2ut3YA:10
X-AuthUser: ufuk@kairaprime.com
X-CM-Envelope: MS4xfMOeQ2sUDBgkNh1OMUciYwesXb5Gi4KWfruTp8JKXxocLvlsyEdI+JS7/EVdIGuXtPwpE79aoAeg0zpz/hCCa1G2RAGBS/9Sn07zlDuHXvlkKtYT71cO YS0AwdTzeNENCuyZnc5IbDOD0vZ8345KaNUIm2TDv0NfWZV15RPrFFf7FBMH9+AIgf8ZxPWOLGFPErH4U8gLaWrsuAxLl9ON4H4mgeOd+4liG7CcVFVad5oV Qk4d1mNBFCdyHKHpeWqk2MAFsPfk+X96T3sPFJCS1c7ec3Ei+uyrAOMGp3kNuTGGI6e07MTxrNYYNzJuI5FqelIydRlVJxxSXTHpUnOdx0i9RqrY731Es6cq BGi9g9ZE2/QPotBFaZ6K7ggxKdNASDSORVdxNLmIIyh/zMQ2dP4=
Received: from [127.0.1.1] ([94.110.69.244])
	by smtp.hostinger.com with ESMTPSA
	id MIkBImHdE2tNCjQAms3YdA
	(envelope-from <ufuk@kairaprime.com>); Sat, 05 Dec 2026 09:46:09 +0000
From: Ufuk Kazan <ufuk@kairaprime.com>
To: Mika Westerberg <westeri@kernel.org>
Cc: Andreas Noever <andreas.noever@gmail.com>,
 Yehezkel Bernat <YehezkelShB@gmail.com>, Bjorn Helgaas <bhelgaas@google.com>,
 linux-usb@vger.kernel.org, linux-pci@vger.kernel.org, netdev@vger.kernel.org
Subject: [BUG] thunderbolt: Titan Ridge (8086:15ea) hard platform hang under
 thunderbolt_net RX load; BIOS-enabled ASPM L1 + LTR survive pcie_aspm=off
Date: Sat, 05 Dec 2026 10:46:09 +0100
Message-ID: <179646396933.3956466.15961095004833114090@kairaprime.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi,

I am reporting a reproducible hard hang on HP ZBook Fury 15 G7 laptops
with the Intel JHL7540 Titan Ridge controller when receiving bulk traffic
over thunderbolt_net, together with a workaround that fixes it completely.

Hardware / software
- 2x HP ZBook Fury 15 G7 (BIOS S92 01.25.00), JHL7540 Titan Ridge 4C
  (8086:15ea/15eb/15ec), NVM 62.0.1.2.1 (latest available from HP).
  Both units behave the same.
- Peer: Dell XPS 15 9520 (integrated TB4). Topology:
  ZBook-A <-> XPS <-> ZBook-B, point-to-point thunderbolt_net links.
- Cables: certified USB4 40 Gbps, 0.5 m (also swapped, no change).
- Kernels: 7.0.14 (Proxmox VE) and 7.0.0 (Ubuntu); thunderbolt_net with
  MTU 1500 and 65520.
- Command line on the ZBooks: pcie_aspm=off pcie_port_pm=off
  thunderbolt.clx=0 iommu=pt

Symptom
- With sustained receive traffic above ~250 MB/s on a ZBook, the whole
  machine freezes within 40 s to 2 min: no panic, no oops, no soft/hard
  lockup report, nothing in pstore or netconsole, and the iTCO watchdog
  does not reset it. It looks like a platform-level hang.
- rx_missed and CRC errors rise before the hang, but one hang also
  happened with zero errors.
- The TB4 peer (XPS 9520) never hangs.

Finding
Even with pcie_aspm=off and pcie_port_pm=off, the link state configured
by the BIOS is left in place: the root port above the Titan Ridge and the
Titan Ridge upstream/downstream bridges still have ASPM L1 enabled in Link
Control and LTR enabled in Device Control 2 ("LnkCtl: ASPM L1 Enabled",
"DevCtl2: ... LTR+" in lspci -vvv).

Clearing both at runtime on the root port and on every 8086:15e[a-f]
function:

  setpci -s <dev> CAP_EXP+0x10.w=0000:0003   # LnkCtl: ASPM off
  setpci -s <dev> CAP_EXP+0x28.w=0000:0400   # DevCtl2: LTR off

stops the hangs completely. Since then: sustained bidirectional
1.4-1.9 GB/s per direction per link (20+ minute soak, then more than a
day of continuous model-serving traffic and repeated bulk tests), no
hang. The error-free receive rate rose from ~150 MB/s to ~500 MB/s
before any other tuning.

Ruled out along the way: cable (swapped), IOMMU mode (strict vs pt),
dma_credits on the peer, PD role swap (refused by the ZBook), traffic
shaping/pacing (htb, fq maxrate: still hangs), AER (pci=noaer not
needed once L1/LTR are off), firmware (no newer NVM exists).

thunderbolt_net receive observations (after the fix)
- The fixed 256-entry RX ring overflows at multi-GB/s. With a larger
  ring (local build of the driver with a configurable ring size):
    ZBook RX: ring 256: 1235 MB/s, 722 errors/GB
              ring 1024: 1865 MB/s, 20 errors/GB
    XPS RX from ZBook-B: ring 1024: 1217 MB/s, 24.8 err/GB
                         ring 2048: 1655 MB/s,  3.4 err/GB
                         ring 4096: 1672 MB/s,  1.1 err/GB
- One ZBook had e2e flow control disabled (e2e=0): 446 MB/s at
  3073 errors/GB; with e2e=1: 1752 MB/s at 0 errors/GB.
- TSO super-packets from thunderbolt_net arrive at a forwarding peer as
  one oversized packet (IpFragFails when routed onward), so forwarding
  hosts need TSO/GSO off on the thunderbolt interface.

Questions
1. Should pcie_aspm=off also disable L1/LTR that the BIOS already
   enabled (today it only stops the kernel from changing them), or should
   Titan Ridge get a quirk disabling L1/LTR on its upstream link?
2. Would ethtool -G (set_ringparam) support for thunderbolt_net be
   welcome? I can prepare a patch.

lspci -vvv dumps, counter logs and the reproducer are available.

Thanks,
Ufuk Kazan
