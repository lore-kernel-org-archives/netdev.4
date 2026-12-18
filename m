Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564530;
	b=aoyJBxBwlsxMi2xdd8SJjHS6ltCJa4VTeJCnnj8gr1IE3PJgjkxcSF645veYX9dwKA+9
	 ScTILQq6NhLOx2tmH7MFoEHf/XSSEY0bvDItcAImHaPRwN+HwuTxCAhgRr0EwEMkaDSJa
	 W6lZKgvkzoscHZiK7R1uQTGhtFIWxEAnDENdjkdWOX/HhCqXy0jLXkhem7HtdF9QQ6JNy
	 tkcRclduZmGrBo1dDsyi/TfSQx7XlxUDp8+zkZgCyj8wSWjLDYw6jl128eWEnH3d0vBZf
	 7ZhHK7/uWUwsEddMyxvxChjndlpazwFjJprkFHNk+0tMSwY5aiNxPF5Gzj2MCFNcy2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/LIkK05Zc+GvajRB+uERUgko3web6VdhCFW+si5QLmU=;
	b=rkJoVHngl0H1d0NEfnqeuJXRlkPpeHtX1InkVZfD4bKAaQwUTk8/w13AEPwEy+u9HoYv
	 U1+hWrD4Iv/oKydQ1yzSOqBKpl9e0tt0Fr5nmzjaY0N3OFL255LzHCP+yZb5/jMO2GP/h
	 f/d/0plrXEO9Mfg8BH0uv7tLof8vsC0z9xGbf3943zsqX6Flk7BkwDO0P1JXBUGy8N5ky
	 u03IR8QAOsQPet9osa4/oEwieNWUqpwSr2+HFXaYT+pj2rml6RAsohmXBdQh4pDxCt/Kl
	 rodnUSm81+eHjARLw92ohitLfV6whc1rSbihOfHrLR69X98ue2C3Okz4uQ9xThVZeyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="z8ZA/m3b";
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79116606A682
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 03:28:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79116606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z8ZA/m3b
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c567aacc198so252984866b.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 19:28:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797564529; x=1798169329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/LIkK05Zc+GvajRB+uERUgko3web6VdhCFW+si5QLmU=;
        b=z8ZA/m3b6sbnw3dvfvPY5iwdXOz26PYNJJNbdoLHqvAON6Oeh4jfRVmhLaPcV+N2tu
         GG6EKtY6GEOqAQn7p0BTlCZXtfX6f6oKuwv91HyJTEJQGyjWumcDRjjdp2qDQzIwYhLD
         4S8fWAQIaj9KIR5+mYNCxxY5ccYi6kdr/R3wfgCrdzBeFuG2hFFqZOawezD4NkXKqmOS
         9DSxh69W7rk80EpI6GnANumMef5uAmkfWNomJywbpgJijxdFNoXG4TsVBYBEJ6h9WCWj
         wTHlJdp+7RjNKvzeDQCcxa7tbtnRNzxtEW8Wb+0JlQXLjAOBxRnCpd0UyGc/l3aFbhZf
         0j0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564529; x=1798169329;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/LIkK05Zc+GvajRB+uERUgko3web6VdhCFW+si5QLmU=;
        b=TtZ4g9oNNBEZO0Au1XFkgponZu7QjspN0tWVYOXErClQ0xG9BzV+ZjwhB5s1SrHwLG
         TYmmnWnRE9AML3h8fxSBq504ZTJFBQH8RIEpyfP62FmTR2hs4k9oVD3AUh4YT/Hfnk5c
         1mKxET117Jf7WU3r3EmKZn5i5sfl+NxWXxt5TknMxq0AEUBO3Ft4FVbC4dl89dhJQ5Sr
         KOt/Q9P08PgT6jls0hFUY7YvlzoIu6vjUbJ/3EdBT9asKzsaOiEkz0jeEMUz+ChWZNLP
         bpQnmvh5I8MIfI5hQIqwFF5ZIah5dBjDO623KFrUDXAU6M7GzRkBWByGbcRHTA+fmfHx
         mMfw==
X-Gm-Message-State: AB4q+uGivPWHk1At2LjUeqLTeFFpSOBqaf490teQuOQnnVuIMQ7SqMG3
	btiRXqVwXByayWnd6uhlsfwvAgUqJhKuo+s52NKjL0NpHk2rduul3EY3ivVohnLXzrU=
X-Gm-Gg: AZFdTZcsrC3C9EBegl9wQOEzSuOUvYRqcwvn45wIRHEhAB1azQ551oQhK5fG0xgV73B
	9EQRyDIe1aBEzkw3hd0qCZYzlgEUYzVJ6+kMiGrxflOJqTsyh232M+iXDNlxTMJZ7ffbLAwmXhP
	9FpFg+Dl0LvtSZadOY856GtvYmeM0jjQ9/MbQK1GU7X80KlJ13JJ7/wtebplPeY+rcZhZPj4mks
	MNgGskxMkEECaiwl8v6nUzYRnZ2dtLzX/yWt90OoDfIE5Ii5fj52ZZttRQnv31+CdEFAliTGwxh
	kznNfVVkVkR5xbIJSGZoPOKMDI6rnpxP6mC9FklheA4Y/Yre2pcstZ8UH7ex92CG+vVG+rsx7jG
	SsQ6xpKy19yMK8iLD7KbC0Fo93VJw8MN/VaiVVYTMbLUQGQbgyqp9nxOe7Nc032q/qMP6fZ9UR0
	F+6nYEErnT6dtk4rVuLTRD38ZLtOxesfY2cyahSJxMcvFdcWomuIMT/gIUYutNzXep0e2wNPPF9
	Np/C4bsvPm6zCBLjWGSuOjrNsUsuD+RmQUO0kyzKx67qFgrhG7twCFfW/TWDkBOYWM6+FkD2N+G
	vz2cQSNWh1k6zKKthPEWrNiwGEohvAygqSfih8tcbqDEP5Q+KiHOYFGEnCm9jxdeQcuE5MAvY52
	A66gVychG7rUoUOd2HpA96r+ixOIAWaVYcNfLiGA2UUXJXJQyFFCshIDqBCB+1A==
X-Received: by 2002:a05:6402:f22:b0:6c8:7d56:a0dd with SMTP id 4fb4d7f45d1cf-6cb35295375mr1568959a12.19.1797564528659;
        Thu, 17 Dec 2026 19:28:48 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c9b89630bcsm2281186a12.23.2026.12.17.19.28.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:28:48 -0800 (PST)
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
Subject: [PATCH net-next v2 4/6] netxen_nic: coalesce RDS ring locking and skip idle ring cleanups
Date: Fri, 18 Dec 2026 06:29:14 +0300
Message-ID: <20261218032916.44339-5-GermanAizek@yandex.ru>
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

Eliminate redundant spinlock acquire/release cycles on RX and TX rings:
- Factor out netxen_post_rx_buffers_locked() and call it directly under
  rds_ring->lock when splicing sds_ring->free_list[ring] in
  netxen_process_rcv_ring(), avoiding an unlock followed immediately by
  a spin_trylock().
- Skip locking idle RDS rings (such as the jumbo ring under normal MTU)
  via a lockless list_empty(&rds_ring->free_list) hint inside
  netxen_post_rx_buffers_nodb().
- Return early from netxen_process_cmd_ring() before taking
  tx_clean_lock when sw_consumer == le32_to_cpu(*tx_ring->hw_consumer).

Tested on HP NC375T (NetXen NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full)
against an OpenWrt 24.10.5 MIR3G (MT7621 MIPS) at 192.168.5.1:
  10s 4-stream: Stock RX4 649 Mbps -> After 674 Mbps (TX4 905 -> 922)
  6s 1-stream:  TX1 642, RX1 393, RX4 635 Mbps (single-stream swing on
  the 2-core MT7621 peer is within run-to-run noise).

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 .../ethernet/qlogic/netxen/netxen_nic_init.c  | 33 ++++++++++++++-----
 1 file changed, 25 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
index a1e4472161d5..b94871cd3ae5 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
@@ -28,9 +28,12 @@ static unsigned int crb_addr_xform[NETXEN_MAX_CRB_XFORM];
 
 #define NETXEN_NIC_XDMA_RESET 0x8000ff
 
+static void
+netxen_post_rx_buffers_locked(struct netxen_adapter *adapter,
+			      struct nx_host_rds_ring *rds_ring);
 static void
 netxen_post_rx_buffers_nodb(struct netxen_adapter *adapter,
-		struct nx_host_rds_ring *rds_ring);
+			    struct nx_host_rds_ring *rds_ring);
 static int netxen_p3_has_mn(struct netxen_adapter *adapter);
 
 static void crb_addr_transform_setup(void)
@@ -1719,10 +1722,11 @@ netxen_process_rcv_ring(struct nx_host_sds_ring *sds_ring, int max)
 			spin_lock(&rds_ring->lock);
 			netxen_merge_rx_buffers(&sds_ring->free_list[ring],
 						&rds_ring->free_list);
+			netxen_post_rx_buffers_locked(adapter, rds_ring);
 			spin_unlock(&rds_ring->lock);
+		} else {
+			netxen_post_rx_buffers_nodb(adapter, rds_ring);
 		}
-
-		netxen_post_rx_buffers_nodb(adapter, rds_ring);
 	}
 
 	if (count) {
@@ -1745,6 +1749,9 @@ int netxen_process_cmd_ring(struct netxen_adapter *adapter)
 	int done = 0;
 	struct nx_host_tx_ring *tx_ring = adapter->tx_ring;
 
+	if (tx_ring->sw_consumer == le32_to_cpu(*tx_ring->hw_consumer))
+		return 1;
+
 	if (!spin_trylock_bh(&adapter->tx_clean_lock))
 		return 1;
 
@@ -1864,17 +1871,14 @@ netxen_post_rx_buffers(struct netxen_adapter *adapter, u32 ringid,
 }
 
 static void
-netxen_post_rx_buffers_nodb(struct netxen_adapter *adapter,
-		struct nx_host_rds_ring *rds_ring)
+netxen_post_rx_buffers_locked(struct netxen_adapter *adapter,
+			      struct nx_host_rds_ring *rds_ring)
 {
 	struct rcv_desc *pdesc;
 	struct netxen_rx_buffer *buffer;
 	int producer, count = 0;
 	struct list_head *head;
 
-	if (!spin_trylock(&rds_ring->lock))
-		return;
-
 	producer = rds_ring->producer;
 
 	head = &rds_ring->free_list;
@@ -1904,6 +1908,19 @@ netxen_post_rx_buffers_nodb(struct netxen_adapter *adapter,
 		NXWRIO(adapter, rds_ring->crb_rcv_producer,
 				(producer - 1) & (rds_ring->num_desc - 1));
 	}
+}
+
+static void
+netxen_post_rx_buffers_nodb(struct netxen_adapter *adapter,
+			    struct nx_host_rds_ring *rds_ring)
+{
+	if (list_empty(&rds_ring->free_list))
+		return;
+
+	if (!spin_trylock(&rds_ring->lock))
+		return;
+
+	netxen_post_rx_buffers_locked(adapter, rds_ring);
 	spin_unlock(&rds_ring->lock);
 }
 
-- 
2.55.0

