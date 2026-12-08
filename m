Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796754175;
	b=3iSl01VssDo059NOjFs0tOsj09pJYw38F3Ya7sDh5PcEIYh2PeEtJ41QD1zmf7kG7PDJ
	 lMFqfcnJ0w2a15aELzJ0ig3CCJMejexrdvPTDs6W6Su6mEcoRrMBmuShrMjXxsA4oxTqL
	 I+tPVtyeUlh0imGM5BKvQTBV20Xo+/PAsaq66li8YDsZKqDWuppRV8mMKTtun7O01F5Zw
	 EXjOPWU4vSavXSAU4mmS5uAeL1od8DCNuzm1XOYXAudD0rbUFb/tBYbXR83uSvS14I14m
	 Q+fiNdc8suLnhsGp2CpBYdLsW6hv0diu7Qe7ubbOK64OPQucBxL8FQC7KKgWj/lT8Sg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=mKzwVkQq7iOo7wF6/POSQ/4FOSlL1CVPaK8KYWBYT5M=;
	b=zS5ltFW09UEIy9NOc59eq5Zv9QC8/zFDWU7ptBJcJIXT//y6N/xNX+SY/pVhdOl4TojI
	 ShNm1/JF/zAsYcU0smEzGFYEBsuLqUeplp/tPQCD5HsTyn6p9zY2RPQBet23/ZA+VycGp
	 Jz31juZ0fSqU+bb1npZWqfmPrSJZEAlqIq1cDcLS7jfVv/dKPi4R/bX3ztu+JpENYSZAl
	 e8pZtG0EpQSSs4p1zuynsozV3quEqq44lzdjrDgtczHtasO8tGrlyteyK5r1BxeDQNcEC
	 CrreDDfFH1GKKRSOfCwKOSoGp8GMmlFZv41q3f2D9LfbrFHkNT9thw8JR+vzRrKx+Dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OAma8uiM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 365EB606A336
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 18:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 365EB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OAma8uiM
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso90277a12.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 10:22:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796754173; cv=none;
        d=google.com; s=arc-20260327;
        b=rIv0l1SMIX9x240W6XUafbtMsy4O7Wq3ARPF98cVwH450RKdKz1noHEkFv4SRHv4Un
         BDhGAGHhAezRaT0NEsXvP4+v65qGEcpFvet/Uc+dN0hFGwk5J2qasDTFFFO7HnoaevIR
         GJLfUzfCB05abd+e3kh9AR4h7/wVvk+vzQ7V21w+RQTTmxbqAz8VtVksHIzVME66lhnc
         ulPzUSQGrwKBYg4ELYWDwQNrXonOD3u17mfc1PcuQES38K3Hr592kB4TfLlkiMtlAa9x
         Y1wLc2JKRRWhkusFc8PIguSt9ZekBXQe4/xDUkGWKlOwE7MGXLC+02rTvVpz7E1edMsa
         nNXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=mKzwVkQq7iOo7wF6/POSQ/4FOSlL1CVPaK8KYWBYT5M=;
        fh=haVGrVBzXsT/t/V11LrePJeuOfENi/dVHCSmSv2DPH4=;
        b=fX4X7WjFAmKd3CMa+M+lx9RCdcDq/w5lZWNoVAvX4rCl45OxdEWowW7rb4f0c8KKd3
         UD7KBIHEPJavQW+6R8y0m3SGR15UfAGtrnQGacqQryx+KpBg0F9JTej2UGneEo0UqC+B
         QNU3eVe9+0pxAI0cU7C39N8viAbJmggosRPVA82EE+KYgzG4sUmBhsrZTM5ubClLyJ30
         E8+kivPBAWy9CK6JBRfxec8+Zf/grwIggu371dEeurfeEFeitW8A8RwdH9WiXCnlEl4e
         /Lrd73e6Pj1vVtF8dqd/O+3oZFULZ3sUdhW/j7YHn+hzwZdmkaFriXlcHTYib2pXx80h
         hSbw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796754173; x=1797358973; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=mKzwVkQq7iOo7wF6/POSQ/4FOSlL1CVPaK8KYWBYT5M=;
        b=OAma8uiMN3qu6ZxElzyrujQgkfT3dPvgWwYtmlg/fy2NZujMXQTER44J0J0WwkpLex
         QM3TDqZa3XbA2EkzD7AAokYHbuPdETGYlB+4CxVUgihsmVyrRx10ndVJr3wU/J4JpU+z
         afi1J7wr6LcjFVCoiyrhfKfeXj2GBQVWOtRd2rutYJxBJSJ9xannsneg8Ez1xaPL12y+
         xmbO39PgpPDPhqu4QpXVLqassmWm8bRh1p3D3+hQUXX9X3FiByec4t/5hGOmzVmuLMIb
         LPD3YTIvxpy3JmlXcuXmGSdWCappwikz5mRBh2pIFh2qq9HCAdAZacoIEG2CSVmrIbDk
         ogkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754173; x=1797358973;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mKzwVkQq7iOo7wF6/POSQ/4FOSlL1CVPaK8KYWBYT5M=;
        b=M83+ukWh/sl9QPuPZ9MeKlF9vDLLdZy/+btYKa4ebDpfHLBG/VdPOFCZstjdFoav6e
         rOnU6fR0KwthEGK9il5hlnbthXiyQAgPC2Wtu2yoeNDACnlGnclT0DqMtOHom3sgVa/O
         oGtP8OZmwlu6hmkt0ZWbFpD5csCf1HCP39KOfwflUFhWA3u0NF5T+0gWu/peACrBGfbP
         NpzGpYA/GCshJvw8umzFLGYDC4rqdCUMGxSvlSVNdUJLLIwEwQDjN8dqHNSCfZ0YXkC7
         1PJNnJQVKWaJqTQ1bzWbfVCYHpmT4zYkwoPr6gw+SRAglY9/Z8LKAlvlRxwI1kZ6lQAb
         JrKQ==
X-Forwarded-Encrypted: i=1; AL+hErFBHLXVg70yOf2wRjvMKe+ODHlKEPyQipHrdx7yi+DklR8zWvVncMISME4xYvabswpJEkrXejk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFe5hfZuhYzr8ZU7jkT1byJ328FBfuhFVkf7yYbvTZhYjM40VRY
	kIEHMWtA7T1M7vz9f2rDVmDUs7k+3755GKKmc+hZURkQ+8dsAb6XC/cNAl7iSTSmrWrMchJfjh4
	LgmVYER3t9BCsvMHZLGnCDI+ufup7GnY=
X-Gm-Gg: AZFdTZf/Ezrgas+2mXFvjOe/A5LlUyzvnFk75IFifKZJFgpCsEHd72pKm8GF05boLiM
	RwQ6d62nAT1eUXqjMmRN7O7d1SRgh9Ogi6dsCTtqfRA8FnlTyScxvDjoC0M3oQm69JKfqoEzDsX
	mxcnL5845mkyk8ErNPvimhEqTj/+0XlGyJ930TMPezfxlQIFNoRuaVsh7w6ucDAr+xG/FHkgIU6
	CPFEIp6uMynAQf69xzK1N07HgjKdUDUjruHvN1aoDkgIiYKfPz86ylQTA8S8s8UCvOdD9KYv17Z
	F+c8jiSJvZlwr5y6AF1fRDsRFZ297zjKyHjjDFwSAZX0M1bYUJw+GAyg6XAiWuzlWC6RGDIAsBQ
	1aSbeA8XvDZQKetq+Y1Zb/W6D+jttuRyCzBgSYruEbRE0CiwBC2t97wF4ETI0JzH+GwEZfglHlp
	Q/drDWFcvcW50uSYps99FQXyrG/NExtfMTYyLrPuQ8chhbktBf
X-Received: by 2002:a05:6402:52cc:b0:6bd:7b93:6b93 with SMTP id
 4fb4d7f45d1cf-6bd7b936fe9mr1264372a12.45.1796754173448; Tue, 08 Dec 2026
 10:22:53 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Herman Semenoff <germanaizek0@gmail.com>
Date: Tue, 8 Dec 2026 21:23:17 +0300
X-Gm-Features: Aa3M54roVN_JnI-mMbz7cdp7yPmM4BjuART6PpCaGMfF4utsuKHiwjs5-63ZxPU
Message-ID: <CAMnMt5byqUY0zuyY1kursmMKgqxk5U8WSDb-wVLHbXORuJEK1w@mail.gmail.com>
Subject: [PATCH 0/6] netxen_nic: performance optimizations for NX3031 (HP NC375T)
To: Manish Chopra <manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>, 
	"GR-Linux-NIC-Dev@marvell.com" <GR-Linux-NIC-Dev@marvell.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From 04c355f15da0f18f5a6a05f66df24aaf9b027cb3 Mon Sep 17 00:00:00 2001
From: Herman Semenoff <GermanAizek@yandex.ru>
Date: Tue, 8 Dec 2026 20:24:15 +0300
Subject: [PATCH 0/6] netxen_nic: performance optimizations for NX3031
(HP NC375T)

This independent series optimizes TX/RX datapath CPU overhead, lock
contention, and NUMA/cache locality on QLogic/NetXen NX3031 adapters
(tested on a quad-port PCIe HP NC375T, PCI IDs 81:00.0-81:00.3,
firmware 4.0.596).

Patch breakdown:
1. Use RX-only NAPI poll for secondary MSI-X rings (sds_rings[1..]),
   eliminating cross-CPU tx_clean_lock contention on TX completions.
2. Allocate ring structs and buffer tracking arrays on the PCI device's
   local NUMA node (dev_to_node, kzalloc_node, kcalloc_node,
   vzalloc_node).
3. Inline P3 MMIO doorbell and status consumer/mask accesses
   (NXRDIO/NXWRIO) instead of indirect function pointer calls.
4. Coalesce rds_ring->lock acquisition with buffer posting, skip idle
   RDS rings via list_empty_careful(), and skip tx_clean_lock when
   no TX completions exist.
5. Fuse TX DMA mapping and hardware descriptor population into a single
   pass, and stop zeroing frag->dma on every TX completion by gating
   netxen_release_tx_buffers() on cmd_buf->skb.
6. Batch RX free-list removal via INIT_LIST_HEAD()/list_cut_before()
   under rds_ring->lock instead of per-buffer list_del().

Live testbed (eth2 192.168.5.244, 1000Mb/s Full -> OpenWrt 24.10.5
MIR3G MT7621 at 192.168.5.1):

  Test (eth2 -> 192.168.5.1)    Stock      P1-P4      P1-P6 (Final)
  ------------------------------ ---------- ---------- -------------
  iperf3 TX 4 streams -P 4 (10s) 904 Mbps   914 Mbps   934 Mbps
  TX4 TCP retransmits (10s)      391        442        2
  iperf3 RX 4 streams -R -P 4    696 Mbps*  655 Mbps   673 Mbps
  ping -c 40 -i 0.1 mdev jitter  0.041 ms   0.050 ms   0.037 ms

* Step-by-step A/B measurements also showed strong single-stream and
  latency gains on individual stages (Patch 5: ping avg 0.553 -> 0.396
  ms, TX1 628 -> 722 Mbps, RX1 389 -> 615 Mbps; Patch 6: TX1 725 -> 749
  Mbps, RX1 423 -> 604 Mbps, RX4 664 -> 667 Mbps). Candidates that
  regressed in live testing were discarded before final formatting.

Herman Semenoff (6):
  netxen_nic: use RX-only NAPI poll for secondary MSI-X rings
  netxen_nic: allocate ring structures and buffer arrays on device NUMA
    node
  netxen_nic: inline P3 MMIO doorbell and status register accesses
  netxen_nic: coalesce RDS ring locking and skip idle ring cleanups
  netxen_nic: fuse TX DMA mapping and descriptor fill into a single pass
  netxen_nic: batch RX free-list removal under rds_ring lock

 .../net/ethernet/qlogic/netxen/netxen_nic.h   |  19 +-
 .../ethernet/qlogic/netxen/netxen_nic_init.c  | 174 ++++++++----------
 .../ethernet/qlogic/netxen/netxen_nic_main.c  | 140 +++++++-------
 3 files changed, 163 insertions(+), 170 deletions(-)

-- 
2.55.0
