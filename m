Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308170;
	b=hpJ6QQkucgy9ete83AY3gJjnfJ+VG/ojwlViFVnm7aRwMzt/cO+xhBhriJ3Y8L+inTOj
	 lsrfVGzwXCXTiWypOhXuQGEW8toxD/EZCuJbUcOjWueUWNFa/abTQvB5X6RNiYUgs9gPa
	 +sVslFeZDU10KOlMrK7OS3x3GQA3cC0NoOPeoaZNsuUvz6/Zo1oefQAWDJt8KXjkNyhV+
	 b4ta3qIWryBdyUoZiXb82nTPyKwuvQcWMEOYcaBmRiVn1Oy6Cbdmj0kD4jGIx8A8DhejH
	 PZ5sXxIhN7yp8gq+xUYD825NIxzQg/Gh41/7IfLA3jdl9N9w66vRZ10CWux1W0lvRYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Content-Type;
	bh=cdQgLkvE34wViO1IYEMaU7ijw2tXebn3I9qKg6i2LTU=;
	b=y0u9ar4CdEVqVZ0es7/X/J8rryy2FrsDwdvYdO9yYwngcXL+Mtm3AMXV9GeVRCdU/yGR
	 S49XrmsvIvaGYdYXeraZkL3NSloXklJzHqCihnAw1ljIbeB3dP81OctRFYD3z6x9Xz+ii
	 6Y+wv3b9vAb7VaOKKnX+/knqTrcixdGidQ9q+Xrijg+4cWD/2u5XzFimV6jXEVeqjThdA
	 10QTCFydIuEJMm1pFTCHi9RqI17/Cv06IDcMX5AOrpV+PugXWmXUTD8WUfLkE2MfkOnwy
	 ee17zlfV4Ltlow9dbSXXfpDrFrPsC0k97BszDYSoa324smPhliDEx+HxWSYbls8TFVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kCc5xWf1;
	arc=none smtp.remote-ip=209.85.160.200
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07017606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 04:16:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07017606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kCc5xWf1
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-56022179fdcso4863111cf.2
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 20:16:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797308169; x=1797912969; darn=vger.kernel.org;
        h=content-type:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cdQgLkvE34wViO1IYEMaU7ijw2tXebn3I9qKg6i2LTU=;
        b=kCc5xWf1pX+ng2KmOohbFU/VTSt393+mRrp5PlNcRYrSEw2jkyEbI/g8wv4YpB2eoG
         TFn14EHa8wXXNPJNPCmjJoFT1HqJSOVWI1SXkoFoatvFOn0xgiLEsCHDRXRnZmxptRAI
         fA6SflJ2kZmLLfCDf0Siz2oveBJxYljxtmqoh8Ov/ypGXhlrl6mheesnXqPY9neqHn/U
         Jda0xuO8lvZuGh/vLetcFISmW7GUekuTkat/WYPyArnyMRN+6FLrW7XcyycT5eVqPNVJ
         YfBLCV/proCOq7Lc+9cEia+1DcJ0MtGsIt4g9l8+TSPS+A07+E1UcC5MRnKmhTEl+ihF
         JnYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797308169; x=1797912969;
        h=content-type:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cdQgLkvE34wViO1IYEMaU7ijw2tXebn3I9qKg6i2LTU=;
        b=GEgMbd3Xy+mVNwrbC86zyYEylHDI/Q/6Q3J3pfTRy1nxTerb9QhA57sFMFjrXc6zG+
         D5NcjkcyDVdRa76MrsyrlvU2poGv05ZJGpJkRIU+WVTIWh5zZeRqKjxHQn2reDpMyn6A
         sIRUH13RuiF6JmWS0CAJm97anNpO7RlYkwVlbMS+meskwYT86GPtI46T/0uyPDCL76R5
         +FT8WlpcQQrfHlrb6Ep5I3kZVXiWaIPr5vN1NfO0k6EWQEF4sPDuGTrayCI+//7SePnK
         0xO54lzu+wosr41rc9kXhLPUXo00ykZxg/6XP4SzmtsWQSIHPrkt7yg2Z+O0O7K2476T
         uA0w==
X-Forwarded-Encrypted: i=1; AL+hErFvYmyl08IEmmO2jctOb8EX1n+QSE2WGlxT1S6FkmsHW1tqwgL/qFzob/KF0bzeRDEuT/hLlvs=@vger.kernel.org
X-Gm-Message-State: APuU4Z95B59pS14BuTsRz3cE1dfxmlWUSCy1SB6lPpZBxCO133REy9YX
	fBJ+SPUnfwHHNE1NYSrunJ+k3A3qET1lAE33IBaj8N++0g1U4Hpvirps9Pny4Yha+4pjz1GX1fV
	k5u0XyzyhIQ==
X-Received: from qvbkk24.prod.google.com ([2002:a05:6214:5098:b0:923:e3c9:120f])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ac8:5a50:0:b0:55d:bd82:16b3
 with SMTP id d75a77b69052e-5602ff8f48fmr19424981cf.77.1797308168632; Mon, 14
 Dec 2026 20:16:08 -0800 (PST)
Date: Mon, 14 Dec 2026 23:16:08 -0500
In-Reply-To: <CAMnMt5byqUY0zuyY1kursmMKgqxk5U8WSDb-wVLHbXORuJEK1w@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <CAMnMt5byqUY0zuyY1kursmMKgqxk5U8WSDb-wVLHbXORuJEK1w@mail.gmail.com>
Message-ID: <willemb.26689da6b97f@google.com>
Subject: Re: [PATCH 0/6] netxen_nic: performance optimizations for NX3031 (HP NC375T)
From: Willem de Bruijn <willemb@google.com>
To: Herman Semenoff <germanaizek0@gmail.com>, Manish Chopra <manishc@marvell.com>, 
	Rahul Verma <rahulv@marvell.com>, 
	"GR-Linux-NIC-Dev@marvell.com" <GR-Linux-NIC-Dev@marvell.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="utf-8"

Herman Semenoff wrote:
> From 04c355f15da0f18f5a6a05f66df24aaf9b027cb3 Mon Sep 17 00:00:00 2001
> From: Herman Semenoff <GermanAizek@yandex.ru>
> Date: Tue, 8 Dec 2026 20:24:15 +0300
> Subject: [PATCH 0/6] netxen_nic: performance optimizations for NX3031
> (HP NC375T)
> 
> This independent series optimizes TX/RX datapath CPU overhead, lock
> contention, and NUMA/cache locality on QLogic/NetXen NX3031 adapters
> (tested on a quad-port PCIe HP NC375T, PCI IDs 81:00.0-81:00.3,
> firmware 4.0.596).
> 
> Patch breakdown:
> 1. Use RX-only NAPI poll for secondary MSI-X rings (sds_rings[1..]),
>    eliminating cross-CPU tx_clean_lock contention on TX completions.
> 2. Allocate ring structs and buffer tracking arrays on the PCI device's
>    local NUMA node (dev_to_node, kzalloc_node, kcalloc_node,
>    vzalloc_node).
> 3. Inline P3 MMIO doorbell and status consumer/mask accesses
>    (NXRDIO/NXWRIO) instead of indirect function pointer calls.
> 4. Coalesce rds_ring->lock acquisition with buffer posting, skip idle
>    RDS rings via list_empty_careful(), and skip tx_clean_lock when
>    no TX completions exist.
> 5. Fuse TX DMA mapping and hardware descriptor population into a single
>    pass, and stop zeroing frag->dma on every TX completion by gating
>    netxen_release_tx_buffers() on cmd_buf->skb.
> 6. Batch RX free-list removal via INIT_LIST_HEAD()/list_cut_before()
>    under rds_ring->lock instead of per-buffer list_del().
> 
> Live testbed (eth2 192.168.5.244, 1000Mb/s Full -> OpenWrt 24.10.5
> MIR3G MT7621 at 192.168.5.1):
> 
>   Test (eth2 -> 192.168.5.1)    Stock      P1-P4      P1-P6 (Final)
>   ------------------------------ ---------- ---------- -------------
>   iperf3 TX 4 streams -P 4 (10s) 904 Mbps   914 Mbps   934 Mbps
>   TX4 TCP retransmits (10s)      391        442        2
>   iperf3 RX 4 streams -R -P 4    696 Mbps*  655 Mbps   673 Mbps
>   ping -c 40 -i 0.1 mdev jitter  0.041 ms   0.050 ms   0.037 ms
> 
> * Step-by-step A/B measurements also showed strong single-stream and
>   latency gains on individual stages (Patch 5: ping avg 0.553 -> 0.396
>   ms, TX1 628 -> 722 Mbps, RX1 389 -> 615 Mbps; Patch 6: TX1 725 -> 749
>   Mbps, RX1 423 -> 604 Mbps, RX4 664 -> 667 Mbps). Candidates that
>   regressed in live testing were discarded before final formatting.
> 
> Herman Semenoff (6):
>   netxen_nic: use RX-only NAPI poll for secondary MSI-X rings
>   netxen_nic: allocate ring structures and buffer arrays on device NUMA
>     node
>   netxen_nic: inline P3 MMIO doorbell and status register accesses
>   netxen_nic: coalesce RDS ring locking and skip idle ring cleanups
>   netxen_nic: fuse TX DMA mapping and descriptor fill into a single pass
>   netxen_nic: batch RX free-list removal under rds_ring lock
> 
>  .../net/ethernet/qlogic/netxen/netxen_nic.h   |  19 +-
>  .../ethernet/qlogic/netxen/netxen_nic_init.c  | 174 ++++++++----------
>  .../ethernet/qlogic/netxen/netxen_nic_main.c  | 140 +++++++-------
>  3 files changed, 163 insertions(+), 170 deletions(-)
> 
> -- 
> 2.55.0

Please repost this 6-patch series with an explicit [PATCH net-next]
subject prefix so NIPA presubmit checks run, and clarify whether this
supersedes your earlier netxen_nic series (PW #1235074).

Also, the patches did not show up in a single thread (see e.g.,
lore.kernel.org)

pw-bot: cr


