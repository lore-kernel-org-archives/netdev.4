Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796754287;
	b=pKM+SWk+cyCnGvVnXVTwjClf/vWCF4QYUzp16J3TMzwlJF5fC1PKJ/IicvKjKKIGDAkd
	 U3C/3Ky9YNpd3oCbtxXnaaXk1nl3LnDAfJJ//9bac0+huGY+dv+NUGKl5+GAPm2g6Umh/
	 ht5KVKTPoIVqQCuwwXHi6uJbZHpM/U53ydO1U9Pk/ubUYtTvjc1PlT6WHZn0eUS/HxlBk
	 MZ8riEaFe24XoNiLs+21Fw2gRurc5FbId1lmSLfmNborWA+NfudYM0kKUlPd4zD7WWcV+
	 4GjxBhuLRadcGiU40w/uvL8oteHzQJJy2duLCnvl/qMyta9qcITSP1q0DxkLvnUfcgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=mSd1NB1BOd5djVHmeFBUaxOi925/SQd7TxIWMFysPsM=;
	b=G0FHMsEov5Q8WDenJHX0R7CsWdad8BHv6ilTqpX/ou/GUCLWA0e/dFf8xNx1uncjRkWS
	 3TQj+gbYZO0+CJSI1eEFBm37jOw6VzTK7dUdOBCTQVRDQoO7cQ+opCXypoKKBNiIjFn2I
	 hOeMVZLtHEyMSPVOpP5bVWU7jgSJbFDDisb/2RlKPRk5EWj7D9Kkajncal/iMmNbuQac8
	 HGeMzHTfR6ohPQdTZRVDPZJz1B/JYssFTcCA4uHMzTeze+Ln/rGlG1/pW/dg8GXSTfjZh
	 AY16wup7MLSOg+gcr7Nc4oPGLNFR3OmmdtzlX0pOykfqHGWJE5Ab3MHzNivvkNP5CLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CQcDGBIR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4677606A680
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 18:24:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4677606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CQcDGBIR
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso81561a12.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 10:24:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796754283; cv=none;
        d=google.com; s=arc-20260327;
        b=fGgdQiU4XMvvZsJguxShNc+XGmNWpuCkgjB9Lzh3zRp3JgHFxD0SekSXWXGzWswK9d
         UKYVoczqjmZVsq6ofIBpxWycOZHUXnE3esAq3tEp1N1OZ6+1oxmYdddJ/iqCin1jeUMr
         tRmh07FtEWvnfAyXtsgFxy5ZwIN8NYW0YKa1Z+YULKpPHXXDkoTzRJ8TQ9xu+GqpTNlr
         jQRR6qKp3aZuPYlFLzqQzeLwiimsEijzPubHc3laFnC+P6LyJcIxoz850DFVe4L2MVme
         b2jbkRjMGlx4lFDNZSTjmBiCooLpuK+T7MWvl0EhfU8LvFcCjSfY9dbohtTbryCEK1nm
         IJ8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=mSd1NB1BOd5djVHmeFBUaxOi925/SQd7TxIWMFysPsM=;
        fh=ajd1txvmJ9t2YRlOvdGt02A1jtXQhATyKZ1rO7GEqeM=;
        b=s4H1rK0/h8rGwmxWd5xpevyo+PRGGfBi5bioaABfOOg3z5iZ5tuatQCPhYGSeNrcNH
         OJu7QvQX7BeaydHk1WtAUFZMuBGd9Q4kw6v1BnNmwNE06/olOZj/iLEpQu4vqqnnA1lc
         ivs/ToDGIKVrVOVAX9iEJO7y2O1S7te16iyR8MdTY9zVxZGKCQr+hUBhwehzVCRQRJUj
         OpLeh2/RH7w752MighccXsm1S/NGiDTV4IWCAUnEi/NmtpUpaJ+UpwxR4nYzYsylv2tZ
         oES/2aduOlmRObQGYujFNVpAFKmcEGTJiZIjt18gCV6lw3lk07r/CYlU1OAfNy/lechv
         RfLQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796754283; x=1797359083; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=mSd1NB1BOd5djVHmeFBUaxOi925/SQd7TxIWMFysPsM=;
        b=CQcDGBIRlV25h4lgTz5k/itYjRnHeOtQYfr4WoebxWQVNY/G9YJ2gNhEmcsrEkOklO
         IFGR4XFlTWxUbmCYx0LMe20uHj18smJyrYA3kZVgSIWSqXToL90tmMVPkmrlkeqq2nt5
         gwOMwDVolbHJVArZiUm/azJpcppMkP8beIM0fMnqAAS5Bf0KNNaRZGTt8nNVrNHWS5Uc
         3ECBWCgvb9Y3RctiYIsalowJPao8tijotuBs/7DvIXlC1AiEdDqBlwKc8KhnTm73UYlP
         HDeBuwwiOCY9EETbp1nrPtLTCRwtdBCoFGvFdCTUBTLr3GrjIGKnmhtpt6RMCXPIJhW3
         zI7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754283; x=1797359083;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mSd1NB1BOd5djVHmeFBUaxOi925/SQd7TxIWMFysPsM=;
        b=r3CltA853yIglHqBSs7vBNMLmp2eJnpLNXPQEu8R6IFkNNfGN7uqPOz6+Np5ESDYxn
         YoHvQ0o949BwXO3r5/iq34YNus2F5JfEXjhim8zi+wnZ8LmOsXijmHnXYvqgF7EnWsVh
         Q752nBB8l+M1t3Iyp1I+7zuAux0o/mOuJhfsVoWzyHEXbGesdSNB9/tI8OjZJms5lDXi
         e0haZvzewj+jop9Kxg7d4alhxGMuQrhod+Dxvj78kn1SIh8+a3rIh4xGiBp2J1JF3MC0
         O+K//Wtv+IyXMTpZzraxlgZR8SwAxOiD/zOMT1NB9x+5KY3LXc2/wG6okDf3MXVl3Q/e
         Mwgg==
X-Forwarded-Encrypted: i=1; AL+hErGMY0v5+wDEZDkWCqjXcCEXJe//y+Z8ii797Y2capXJMZPEELzUhb/yBwrxLJvlnXi5hhiWarU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlOqBl6T+9W6sI9PBHcZMWIkxYey78xiaMOiVavpB9Kw49eDsV
	lmJqKoflD7oSxNjASG/Qis9Kww0Y15yxCva4u/N7vHMJnonU5MaKXIMRONyvBBeNUNig0qiof61
	M78YbiqYTEFHNR7I76ZcdLgPs6bcyS+I=
X-Gm-Gg: AZFdTZeBeKZxeoQCZOSzSmhAw8fNQAMeBp2nD9Q4K2K++oAxkm7l4TviUy5nZZDD5Qo
	Mcg4mXyXMzmdJeLlZfE5XDrzN20cZvWkfQZIf8MES4Ov174CZkh28n0qN37RxIi6NjmztucIvkM
	JDlO4NxX4Wi8scEdWlWhT6eahXtnMlnp88Ku/DHSxW1xjfOUP/Amd+/XXHoAm3LMVvVnVIR7Z4X
	gnCUVksR5/DqUb3w8CPp2LzXcgt6QH29ym3JDnkYWKgGqycsTtI/dS1USwlpXgOkPykNWE5ZsSz
	R2ZYKnKr+FTjTNlt5WzUgGTFukZSWmCuJAa5ChwoD9XspOAmCt0gKgVpIB3pCLXWxnUyOOQt5zf
	9Tn12fTxWsiS4q0Q8ozCRC6db2c8UhOQa1CHnYYJuF3iiQQxqDQJKzz4c8rrQ2iAeHHGSsnHODt
	/Bft3ZpzLb8jWB1fgt2YVKCwFXJI77sqifzS1NMrTB9lEeU13z
X-Received: by 2002:aa7:c793:0:b0:6b6:f5b0:88b3 with SMTP id
 4fb4d7f45d1cf-6be5d6f16b7mr12767a12.3.1796754282935; Tue, 08 Dec 2026
 10:24:42 -0800 (PST)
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
Date: Tue, 8 Dec 2026 21:25:06 +0300
X-Gm-Features: Aa3M54pyQApby8u3B_EckcppEnqx3Frn3_ugOp-WinF5q4dgMq43zwx0KWgo5KE
Message-ID: <CAMnMt5bx5UtjcBxFyH9q5jc_OTv+y_sWy=cyT68_t7E+jeJeXA@mail.gmail.com>
Subject: [PATCH 4/6] netxen_nic: coalesce RDS ring locking and skip idle ring cleanups
To: Manish Chopra <manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>, 
	"GR-Linux-NIC-Dev@marvell.com" <GR-Linux-NIC-Dev@marvell.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From 5e9928298b46a13b74c6fd3de36931ed03ede9de Mon Sep 17 00:00:00 2001
From: Herman Semenoff <GermanAizek@yandex.ru>
Date: Tue, 8 Dec 2026 19:07:31 +0300
Subject: [PATCH 4/6] netxen_nic: coalesce RDS ring locking and skip idle ring
 cleanups

Eliminate redundant spinlock acquire/release cycles on RX and TX rings:
- Factor out netxen_post_rx_buffers_locked() and call it directly under
  rds_ring->lock when splicing sds_ring->free_list[ring] in
  netxen_process_rcv_ring(), avoiding an unlock followed immediately by
  a spin_trylock().
- Skip locking idle RDS rings (such as the jumbo ring under normal MTU)
  via list_empty_careful(&rds_ring->free_list).
- Return early from netxen_process_cmd_ring() before taking
  tx_clean_lock when sw_consumer == le32_to_cpu(*tx_ring->hw_consumer).

Tested on HP NC375T (NetXen NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full)
against an OpenWrt 24.10.5 MIR3G (MT7621 MIPS, Linux 6.6.119) at
192.168.5.1 (10s runs + 40-packet ping):

  Test (eth2 -> 192.168.5.1)    Stock                After (Patches 1-4)
  ------------------------------ -------------------- --------------------
  ping -c 40 -i 0.1 min          0.461 ms             0.434 ms
  iperf3 TX 4 streams -P 4 (10s) 905 Mbps (recv)      922 Mbps (recv)
  iperf3 RX 4 streams -R -P 4    649 Mbps (recv)      674 Mbps (recv)

Back-to-back 6s step measurements in the same test run:
  Stock:   PING avg 0.658 ms, TX1 638, RX1 464, TX4 934, RX4 558 Mbps
  Patch 1: TX1 714 (+11.9%), RX1 621 (+33.8%), TX4 954 (1 retr), RX4 626
  Patch 2: PING avg 0.426 ms (-35.3%), RX1 620, RX4 613 Mbps
  Patch 3: PING avg 0.411 ms (max 0.740 ms), TX4 935 Mbps
  Patch 4: TX1 642, RX1 393, RX4 635 Mbps

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 .../ethernet/qlogic/netxen/netxen_nic_init.c  | 33 ++++++++++++++-----
 1 file changed, 25 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
index 006793d8d72b..c8b383be1897 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
@@ -28,9 +28,12 @@ static unsigned int crb_addr_xform[NETXEN_MAX_CRB_XFORM];

 #define NETXEN_NIC_XDMA_RESET 0x8000ff

+static void
+netxen_post_rx_buffers_locked(struct netxen_adapter *adapter,
+      struct nx_host_rds_ring *rds_ring);
 static void
 netxen_post_rx_buffers_nodb(struct netxen_adapter *adapter,
- struct nx_host_rds_ring *rds_ring);
+    struct nx_host_rds_ring *rds_ring);
 static int netxen_p3_has_mn(struct netxen_adapter *adapter);

 static void crb_addr_transform_setup(void)
@@ -1718,10 +1721,11 @@ netxen_process_rcv_ring(struct
nx_host_sds_ring *sds_ring, int max)
  spin_lock(&rds_ring->lock);
  netxen_merge_rx_buffers(&sds_ring->free_list[ring],
  &rds_ring->free_list);
+ netxen_post_rx_buffers_locked(adapter, rds_ring);
  spin_unlock(&rds_ring->lock);
+ } else if (!list_empty_careful(&rds_ring->free_list)) {
+ netxen_post_rx_buffers_nodb(adapter, rds_ring);
  }
-
- netxen_post_rx_buffers_nodb(adapter, rds_ring);
  }

  if (count) {
@@ -1744,6 +1748,9 @@ int netxen_process_cmd_ring(struct
netxen_adapter *adapter)
  int done = 0;
  struct nx_host_tx_ring *tx_ring = adapter->tx_ring;

+ if (tx_ring->sw_consumer == le32_to_cpu(*tx_ring->hw_consumer))
+ return 1;
+
  if (!spin_trylock_bh(&adapter->tx_clean_lock))
  return 1;

@@ -1863,17 +1870,14 @@ netxen_post_rx_buffers(struct netxen_adapter
*adapter, u32 ringid,
 }

 static void
-netxen_post_rx_buffers_nodb(struct netxen_adapter *adapter,
- struct nx_host_rds_ring *rds_ring)
+netxen_post_rx_buffers_locked(struct netxen_adapter *adapter,
+      struct nx_host_rds_ring *rds_ring)
 {
  struct rcv_desc *pdesc;
  struct netxen_rx_buffer *buffer;
  int producer, count = 0;
  struct list_head *head;

- if (!spin_trylock(&rds_ring->lock))
- return;
-
  producer = rds_ring->producer;

  head = &rds_ring->free_list;
@@ -1903,6 +1907,19 @@ netxen_post_rx_buffers_nodb(struct
netxen_adapter *adapter,
  NXWRIO(adapter, rds_ring->crb_rcv_producer,
  (producer - 1) & (rds_ring->num_desc - 1));
  }
+}
+
+static void
+netxen_post_rx_buffers_nodb(struct netxen_adapter *adapter,
+    struct nx_host_rds_ring *rds_ring)
+{
+ if (list_empty_careful(&rds_ring->free_list))
+ return;
+
+ if (!spin_trylock(&rds_ring->lock))
+ return;
+
+ netxen_post_rx_buffers_locked(adapter, rds_ring);
  spin_unlock(&rds_ring->lock);
 }

-- 
2.55.0
