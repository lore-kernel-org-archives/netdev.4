Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798773952;
	b=LzM63BpRaCgCrBSpVw1kaTF7hrlsE9Tyq6IJPFRlZygMAH1HPCtXasiWRusANyHxhrha
	 ajyDCLsOGiaedKLuS1ey87iIPoLiblSTtwaBLqXgHC5yR97pdLh1ZFKajHczSJ9XIP6LK
	 F77H8C7Aqv0KwIDv5ZHCiKXXOmlWCkdPUAlHIUpHlUt5C4ylK4JVVBR/K5Bmwapou5bGX
	 tzagm5Kkhi/4EL5WVKAzsRzI4P+Wjigm75ZsbwOu5yurwohSSm9LX2SHKvfVbrq2cVg5Y
	 dW8nD7+w6mAs7dwalqvIe5rtz1h4KCT/cVK78wG2N3kDlvc5/xcG53Wsvaq95PwVCMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798773952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ANZ3aChw1D/tJTXqUr12WvaOvMjT3h0YlhgR94r2kg0=;
	b=1DMcr8QNQyDjZOFexg4ee0Aykthb9BMRVXkbzIfjKmQZRZpbAVHDiExmzLqfU9AGsCFC
	 t4gMsFh84FsRWQhcy2XBZkkw4qEnD0yPbqhGXAskyeSTLoa7vUddNzt7XgjZL4h6rMX5P
	 lNniIjD0BTdUxzgaEFi/9E3xkrpt2LWztyyFFNYB1g1fbraZDgpMILU56/FFzsmyN1iXm
	 PtW/EyuRNmapGnnalKbe8fMUGIbfitMX46kQNY5zO5/H7RCRL1x8UleQCVZxm386zVit8
	 sagTKAka1eJNJtS2WWXQZM+U8RMrgrcsV5SiKn9us5CKnrqcUZd0DBaqw4HtpFzMPuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k1sGWTm7;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED486606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 03:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED486606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k1sGWTm7
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso8477428c88.1
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 19:25:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798773951; x=1799378751; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ANZ3aChw1D/tJTXqUr12WvaOvMjT3h0YlhgR94r2kg0=;
        b=k1sGWTm7/0PDS9HeT82maGXF3uMB1ahfhDBpd8QIlvDDU/X9P6bLHa7rTQiAk8Z7Mv
         Aaomfsb/GmG1XKiaKhMad0oVzHm6xoxaVJ5ZnAZ2vcQ1Pgyo0mrpDGdi84Ai49CubdI6
         qF4CHpGNpJ9XW7hYmVPCuerRpygRBCANiY7wUo9yZB9M04EtZh6bvI6v5K0pc4ffguT/
         lhqrksepG7NcFDggwqSuitZFGkohfpK64314iKGCcKD2MyKdgYZyP1R4TAJZ+pWcE986
         OPE9ImkUwLGg9Ud04jC7nQh/MTUUIKaOMtBAnCl+kWNuRu85ge2lTDdSONguFtCmDSjm
         Ug1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798773951; x=1799378751;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ANZ3aChw1D/tJTXqUr12WvaOvMjT3h0YlhgR94r2kg0=;
        b=iBjoganlNpLDudsXWCXJAfm+Bnxac/eR4h8UpRaYPalGTAUouwvLtD1wiKT1ZFywo4
         YZq7Kzv7hTR2RlsXkMwp7hMu5ffvMfqdPgZPK+ZvrWe/RP2KXdkBOu5BUURn2EiNfcYH
         bK39G2Swe7dsiIEBS4RFzCscbfwKW6KSSDGJXh4xQjdUXy1c6byH2RJjJl1RCs9iCaMN
         s3dpa1jCr42toqM+XpA648RNT0Ce+26msknZ9QHR30Gyvq5Sfq914CYuGRFNNFROlnID
         6P4CQnKCRfHPH+lQtwF5H3fkuLuGmK03wriyezWSTV/6YmyAnq6OdihS4ddXGkn7GIuL
         LVLg==
X-Gm-Message-State: AB4q+uFk6icvff6L4YBXUI2RtyFaJKA0EjLggwiiyS9SiIpeJbU8Q3bm
	0D7zWg/AixW5McZIJNBdA3p0IP80OTL/x7twLY6sNeyLjRRbr7dlrRRh
X-Gm-Gg: AZFdTZe//8nHPJSKbOOO9gN79F2T5hEEbBpSfgK8gpl+uGQRfpyLCupTv/sNRIKErYj
	45AgFrhPbDmi6q7igcqJjAUO39kuXxZ7w5DAJWwL8rNUIZGgOksG8Md/SYYLx/J1DFMrgJjkEN7
	JBxpaub3Jk5xpM+p5erd74MuL/VvzqSY8nk65S7KogaO3DOe6F73gMgAIx0LyojVR5jKaFzuYRi
	OF4UdqN0p7xsPoDv0NwIEdHS3F9GRe6b+/QIWGAyIRgp1mKN61o69hHQSPGBQQf/hP+oyG+nG7j
	5iLqCsgaSWdfzqHfMYfg6IBgTkqIO+tNYVGcwwIFEStTHbIxcEq1WRTrvsasGCF2VzYymT9t77Y
	DoRunJSRzX3OeATT31gimyheVbvnPRJmFbJbWjTJwhTk68OKIO/oaDGUiySdAUD3cjF8z0oZVzL
	Rdfp19Rxy54NthHt/MMWKx9jDILQUrpJ/WhIrC5YLca7fnquMUdpdMMk9Za34/Q34I2TYpQ/ql4
	lib69cS8ux/QjYogKW+4Y1TmVKf+cdEvH2r7JmUVrNuXveIfm0QuTkFoAEsl4Buj5ENy1bvU1gb
	fejYAysRm3STOATCpMPp0rZA4uO9vFLPIL5ImVh3xgqUtY/iE50o1iNV4QQ4hptYz0wIjhYN+Vn
	eTCHfcxcLfo46E93ZU33WBJAzuiBIXtWeupSb34Q3tVCuIS37NGhPCRYQwxS7KNDR+b+Iy1FgsH
	h6SfuDw1WxIqVio+V3tfpFopidJdFDr1XXGajPwxUt
X-Received: by 2002:a05:701a:cc4c:10b0:1dd:cca0:f921 with SMTP id a92af1059eb24-1ddcca0faaemr9955765c88.21.1798773950920;
        Thu, 31 Dec 2026 19:25:50 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm115605096c88.5.2026.12.31.19.25.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 19:25:50 -0800 (PST)
From: Jason Xing <kerneljasonxing@gmail.com>
To: willemb@google.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com,
	jacob.e.keller@intel.com,
	aleksander.lobakin@intel.com,
	maciej.fijalkowski@intel.com,
	dima.ruinskiy@intel.com,
	kuniyu@google.com,
	richardcochran@gmail.com,
	gerhard@engleder-embedded.com
Cc: netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org,
	Jason Xing <kerneljasonxing@gmail.com>
Subject: [PATCH net 2/4] tsnep: convert RX hardware timestamps in NAPI instead of netdev_data
Date: Fri,  1 Jan 2027 11:24:29 +0800
Message-ID: <20270101032431.31469-3-kerneljasonxing@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20270101032431.31469-1-kerneljasonxing@gmail.com>
References: <20270101032431.31469-1-kerneljasonxing@gmail.com>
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

Commit 0abb62b68252 ("tsnep: Add free running cycle counter support")
stored a pointer into skb->head (hwtstamps->netdev_data = rx_inline) in
tsnep_build_skb() for deferred lookup in tsnep_netdev_get_tstamp().

If pskb_expand_head() reallocates skb->head before recvmsg(), the old
skb->head is freed via skb_free_head() while skb_shared_info is copied
verbatim, leaving netdev_data dangling. Paths reading
skb_hwtstamps(skb)->hwtstamp directly (TCP, AF_PACKET, BPF, or
!CONFIG_NET_RX_BUSY_POLL) also leak the raw kernel pointer to userspace.

Populate hwtstamp and hwcycles directly in NAPI to avoid socket layer
calling the driver callback.

Remove tsnep_netdev_get_tstamp() callback.

Fixes: 0abb62b68252 ("tsnep: Add free running cycle counter support")
Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
---
 drivers/net/ethernet/engleder/tsnep_main.c | 23 ++++------------------
 1 file changed, 4 insertions(+), 19 deletions(-)

diff --git a/drivers/net/ethernet/engleder/tsnep_main.c b/drivers/net/ethernet/engleder/tsnep_main.c
index 5db04e209dc6..7cf46c426e15 100644
--- a/drivers/net/ethernet/engleder/tsnep_main.c
+++ b/drivers/net/ethernet/engleder/tsnep_main.c
@@ -1397,10 +1397,11 @@ static struct sk_buff *tsnep_build_skb(struct tsnep_rx *rx, struct page *page,
 			(struct tsnep_rx_inline *)(page_address(page) +
 						   TSNEP_RX_OFFSET);
 
-		skb_shinfo(skb)->tx_flags |=
-			SKBTX_HW_TSTAMP_NETDEV;
 		memset(hwtstamps, 0, sizeof(*hwtstamps));
-		hwtstamps->netdev_data = rx_inline;
+		hwtstamps->hwtstamp =
+			ns_to_ktime(__le64_to_cpu(rx_inline->timestamp));
+		skb_hwtstamp_cycles_set(skb,
+					ns_to_ktime(__le64_to_cpu(rx_inline->counter)));
 	}
 
 	skb_record_rx_queue(skb, rx->queue_index);
@@ -2271,21 +2272,6 @@ static int tsnep_netdev_set_features(struct net_device *netdev,
 	return retval;
 }
 
-static ktime_t tsnep_netdev_get_tstamp(struct net_device *netdev,
-				       const struct skb_shared_hwtstamps *hwtstamps,
-				       bool cycles)
-{
-	struct tsnep_rx_inline *rx_inline = hwtstamps->netdev_data;
-	u64 timestamp;
-
-	if (cycles)
-		timestamp = __le64_to_cpu(rx_inline->counter);
-	else
-		timestamp = __le64_to_cpu(rx_inline->timestamp);
-
-	return ns_to_ktime(timestamp);
-}
-
 static int tsnep_netdev_bpf(struct net_device *dev, struct netdev_bpf *bpf)
 {
 	struct tsnep_adapter *adapter = netdev_priv(dev);
@@ -2377,7 +2363,6 @@ static const struct net_device_ops tsnep_netdev_ops = {
 	.ndo_get_stats64 = tsnep_netdev_get_stats64,
 	.ndo_set_mac_address = tsnep_netdev_set_mac_address,
 	.ndo_set_features = tsnep_netdev_set_features,
-	.ndo_get_tstamp = tsnep_netdev_get_tstamp,
 	.ndo_setup_tc = tsnep_tc_setup,
 	.ndo_bpf = tsnep_netdev_bpf,
 	.ndo_xdp_xmit = tsnep_netdev_xdp_xmit,
-- 
2.43.7

