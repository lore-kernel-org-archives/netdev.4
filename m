Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325136;
	b=F8S+VQUX7hpZER1ocZbmdTVg4POPoG+qkJzUgL6o+roup/3SYfoQ7A9+46rZlXrENV3L
	 DPRiL1ILREyUjOfc7Ljbas4CSYjmXM62cd/fXSJV/lZWb2DHyYllNmL3L39AaQMFK5Jz4
	 U6vl1+YcIqR1QtTbBe4lcFJvkKy1/FIpaCRCaM/U12yTbprv9Q0t0Vt4ExiE5o7d8DBUA
	 1Y7qd7qwr5n1DZ90lqY3s2KhmDvGGGNJnTTM05ucbY3i9dvoZ1WgoUfm+IBqHO9vjgkx+
	 oYqrcTRpW96l1uevrxenEAwF+m0pZSEd3Wz4bRbL6oCREkSc5d2OsJqSXTiF8G1IveQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+4DPY+V6+91N/s8eooU16UGn1S1TEew+nAc//qaOWYQ=;
	b=0F7fxjBUyxsy2+nfgL++ILmpxp4wGVBM/ftIPzSQyO809ISmyrd4ph8AFmbYoA3KSlgm
	 l5zXWdfuFVWUIh8+rayuG3AWjXc7FmOBhAoQuIbQIwIk/jhW4iH+S1uDY6Jsem44wJsDl
	 2Rd67BxSUAmV7n/nTDb2QBT1tDicT5VjnjYgrehVdpERqVhhi7GFFKBfx7mgDxudvycrl
	 uDG8nJy6mLla5BhrBatInEFjIOxVHkzs7xc8+ziyV7r1b7w+ASgQWJ6N693RnCzEqax5f
	 WOXaxdJOARE7ziES3dzHnGU+9XTIbIyIBUHMY0Ml4VMpvhQBR/XfBb8pu/G7zvy5xtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0JtMfGpn;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A61DC606A324
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 08:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A61DC606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0JtMfGpn
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c553eed3da8so70022266b.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 00:58:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797325134; x=1797929934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+4DPY+V6+91N/s8eooU16UGn1S1TEew+nAc//qaOWYQ=;
        b=0JtMfGpnLYrPZOKLpKBi+xtMY5g2Mp0yG/r+bQssr+brebjUTPlrLKe4SRlnXyqsV3
         eQ+eQcd/k88Ef+/yH+zfspLZu+/AIOloi1+YMAGQ1M7AzRDabxNKuF4DXfO+GFhUQCLa
         RyG1y4P34xwKVPNB5EFjK90kdr7SwCyHlVBxwCMcunlDdx5zDMpmkJjfZFpTEYFYD0xB
         yyAWCbTzBf3cDmdBqYnlT2wlbbWvhpj6d9eSBMgZZ2MX1MxeFCwf22MjVuchOvf6Nsw/
         UTohXEIjNwwei4og/pPee2KOAT0i4og/De4O841KQpgzdeEsaKT71q6lm+1UzekABVRV
         drjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325134; x=1797929934;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+4DPY+V6+91N/s8eooU16UGn1S1TEew+nAc//qaOWYQ=;
        b=fMUmok8YxnWka4kqjC/EP3/jrvrCQO8c5secM1GlJ1fOcsaXtD8Knyc5xgYABBBy2b
         WiiYAhjAfXGFp6zk8NrExwZ/RVUhgwYIlUtz4dupO2Oi0/fl/jJk197gG+RgR9dyl7AD
         3txoJZoA+/ogxY9siJG+75tqpMHFQrKYGfiNLh6TENopMByyv1uESeB6YkQQCIcKliw/
         OptU0TmnZZvrmpuaeBeafVAt/G1AnLFovdAL9PUUxrIOdvvYNxd//E4dgRr4ovCgN9BD
         swxFrViNVdcHARiWnNSKGfh54WcwHjArrXpIG4wZNsi4DG2d2NPncsAFtgafTzBs+m24
         fnBg==
X-Gm-Message-State: AB4q+uFkDgcxdkGqwA25F3hY39Az3Bu3rkO6MQsY0LMZ4L6HxdrByxwI
	Id5SR3LCDpjds6Mh+lqZeUQ6wmwihbdgrgyKVb2TRNDUv43hRXHLWkQ5RYQxiHXiL4w=
X-Gm-Gg: AZFdTZeSXfVDrTEIwpOwNMp1qn7ra/x30qWwfpCTwXb+gHas6rp1Y+AB1HIIn7OivIK
	J+udC6Lt5UXUSjQedys93tfD3uCtCYuPN9Adt8spwEY06j2Im0aOvo2wQkS4/mRfp0VaQBTth23
	HRzekMunyV9zKaw7rN3424FKNo7k9cnUS+c0BaWqrRLnptAyW3BCztB2H4R3uqgCzaJU6ZW4aTJ
	lt5YIIsaiUfYQ8ZLbkfvn+UHyUo07q0UQvVSxnDcBrlgE+GoxPdDbn9XMqs4edehSZOswdasbdb
	J8apWyb5ZympHFp/rjS2pQzlL4dPneyuIzHBUA56Z+Revd/5kOFJpBQd38lHk7AcLhyzNSWvB7A
	OrmrfLoFNuUMGGxlKDa9ReKaT8wenbQyeN4sLZ9uWqu7y1FUZ79QVmqT3Y4Oku4boERWXi0WFFY
	jxionE4QLhdtHQWMs8P9sE+um5VPkDV3OV8YvWfgjmMcLPND8RGhaqAEQ8Kns+fu+JK0LqhZI1Z
	enJTgE5VYf3lhuS0zQnJFKhAsoT2yZImjmruwyuShbWPD3GoH11ArDzm1cLGx4SIOAKn4nHsWAC
	Wx7dDa8hlbhsxsU6F3iFJBfNxnBQI+GblIb2CkwrrXrHgrEImbRKXoWrykMUfmV35WuAyk9Tz0D
	Ozlx8V2Bk+blbU03/V4bjgRLxqGa8T4ef92Y8SUN4
X-Received: by 2002:a17:906:478f:b0:c50:5005:8ed0 with SMTP id a640c23a62f3a-c55f397dd08mr560920066b.13.1797325133918;
        Tue, 15 Dec 2026 00:58:53 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ece1sm33637166b.37.2026.12.15.00.58.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:58:53 -0800 (PST)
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
Subject: [PATCH net-next 1/6] netxen_nic: use RX-only NAPI poll for secondary MSI-X rings
Date: Tue, 15 Dec 2026 11:59:08 +0300
Message-ID: <20261215085913.21936-2-GermanAizek@yandex.ru>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215085913.21936-1-GermanAizek@yandex.ru>
References: <20261215085913.21936-1-GermanAizek@yandex.ru>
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

nx_fw_cmd_create_tx_ctx() always binds TX completion interrupts to
msi_index 0 (sds_rings[0]). Registering netxen_nic_poll() on every
RSS status ring caused secondary CPUs to contend on tx_clean_lock and
bounce tx_ring cache lines on every RX interrupt.

Add netxen_nic_rx_poll() that processes only the receive status ring
and register it for sds_rings[1..] in netxen_napi_add().

Tested on HP NC375T (NetXen NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full)
against an OpenWrt 24.10.5 MIR3G (MT7621 MIPS, Linux 6.6.119) at
192.168.5.1 (10s runs + 40-packet ping):

  Test (eth2 -> 192.168.5.1)    Stock                After (Patches 1-5)
  ------------------------------ -------------------- --------------------
  ping -c 40 -i 0.1 min/avg/max  0.461/0.602/0.701 ms 0.452/0.531/0.720 ms
  ping mdev                      0.068 ms             0.040 ms
  iperf3 TX 4 streams -P 4 (10s) 905 Mbps (318 retr)  902 Mbps (485 retr)
  iperf3 RX 4 streams -R -P 4    649 Mbps (9 retr)    656 Mbps (12 retr)

Back-to-back 6s single-stream comparison in the same router window:
  Stock: TX1 619 Mbps, RX1 389 Mbps, ping avg 0.627 ms (mdev 0.135 ms)
  Patched: TX1 650 Mbps (+5.0%), ping avg 0.527 ms (-15.9%, mdev 0.041 ms)

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 .../ethernet/qlogic/netxen/netxen_nic_main.c  | 23 ++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
index 67d9bf69f8f2..bea714563a07 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
@@ -55,6 +55,7 @@ static void netxen_schedule_work(struct netxen_adapter *adapter,
 		work_func_t func, int delay);
 static void netxen_cancel_fw_work(struct netxen_adapter *adapter);
 static int netxen_nic_poll(struct napi_struct *napi, int budget);
+static int netxen_nic_rx_poll(struct napi_struct *napi, int budget);
 
 static void netxen_create_sysfs_entries(struct netxen_adapter *adapter);
 static void netxen_remove_sysfs_entries(struct netxen_adapter *adapter);
@@ -172,7 +173,9 @@ netxen_napi_add(struct netxen_adapter *adapter, struct net_device *netdev)
 
 	for (ring = 0; ring < adapter->max_sds_rings; ring++) {
 		sds_ring = &recv_ctx->sds_rings[ring];
-		netif_napi_add(netdev, &sds_ring->napi, netxen_nic_poll);
+		/* TX completions are bound to msi_index 0 (sds_rings[0]). */
+		netif_napi_add(netdev, &sds_ring->napi,
+			       ring == 0 ? netxen_nic_poll : netxen_nic_rx_poll);
 	}
 
 	return 0;
@@ -2359,6 +2362,24 @@ static int netxen_nic_poll(struct napi_struct *napi, int budget)
 	return work_done;
 }
 
+static int netxen_nic_rx_poll(struct napi_struct *napi, int budget)
+{
+	struct nx_host_sds_ring *sds_ring =
+		container_of(napi, struct nx_host_sds_ring, napi);
+	struct netxen_adapter *adapter = sds_ring->adapter;
+	int work_done;
+
+	work_done = netxen_process_rcv_ring(sds_ring, budget);
+
+	if (work_done < budget) {
+		napi_complete_done(&sds_ring->napi, work_done);
+		if (test_bit(__NX_DEV_UP, &adapter->state))
+			netxen_nic_enable_int(sds_ring);
+	}
+
+	return work_done;
+}
+
 static int
 nx_incr_dev_ref_cnt(struct netxen_adapter *adapter)
 {
-- 
2.55.0

