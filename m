Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325137;
	b=kertj4xxewVW3fjqfpWth9Ex2H5pIWlpOkRmGgTqJpBJ+j08SVND/gai7G41wHNMgMSg
	 sUYWpkJn0NALymnkrErPG6WTSqTyNgqxdIofLDDcMbEZvgvrmW5ai4fdGpUr7uT7a2x8Q
	 xHPCYtVaNGf8Uc7tDpaNm5g5T/wLu/bu7TgEngldKaUFS4MDATALRbQ1HV9c4ZYNlDyyn
	 E4r7ziKrRcYDRbjLqJmFfaMPAhOim9YgRNd8mtjtotQ2gnRhWfAc2kcS5kLsPQGfi43Gh
	 9U6HUUhByzPdSRNPvq00nUV1f1uL6Kzu4c3BHQKYOZ1oV/xW+x7mn3SMZ6ZaNEsm85A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pCMnCQj4D3o891lVTUp/jCEZYXJJLyMa/mOG0ZiEEU0=;
	b=AwAVtKouxm8TzQcvZgDvAhkGllwLswsbbWvOKUW6a/hdsQUtDyOAqfSNc6TL5CPOi16m
	 tv0YSS8NsVgaCMFNjSqTc+c1Hx+TqOdw1NQlu04mb6rLcKb3NfEI+nN2x1VsfU5ViS6X4
	 H7B4rhfm5VrsNG2KJiGlfCO/a7geydevRCnMX4v5dHXms1smpUUefH5+FlxdK9ZmOaJVT
	 Xvwd0bqH55lJBJJlapM7Yxi13HNWO73Npu4hOAUVcI2m1Yjj9NYfwCX6S1esC/K1v/3N0
	 iOBLVJeLg5rCoVW9wb65yB3ADeqtUR34LMWeaKum4ZLYrF7vdx+lNjFlxOUTLiY3THg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cL18V8+0;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50678606A322
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 08:58:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50678606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cL18V8+0
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55725f83eeso68909566b.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 00:58:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797325136; x=1797929936; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pCMnCQj4D3o891lVTUp/jCEZYXJJLyMa/mOG0ZiEEU0=;
        b=cL18V8+07ShKhmuGd4MsXVjXpEYi7TFhUuESCf9gkAk8o22e+UkZxktrbAwgA7wEPF
         YdBT6Xdq/nOKd7/fLXBc7ah2WOvXn72s2qQ7XBMzxOub7I+VnO0FrXoNmA1k5tCsfLJv
         EKaNt7vXS8JIrxITAHSTjdVAEoPu97a01e6ezvXKJoxa10MJnuRUDTsJt+qSbsGPpA3f
         oA2MPoekwbfbcwdZVQzr4/oI/PCPG8UtkHecdL7iSxhvZZty5QJxz/u4fkjxz8evZxyi
         FEdPDjBpkXT3z/B1aThw0kcLnt4P8d6ZfPVjXa5YBtVxDRuJi8Aml2s6z7f0/aVYANIL
         RoSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325136; x=1797929936;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pCMnCQj4D3o891lVTUp/jCEZYXJJLyMa/mOG0ZiEEU0=;
        b=EIWEnZ6MuqC6LnFZ+ftTnMSOfi6ceQx/wirKpPviRQijTZxTTcpG2JpylB+wQrea/j
         y+HPcKD5cmY72pK2jg/rQImIGmlorngzpvzVppYiCGK+ytgA7P9AgNZ0tcAZ4Frzv7Nt
         tnz7ho1d5KfRCs+fHEaGO3sCUJNxghvuAyTwUGY9SEgj82dNSSM9w7k16xhntflN4P8G
         qc0jJZnnF3MI77lBWjZF1L54gCHpfXMUjf9Rotqevm/cA1fl9HmajKeUP41h3UMY92bL
         JUCMFs5yENyB3NJ10+mJ1E16Lh2ZShe2DgG6bGo4XwABTdmB6O8SXJw6c34As8mV5Y7F
         ohzA==
X-Gm-Message-State: AB4q+uEpqtSsTuoH/bvYcl5EBBWykBipKHvVstVhpYVTNCH7AzdYWOS/
	XiulX+1cSzzBN6OqmIMYgaySxyWoopXtEsw9/x8B+bEo8o8mRB9MsAkpyEp3inTTwHQ=
X-Gm-Gg: AZFdTZe3nINXV5nXNb7gYB09p+ySyJnIIzRZpWbcdv26UR/2rH+Qzb/68xBPS4TLv4Q
	fLgaUm8IrQmCl7vvq3aEhKrfEXxUqPLyY8UZ9WYhd9NLp9Rr3XdPVsAaDqPmPqcGOijFwGs3gHr
	lJC/lS5ZI8gVdTaWJ+Q8//m7GNr8OTW2JsC5tdpPkGiWoN3w+zaYiZu4sa5u8peg5/M+7/Nq0ZU
	aL3Z/7F8j6pj/uNOe0sn2F42clRyM25iDFyp4kpxLZcn6o5f3k3wsCYI2Rr/fvHBElA/UlDCX3w
	W3Ht40l7s2FbFj6hCNJEDpA9G4j2mxaOM2H/+z9NPFjtVGpU2Jw+Ca8Agb3NFVsu8ZQ2k233H44
	hlkMEHjVTKcrDU6ckcLnFMNboKrmRZoGN27/iornoCg8/1Tcb1YrL47s79ayKq77xCpjhLmYah/
	LY7Yt6t6adHA2QYouerkL+irGYcdHYaHmqCkQCPlfONSomN8rTOcQezjsRrppYijzLwnEne7Ygb
	4CaXN0srR6Hq2aFw3Uc/dSTUv2hugUi87dtd7456i21V2Ws4W4e14j8NN0/tZIR3yulUjbaNc1a
	08+0JVQkGHIpgR6gK7bJf4tbwXgt1SlOTPifqxT5vGlsXf3dOYp1Z9j8GiDv2+CIllKt1AQL9eI
	ByaHZzmNUmcfNPLMh1SD0Hu9ncOKoI2Stnuwdr+3v
X-Received: by 2002:a17:907:da9:b0:c52:1f8f:33c6 with SMTP id a640c23a62f3a-c564b214829mr116740866b.23.1797325135612;
        Tue, 15 Dec 2026 00:58:55 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ece1sm33637166b.37.2026.12.15.00.58.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:58:55 -0800 (PST)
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
Subject: [PATCH net-next 2/6] netxen_nic: allocate ring structures and buffer arrays on device NUMA node
Date: Tue, 15 Dec 2026 11:59:09 +0300
Message-ID: <20261215085913.21936-3-GermanAizek@yandex.ru>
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

Allocate tx_ring, cmd_buf_arr, rds_rings, rx_buf_arr, and sds_rings
on the PCIe device's local NUMA node via dev_to_node(), kzalloc_node(),
kcalloc_node(), and vzalloc_node() so hot descriptor and skb tracking
arrays avoid remote NUMA memory traffic on multi-socket systems.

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
 drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c | 11 +++++++----
 drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c | 12 +++++++-----
 2 files changed, 14 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
index 8bc4e2b69569..006793d8d72b 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
@@ -184,8 +184,9 @@ int netxen_alloc_sw_resources(struct netxen_adapter *adapter)
 
 	struct netxen_cmd_buffer *cmd_buf_arr;
 	struct net_device *netdev = adapter->netdev;
+	int node = dev_to_node(&adapter->pdev->dev);
 
-	tx_ring = kzalloc_obj(struct nx_host_tx_ring);
+	tx_ring = kzalloc_node(sizeof(*tx_ring), GFP_KERNEL, node);
 	if (tx_ring == NULL)
 		return -ENOMEM;
 
@@ -194,7 +195,7 @@ int netxen_alloc_sw_resources(struct netxen_adapter *adapter)
 	tx_ring->num_desc = adapter->num_txd;
 	tx_ring->txq = netdev_get_tx_queue(netdev, 0);
 
-	cmd_buf_arr = vzalloc(TX_BUFF_RINGSIZE(tx_ring));
+	cmd_buf_arr = vzalloc_node(TX_BUFF_RINGSIZE(tx_ring), node);
 	if (cmd_buf_arr == NULL)
 		goto err_out;
 
@@ -202,7 +203,8 @@ int netxen_alloc_sw_resources(struct netxen_adapter *adapter)
 
 	recv_ctx = &adapter->recv_ctx;
 
-	rds_ring = kzalloc_objs(struct nx_host_rds_ring, adapter->max_rds_rings);
+	rds_ring = kcalloc_node(adapter->max_rds_rings, sizeof(*rds_ring),
+				GFP_KERNEL, node);
 	if (rds_ring == NULL)
 		goto err_out;
 
@@ -253,7 +255,8 @@ int netxen_alloc_sw_resources(struct netxen_adapter *adapter)
 			break;
 
 		}
-		rds_ring->rx_buf_arr = vzalloc(RCV_BUFF_RINGSIZE(rds_ring));
+		rds_ring->rx_buf_arr = vzalloc_node(RCV_BUFF_RINGSIZE(rds_ring),
+						    node);
 		if (rds_ring->rx_buf_arr == NULL)
 			/* free whatever was already allocated */
 			goto err_out;
diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
index bea714563a07..62a265f577bb 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
@@ -145,11 +145,12 @@ static inline void netxen_nic_enable_int(struct nx_host_sds_ring *sds_ring)
 }
 
 static int
-netxen_alloc_sds_rings(struct netxen_recv_context *recv_ctx, int count)
+netxen_alloc_sds_rings(struct netxen_recv_context *recv_ctx, int count,
+		       int node)
 {
-	int size = sizeof(struct nx_host_sds_ring) * count;
-
-	recv_ctx->sds_rings = kzalloc(size, GFP_KERNEL);
+	recv_ctx->sds_rings = kcalloc_node(count,
+					   sizeof(struct nx_host_sds_ring),
+					   GFP_KERNEL, node);
 
 	return recv_ctx->sds_rings == NULL;
 }
@@ -168,7 +169,8 @@ netxen_napi_add(struct netxen_adapter *adapter, struct net_device *netdev)
 	struct nx_host_sds_ring *sds_ring;
 	struct netxen_recv_context *recv_ctx = &adapter->recv_ctx;
 
-	if (netxen_alloc_sds_rings(recv_ctx, adapter->max_sds_rings))
+	if (netxen_alloc_sds_rings(recv_ctx, adapter->max_sds_rings,
+				   dev_to_node(&adapter->pdev->dev)))
 		return -ENOMEM;
 
 	for (ring = 0; ring < adapter->max_sds_rings; ring++) {
-- 
2.55.0

