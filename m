Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564528;
	b=sY8/m5z13PJPu/agRnh9uTEZcLh7gmR1yrcJXtmY1dGFn2xGXJheGVT3ih67YcE7SkeM
	 ljQ9jjBn9MXwhU7SOx+zMcHcmHRafkjRExCT9raZHubkb62MMXKI45plqIGgcbIk0bPnl
	 ndKWGcN/96K1X/K2Vq77tGPbR4CkR4G707l2S9/ZZMUnNlITW4vkkrRpaT4fkxY3TXtTR
	 j/g0M7d1hWEHCFiliIysPd9mN7oA5RZDcWvG6lnXsEn5tDF+CeQPQkj/ozV3vTfedyZR2
	 G5ACeFg1YKu/cF1lf/kGKq0Pe9Z2l9fYO/uaJ0z5IDZmH6okEaCcrEhpoaIaZkuNEmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tTiHWDr2+uPp9Q6o5ZZqjY17I9bYnXm8bjOJj2XPjRw=;
	b=D48Ovme96YZ/jZL09dOLKxd8l/8V+H4V5OGV0N5RZICBRBfNgERthCdEdmeIrFzDmMvz
	 hRWcEvSnlz1D7l6seXl3EBGozibRqbBQkMWnaB45htfzYVNGlJf7AjdCn+VoHLt/liY/x
	 zwymG9RusCxj54Bkpd93LiiCx2UflkDejL2lOaqxVJd07HN8jcuUL9kYtIy2l+O2EQB89
	 LOkJK2DXpSqCkVzM+6ibp15QbKlMCzjYpEosFj5YkigdC7MRuadOruO6uuXY0I8U65HHY
	 ZKAVpyoZ786udvTKD2Gh4DrZAAycIw2QjFl6qnKiOE38kHnVrKgv0VeBq0RxndqVYMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pChg7dFT;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED979606A336
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 03:28:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED979606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pChg7dFT
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so1659570a12.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 19:28:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797564526; x=1798169326; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tTiHWDr2+uPp9Q6o5ZZqjY17I9bYnXm8bjOJj2XPjRw=;
        b=pChg7dFTXvAinNR//Bx8bVc0miuF0kMAcv+OCSlw1/JEB++gI8zjFZrEeSt+rR/YV/
         rvWnc3dEo+fQ0I/6xAkLCMX7uIBQYE1GU6vAKYFDSLm41Prr2FGrc+O8MgGnkePCa794
         1tVORToV811nUHpvP+wXAy8nhEhDzE+C/NgPJ08yS2FeZx2H9zm+l8OmqyGyIwZsiEOo
         5lqkqTs+nHXFoexlQpGj6fOUVtUUkaYAnIZQjAwx8av1VFkrEUKjAmcrrDXcAlV+7CHL
         VywdjTo0kXlBsXIQe4usUL6vC9XgnPJPRuGWAvxNYZVZYSAnMWCovMQD3/tesRUkWh0L
         1vMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564526; x=1798169326;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tTiHWDr2+uPp9Q6o5ZZqjY17I9bYnXm8bjOJj2XPjRw=;
        b=R7v2VzocSW+25v39phRLpezbLqPiPBA8R4yz88MEAlLR58pegxRuOAk5QnbwO3LJTj
         CygGJJD1V4VxLllpiXK2zHXCOSsBiIxvu4h6JFKm4gVpwBpuT+8iwMrt+eXCpEwzC5p3
         AI967BneXI8NBoUrEM4cN2r28eT8u00BIVxcdhqW8Nivn1MKNhbBBqmdxJBRNW3x3UVx
         GQaZIJNh/cg+gl/w3CySeDj34ATM50j++Oh58AloC/q5umpdCNvhUECfcG3LsaX8osb/
         4dVHy5NJhXcn+MSNZDWGCgGH8bSCz6RboqJFwR+YtzmW3+Kh5OIREEeJkbnZuLm3eVF4
         Anww==
X-Gm-Message-State: AB4q+uGKeichSkYdkiuiBt5bsWjzG1NlE8pBw1/+C4ZAQtT4RwPlEB5K
	/p5ibfPggZbuRRvxhRUz5CWfEwHbyfNxik04dYV+xdeAhUSCBXaBHgJkgPaBjsds2OM=
X-Gm-Gg: AZFdTZerzKZI3apKuHqHieIxqQoDIMyJrK0K2PZciX8qF7MN86TcXkmQyy++JwYxuJa
	haUCAYpxNuczy52F0Jcq0soLvBkz2AD4cxxJM8bvWRKVxgm98H9npOsonqTlkDcnzp+nwjuZ3Vi
	XDZezmi4+vi0jYa38Dh53QLRIytwVbLnkHRJXQzPKzw3uDvOSlAlQOaAqwyE9zpTZU0WoYrVg4i
	/Jam0UtGNLeAlwc7TOSHqb23wwrMRoW4SFWipCY4IzHEgtM9+7nTQvdb5eWIeWoFQF/FJ/1NeWZ
	CCEccGiOS7DuATn1HthDV5f0+vXmMA+6UHO268+MNAISW6mZx/GVviFCclVY0AVN8QukSu2yulE
	Eqgh+xCg3V5zdxdxucQi+sqmP+iGcrLdmWTE+m7SKgV5xFUY5GP5+CTBBbrEm2o5EkVo3WMZcgQ
	az4mHUha103KRQ3D8tF+pk5EvcvpCZyJZ05nGRmsckSwjyEctVw1it2pXK8CoSz70eB2s7a8gZK
	BoVZTfdiw7wMjvbbSUDRBUKuNVeSj8ozQ5nGybA1KCt8SH93dfN2szcRFa56ZpBHP3w1p4BbC21
	JpDhBYc+H+uEQXwYh3aLUiLTmU4neUPNKfQIz14PJdi/+OSeJAQCacdUKVcLuDL3HD3pFCWxMm5
	RHoaOjo+pRHdf67pBKJamNG2BjrssQUP5Bc1oy2GSTjAyy+NMLu3JkkeWO9SPAw==
X-Received: by 2002:a05:6402:2b94:b0:6bd:ad74:895a with SMTP id 4fb4d7f45d1cf-6ccafb60c6dmr325983a12.21.1797564525948;
        Thu, 17 Dec 2026 19:28:45 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c9b89630bcsm2281186a12.23.2026.12.17.19.28.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:28:45 -0800 (PST)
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
Subject: [PATCH net-next v2 1/6] netxen_nic: use RX-only NAPI poll for secondary MSI-X rings
Date: Fri, 18 Dec 2026 06:29:11 +0300
Message-ID: <20261218032916.44339-2-GermanAizek@yandex.ru>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218032916.44339-1-GermanAizek@yandex.ru>
References: <20261218032916.44339-1-GermanAizek@yandex.ru>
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

On P3+ adapters, nx_fw_cmd_create_tx_ctx() binds TX completion
interrupts to msi_index 0 (sds_rings[0]). Registering netxen_nic_poll()
on every RSS status ring caused secondary CPUs to bounce tx_ring and
tx_clean_lock cache lines on every RX interrupt.

Add netxen_nic_rx_poll() that processes only the receive status ring
(and checks napi_complete_done() before rearming the ring interrupt),
and register it for sds_rings[1..] on non-P2 adapters in
netxen_napi_add(). P2 adapters keep netxen_nic_poll() on all rings
because netxen_init_old_ctx() does not bind TX completions to ring 0.

Note: secondary rings no longer keep their NAPI instances scheduled
with interrupts masked when TX work is outstanding, so TX reclaim
latency depends on ring 0.

Tested on HP NC375T (NetXen NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full)
against an OpenWrt 24.10.5 MIR3G (MT7621 MIPS) at 192.168.5.1 (6s):
  Stock:   PING avg 0.658 ms, TX1 638, RX1 464, TX4 934, RX4 558 Mbps
  Patch 1: TX1 714 (+11.9%), RX1 621 (+33.8%), TX4 954, RX4 626 Mbps

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 .../ethernet/qlogic/netxen/netxen_nic_main.c  | 33 +++++++++++++++----
 1 file changed, 27 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
index 67d9bf69f8f2..c098e9230252 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
@@ -55,6 +55,7 @@ static void netxen_schedule_work(struct netxen_adapter *adapter,
 		work_func_t func, int delay);
 static void netxen_cancel_fw_work(struct netxen_adapter *adapter);
 static int netxen_nic_poll(struct napi_struct *napi, int budget);
+static int netxen_nic_rx_poll(struct napi_struct *napi, int budget);
 
 static void netxen_create_sysfs_entries(struct netxen_adapter *adapter);
 static void netxen_remove_sysfs_entries(struct netxen_adapter *adapter);
@@ -172,7 +173,11 @@ netxen_napi_add(struct netxen_adapter *adapter, struct net_device *netdev)
 
 	for (ring = 0; ring < adapter->max_sds_rings; ring++) {
 		sds_ring = &recv_ctx->sds_rings[ring];
-		netif_napi_add(netdev, &sds_ring->napi, netxen_nic_poll);
+		/* TX completions are bound to msi_index 0 on P3+. */
+		netif_napi_add(netdev, &sds_ring->napi,
+			       (ring == 0 ||
+				NX_IS_REVISION_P2(adapter->ahw.revision_id)) ?
+			       netxen_nic_poll : netxen_nic_rx_poll);
 	}
 
 	return 0;
@@ -2350,11 +2355,27 @@ static int netxen_nic_poll(struct napi_struct *napi, int budget)
 	if (!tx_complete)
 		work_done = budget;
 
-	if (work_done < budget) {
-		napi_complete_done(&sds_ring->napi, work_done);
-		if (test_bit(__NX_DEV_UP, &adapter->state))
-			netxen_nic_enable_int(sds_ring);
-	}
+	if (work_done < budget &&
+	    napi_complete_done(&sds_ring->napi, work_done) &&
+	    test_bit(__NX_DEV_UP, &adapter->state))
+		netxen_nic_enable_int(sds_ring);
+
+	return work_done;
+}
+
+static int netxen_nic_rx_poll(struct napi_struct *napi, int budget)
+{
+	struct nx_host_sds_ring *sds_ring =
+		container_of(napi, struct nx_host_sds_ring, napi);
+	struct netxen_adapter *adapter = sds_ring->adapter;
+	int work_done;
+
+	work_done = netxen_process_rcv_ring(sds_ring, budget);
+
+	if (work_done < budget &&
+	    napi_complete_done(&sds_ring->napi, work_done) &&
+	    test_bit(__NX_DEV_UP, &adapter->state))
+		netxen_nic_enable_int(sds_ring);
 
 	return work_done;
 }
-- 
2.55.0

