Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325125;
	b=T3GdqqHsyW5x9a0Qmf41IX1AO4OVDQd5sFdstptR/otH0FWnnVFLU8dOWlWB8Zj78asl
	 LoXyhy7yYldZkms4vpLInGgoefSLb/OaVJEdIEf4Zf1wKg2JAt+RMJF9sIkmxa25/oRIe
	 I4RlXTH/0adgBN5fDnxPytCvdWgNAv8wH70VX+w/jeWnnHwI4EVk1Ga9Ukl9CUshKZxnB
	 BBfYJ0w51HIGWxcrsY7xMBwZG3fG1uC//2pe9A+VAQzr4jNWkY+Q/5X0/4Jkzf3fTIUHI
	 HgeW9323ZX7aC5W8GZaGh99HQLMhevpYb1QQ4fRvVWU1bgSvYMVIFlTV0VdbFP5r5Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VsaRwyHbkyeg39yjHFkg6EMR5YI+a34cWwQz2KhQKjQ=;
	b=jmLtXd5112O/NEAYl/wZL88ULcH4a5dTsYl9Ui3l8+chXLenEnBCqzf15ja6Z2nOyb+E
	 sobRWpCku/V9Ys6WxdY8S56A4QAQN7/lcD25TLoelrefvxTwL7eoa/Gmc37Vg0w18WTFg
	 U5+G8q7V9DTG9OjNyP37Yi8lpmNF+hrucy0bmqpZ3ammkD6urIUpOpcksnq/6LQqs7+Ks
	 mwsYFCWM2MJEuW+DtFAbsE5rz84AMsNxlsDaQZeF0CmTyyDtmEIpn04mn8/ljn3KmroS2
	 9DZ0h1pVFeNpfMsGsXd77prLnir3eaJ7uRSLY7Ir8e8wYza/aJX3e/PiOz8rv+96YRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmjZlxZ5;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B82606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 08:58:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3B82606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmjZlxZ5
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c525b413cceso87935266b.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 00:58:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797325123; x=1797929923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VsaRwyHbkyeg39yjHFkg6EMR5YI+a34cWwQz2KhQKjQ=;
        b=nmjZlxZ5pQj1bRyC+3xD7uBfYp46zVaQjyZRSJWRbyde+/60qxkeQxQGgFdPz5Ctv8
         YyC5hNEgLPqlEoVOFbqTAEJF6vxTNnyEGY76Xw241ftNxSDxXqSXapHGDd1mGcikS2m6
         h1FoDZ9FVwdDVxe/VnpTOpTJwhHhLJkYPFvbCPWwfTETqasfjX4YrgqpFxd2COwXjs3U
         cfzgWajWBmsQwcfrq2ovpn7bxnnHgZwJ1vbQqettgNzOsD0/Np+zRCAP31ktLVEy+w0/
         lDt37qKkvovFuOuZDW46D8yk9VVuwxYrPpAbn5MO+OcYd/meKTmi+8wr6NESKk1d5/t4
         wviA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325123; x=1797929923;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VsaRwyHbkyeg39yjHFkg6EMR5YI+a34cWwQz2KhQKjQ=;
        b=SIjIwXuEQkVsge7d6g4NyPL469SjGH/2xRqwV4dEBTEPNlxwtAHYkmw9XsUIqPa5FI
         aSybD5qD9BsnhbSYxvrdFI/ev5E1j1PCBjRvfpCE4dFdqg1scXhcH4slWTC95LVdKusz
         3aBKoYcgEXfWCOXYBY5uakFB74saqTXoEpHTi2gmYVBQVzHSwgzFBZQssbZ7MaXI2R3t
         hpwhkzZ+SGl90QTLadxlOVKsvsW/50a9zmKd2H+hBz4Y28Q2/KH6avNQ2ZBBHADOwqrH
         Ejlop2Zv2CzFx3yaZtce6i9lZ4RAL2ayJQNOT09IvAPmzPi2NXEk20WduWrnNi+aFcUE
         ndyg==
X-Gm-Message-State: AB4q+uF+q+E0omsQkY7ffiKJDseTk5ISeKT7Z0lM9LSJJFEp06nvY7Tk
	YnTjmKSPa2lEgwBH/80CucZYWzr0mJMU2QW6CQu0jfq638NmquOShmtt/XN3IvS837Y=
X-Gm-Gg: AZFdTZc1UkltCj2B7H0v0CFqv2y14ooBxb39dkxEDUV5vI724Sos/cU3410aIXhu5Da
	UHPy72Cl3PJQgXmjGPw+dEOwwEgGynWP5rs0MEDTBQ7SOMn/AliWAxkfXtcd3C+9oa/vcvQBK4b
	rA/m1wOKOt5yUhI79ztHqvruQKp3VcVN3yBQaVEKr0YabtTizstm1qVnseXZ2pqvFzZeRXqRHxI
	pfhuvnO44ekghppyFzef8dXA5LKQcVvH9B9Zg33ClK6LFHBP7HCop9MX6yMxYIlsqK2DiVFmO/p
	RDR77lMdRwHc8b8as5yTfJKy88Hqh7J03/efqwrGtbvBwaZWahljb9a1YLDUApsSMkjSbg2AJNG
	6YTQ6i7/ZFh7M9T+ZelYrNfQ3jJ7aQu+i2RFEa1zOu32K66kSZBv96/Fs09gMR2lZ0YvmDfZR48
	J6/e+YZW6Em3YoHW0wI1MhraBD4qlWa4hEPI7KAYr/DuMsN2PbR+kLHQes9meMiFThLcKIxTX39
	FQKUFfWmzP7SFs2MV2AFkJ3XSEGeT/9FPRa/A0dIXjoY+vT7fypQORoylTq0dXzvoXZlfd1wtiL
	xLkT4J1jTJz/EFvgyUrPoU84pmTMZy0DN3knwCF815et4NCEqWbI9nqhibpx3nXcaIlBBc19UPF
	cVvhVMjKR8nFjwsQ09kgeb82DpmDvEEIOxyEOwrjh
X-Received: by 2002:a17:907:8521:b0:c50:62ca:6f7 with SMTP id a640c23a62f3a-c564b36687dmr110321566b.25.1797325122935;
        Tue, 15 Dec 2026 00:58:42 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ece1sm33637166b.37.2026.12.15.00.58.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:58:42 -0800 (PST)
From: Herman Semenoff <germanaizek0@gmail.com>
X-Google-Original-From: Herman Semenoff <GermanAizek@yandex.ru>
To: netdev@vger.kernel.org,
	manishc@marvell.com,
	rahulv@marvell.com,
	GR-Linux-NIC-Dev@marvell.com
Cc: willemb@google.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-kernel@vger.kernel.org,
	Herman Semenoff <GermanAizek@yandex.ru>
Subject: [PATCH net-next 0/6] netxen_nic: performance optimizations for NX3031 (HP NC375T)
Date: Tue, 15 Dec 2026 11:59:07 +0300
Message-ID: <20261215085913.21936-1-GermanAizek@yandex.ru>
X-Mailer: git-send-email 2.55.0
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

This independent series optimizes TX/RX datapath CPU overhead, lock
contention, and NUMA/cache locality on QLogic/NetXen NX3031 adapters
(tested on a quad-port PCIe HP NC375T, PCI IDs 81:00.0-81:00.3,
firmware 4.0.596).

Note: This series is independent of and orthogonal to the earlier
netxen_nic series (PW #1235074); it does not supersede PW #1235074.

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

