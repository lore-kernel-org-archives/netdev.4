Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796684955;
	b=Xi75lEpzsDrJI1/N0n8anLiaKDuGtFvNRrhWc8Y4XWj6NEnvLrh/a+gmdGSSM6gyFKyJ
	 YQ7XLquxMpJS5gl8+nKDfso/xse2o1QxSIBqPcsNfKS5Rv7mG3gO4N2GDMqp9N5Tw1ysp
	 Yk3Q4qRmeldnkA4N1rwxhTGoSHa8qDR6t0mKVI59hXy/e6lIeqU30OvOBNoZhg62uyc2b
	 TWqPIjAMotWQ8Gxhemu6pMIZ46IjX4iHaUnfZVbSsd5oiO4brnrf+iO4wQWISbzPohFZg
	 dKia3qZZ9drz/lIbC1nxMGzMJn393xllr+BFUusfxSpB7FQXACg8CujEy1Jbyq8tsJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=+nYXnY0LolBgNzo7GL1eWIU1MbfYcPeRevwT7voEXl4=;
	b=oqW7TVH0lalTrVmPw94LSizpXK+xmcKVZDupZo18Lgyb+KenoDiJlGxuvSryrPIZbkRO
	 gMm+hy+EgWuxNCGuofGxFVgin8S7kQgvK/SmaGAKKqCCJNiI0b8WA8naeOe9yP9vSz+30
	 pRtnEQAOFWAwS5pd2uVG/TnI+w7m4Qc2M+1HaGWz4y6G86k5oNsb1oxYKVu8LMLkGIqWf
	 SZB56Rx8KYaAWPuOnW/M03ZITzdnzjngyOmLiEV9O42hInRbG3GBoVaa6dunye/KvJh7s
	 XU5Y7JHKYe1q+CjE5kxST4Pb9QSIvL4wIv0xadysyNPTShsesaI3eBCV+BYkxXpp3kQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JoFCjtqs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 036F7606A32D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 23:09:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 036F7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JoFCjtqs
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so329305a12.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 15:09:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796684953; cv=none;
        d=google.com; s=arc-20260327;
        b=Vqs4iziMo0ts5zNewEYIeVqBgPRU40PafS4OGhHpVfoDkNLtIHspWo3t+E84yZUeS8
         cDk4PsoOT3jY5eJnlwJXm1YqE8QNk7FAMHG3MK4Cn/PGLjz8RqzygpAcTsldwxSXEQU4
         oU3UL8hCTOa9NLvbmt4s9ZZLuZy89jvbmSIkc3KlXV+FewetTjr5+0qefFOhI46KlUe2
         fzUpJ9aTnzdHziyzMTK4NtbPxDq9EVuFp7wIPMAhBzCc34JwhV6VDsfU8IvgZZB2heWy
         49LG5nhWX+pn5Fy6C36vm8qsPfkzRR9rZoL5lx6CoHp8uelzcxDT7lWirc31pabUInX1
         j08Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=+nYXnY0LolBgNzo7GL1eWIU1MbfYcPeRevwT7voEXl4=;
        fh=chxCuhz8Wvx/2ycF7F9gFUBEF9HcR3zms3lmJUtyRVU=;
        b=itBlHs89yXU3rJxv45CCYZFL9Oy+eYUrVSbBDgnI58MA6cbBAsZb1MpiY0imjzYpkU
         qcFG3SZe9lz88p6UaUVPlLUX/pMr+dpJnR6nSt3uhNLQ/MG2Yydy4JskI830FnJCn3kV
         4wBb9jxHHefgJ9XQPgHJBWa+Rs6eibhQZfosGtUQq2Z90ljsxTrQ+XnLBXZv5bagHYlt
         f1xBDnMTqD0peiIb+9c2BVqmKM1/8WMa6b0nMp5A6w0l9LvJKS4v+CWNV7omFewyIHxI
         LpTgCZhOwA+rxLfRYHDtBvESl16syr5xT138S23Hn9cP9z74hDHiVmHjO2+jDiRezcKg
         8eVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796684953; x=1797289753; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+nYXnY0LolBgNzo7GL1eWIU1MbfYcPeRevwT7voEXl4=;
        b=JoFCjtqsrbDnZjHSPJK7t98n7ozC/YS6zQETrBvxzsN9l9yrJUl7zQU4aulSb6hpet
         mdlVONe+stji750yUJEnFofAdrQdPJ4IGejL7uW8dt+zZCI3rwif82Eibojixj2WyL97
         iiVsnET+x87oPBKC0/79j7tDVN0X1d82B9R8LlzLNJ5ms9V/agejh6713vvo30ssO6bc
         ZGjkEuZU0x6T1Szt6CjY6kgJhqT+e34adofiSZH+ZgJpU2YbsDNA7M5lS9KKUX4uov0i
         fac+6n3qtIW6NcFC1v5ceM3UApME+DRxpzqB4TUFFvOKxQKqEwJ5CKiIAxAm/GybTRBE
         FewA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796684953; x=1797289753;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+nYXnY0LolBgNzo7GL1eWIU1MbfYcPeRevwT7voEXl4=;
        b=vt5ou3i1afDsvzdLmGtD4+EGaFLmzYjiPmYNWavP7y66uEszWXJGJFnYfFd+Kf8YAS
         4Pgtsx6a6cHRw7Jmmolv/fkZ7acc0n+sAJ/lpEk7BQqrPQgF+4DiAv/bXSRdS7Vv/BEn
         nEiR20MWHCzm6xJUZhCkCbAz/IRLqvm1BtZoQMCdMlvp2+mm2MpbL3Ud3iV05ZM1u1BG
         toMz8SayGh249mfQKbX1LYAxfL6A9FG26/+uqCie8Q3uyl+JO2b9b/nPjQvpT8NhnQYO
         vDFIXF88Fc1/oEC0t7P6lrKAD9i204cKc2ae216JHO0JnNMNOlczPtsb7cI4M9TZ2q+/
         ihnw==
X-Forwarded-Encrypted: i=1; AL+hErEBSI04qqwfuySSAc7mCpB/H7jq67bAdYrev54/Pj7RO61UbDA91UKxipUlFY3V64+q0pTWWh4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCGjeAl1T8mBPc2W88zuy8CNWYrLy+HXJm26zvDC+8ot9J27GB
	rsYBwdSH/3LbePNqBEbddIuqaS+l8tC2a4JMvW2F9YpuS5m04Kl5H5jIGhm3wXWvQbHypGX+qzN
	a6ENPpToCVwfwMc7WJbf+2J0vw/6QSVs=
X-Gm-Gg: AZFdTZfdGDcuBUnxnbiWRmCaTVhTLSslmine2T6ouauFOXtjOsaBizy4Dh6GgHIg2PP
	NidDLHURs6jI9azi07niibNmlgTbmiB219WK6RqE8XAO4PbAfKRLuUTvaJ81yh+Li0A4lRby/Rp
	GGOtZmrm9m6T84f4K5zitjvnsJjz1upztccPc2E67nitVVsk5f8T70hCNdcNX+enPepsSAiNEoe
	t8hRFDWoRXsrBDT9cxS/TOVk2HGMqkj9ms8Z+QvGRRHSjH/gaCRgd+lRRroen30lNfWxb6b1n+4
	19gb+qrtLpN2L03Wr6dHuDr0sbVA3vd/A0Mj9f8d7/YKs7xoQ03Z7b1USXE919lxiiQay8PsHEY
	g2fbYlUn9+aKJuDsYYbzzn+cSddnzz6cUgcyHBu+2mCxouxHPajxbLxUTAhjMdREtjmBlfwL0yg
	hxes4vrGQK/NFVHGbeCTd+3kssZC0AxWdOVnX1fDzpaWl9o8S8t9RIM6/jOuW1ciyfgtrODA==
X-Received: by 2002:a05:6402:3716:b0:6bb:6a9:b1b7 with SMTP id
 4fb4d7f45d1cf-6bcc0bf952amr6118887a12.6.1796684953108; Mon, 07 Dec 2026
 15:09:13 -0800 (PST)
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
Date: Tue, 8 Dec 2026 02:09:36 +0300
X-Gm-Features: Aa3M54pssPd-4pWckFBWtCldn7klOXjAr9bScaPH3TxpMpYx4-_uCrAa489kZfk
Message-ID: <CAMnMt5a2GwYme9Qi7bd33WhupG5c_+Evjzd8+_q4Ta5Tm+6e2w@mail.gmail.com>
Subject: [PATCH v2 1/6] netxen_nic: add BQL, xmit_more doorbell batching, and napi_consume_skb
To: Manish Chopra <manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>, 
	"GR-Linux-NIC-Dev@marvell.com" <GR-Linux-NIC-Dev@marvell.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From 4514cc7f2bffd3b7b93646c95063d1073cece319 Mon Sep 17 00:00:00 2001
From: Herman Semenoff <GermanAizek@yandex.ru>
Date: Sun, 6 Dec 2026 22:37:51 +0300
Subject: [PATCH v2 1/6] netxen_nic: add BQL, xmit_more doorbell batching, and
 napi_consume_skb

Add Byte Queue Limits (BQL) accounting and netdev_xmit_more() doorbell
batching on the TX path, call skb_tx_timestamp(), and switch TX
completion freeing from dev_kfree_skb_any() to napi_consume_skb()
with the NAPI poll budget.

Also reset the TX queue BQL state in netxen_release_tx_buffers() and
ensure the doorbell is rung whenever available TX descriptors drop to
TX_STOP_THRESH so a stopped queue does not leave descriptors invisible
to the firmware.

Tested on HP NC375T (NetXen NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full)
against an OpenWrt 24.10.4 (armv5tel, Linux 6.6.110) peer at 192.168.10.1:

  Test (eth2 -> 192.168.10.1)    Before               After
  ------------------------------ -------------------- --------------------
  ping -c 20 -i 0.2 min/avg/max  0.148/0.175/0.233 ms 0.140/0.161/0.242 ms
  ping mdev                      0.023 ms             0.020 ms
  iperf3 TX 1 stream (10s)       329 Mbps (389 retr)  321 Mbps (405 retr)
  iperf3 RX 1 stream -R (10s)    477 Mbps (0 retr)    478 Mbps (0 retr)
  iperf3 TX 4 streams -P 4 (10s) 363 Mbps (510 retr)  372 Mbps (475 retr)

Throughput is CPU-bound on the armv5tel OpenWrt peer; average ping RTT
improved by 8.0% (0.175 -> 0.161 ms) and 4-stream TX throughput improved
by 2.5% (363 -> 372 Mbps) with 6.9% fewer retransmits (510 -> 475).

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 drivers/net/ethernet/qlogic/netxen/netxen_nic.h     |  2 +-
 .../net/ethernet/qlogic/netxen/netxen_nic_init.c    | 13 +++++++++++--
 .../net/ethernet/qlogic/netxen/netxen_nic_main.c    | 12 ++++++++++--
 3 files changed, 22 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
b/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
index 3d36d23df0c6..a8100bf19108 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
@@ -1762,7 +1762,7 @@ void netxen_nic_clear_stats(struct
netxen_adapter *adapter);
 void netxen_watchdog_task(struct work_struct *work);
 void netxen_post_rx_buffers(struct netxen_adapter *adapter, u32 ringid,
  struct nx_host_rds_ring *rds_ring);
-int netxen_process_cmd_ring(struct netxen_adapter *adapter);
+int netxen_process_cmd_ring(struct netxen_adapter *adapter, int budget);
 int netxen_process_rcv_ring(struct nx_host_sds_ring *sds_ring, int max);

 void netxen_p3_free_mac_list(struct netxen_adapter *adapter);
diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
index 8bc4e2b69569..1f490a2d75a6 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
@@ -142,6 +142,9 @@ void netxen_release_tx_buffers(struct
netxen_adapter *adapter)
  cmd_buf++;
  }
  spin_unlock_bh(&adapter->tx_clean_lock);
+
+ if (tx_ring->txq)
+ netdev_tx_reset_queue(tx_ring->txq);
 }

 void netxen_free_sw_resources(struct netxen_adapter *adapter)
@@ -1730,10 +1733,11 @@ netxen_process_rcv_ring(struct
nx_host_sds_ring *sds_ring, int max)
 }

 /* Process Command status ring */
-int netxen_process_cmd_ring(struct netxen_adapter *adapter)
+int netxen_process_cmd_ring(struct netxen_adapter *adapter, int budget)
 {
  u32 sw_consumer, hw_consumer;
  int count = 0, i;
+ unsigned int done_pkts = 0, done_bytes = 0;
  struct netxen_cmd_buffer *buffer;
  struct pci_dev *pdev = adapter->pdev;
  struct net_device *netdev = adapter->netdev;
@@ -1762,7 +1766,9 @@ int netxen_process_cmd_ring(struct
netxen_adapter *adapter)
  }

  adapter->stats.xmitfinished++;
- dev_kfree_skb_any(buffer->skb);
+ done_pkts++;
+ done_bytes += buffer->skb->len;
+ napi_consume_skb(buffer->skb, budget);
  buffer->skb = NULL;
  }

@@ -1771,6 +1777,9 @@ int netxen_process_cmd_ring(struct
netxen_adapter *adapter)
  break;
  }

+ if (done_pkts)
+ netdev_tx_completed_queue(tx_ring->txq, done_pkts, done_bytes);
+
  tx_ring->sw_consumer = sw_consumer;

  if (count && netif_running(netdev)) {
diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
index 67d9bf69f8f2..03e20b0defd4 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
@@ -2115,7 +2115,15 @@ netxen_nic_xmit_frame(struct sk_buff *skb,
struct net_device *netdev)
  adapter->stats.txbytes += skb->len;
  adapter->stats.xmitcalled++;

- netxen_nic_update_cmd_producer(adapter, tx_ring);
+ skb_tx_timestamp(skb);
+ /*
+ * BQL plus netdev_xmit_more() keep a burst of skbs to a single
+ * doorbell. Always kick when the ring is close to full so a
+ * stopped queue cannot sit on descriptors the firmware has not seen.
+ */
+ if (__netdev_tx_sent_queue(tx_ring->txq, skb->len, netdev_xmit_more()) ||
+    netxen_tx_avail(tx_ring) <= TX_STOP_THRESH)
+ netxen_nic_update_cmd_producer(adapter, tx_ring);

  return NETDEV_TX_OK;

@@ -2343,7 +2351,7 @@ static int netxen_nic_poll(struct napi_struct
*napi, int budget)
  int tx_complete;
  int work_done;

- tx_complete = netxen_process_cmd_ring(adapter);
+ tx_complete = netxen_process_cmd_ring(adapter, budget);

  work_done = netxen_process_rcv_ring(sds_ring, budget);

-- 
2.55.0
