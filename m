Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325139;
	b=EQO2cK5jP8TCCajaCwLU7jCMoBUdBTUNPq/YWugUiHe3dLnu26Q2wss149H7PLjHZaME
	 udFRp+S7orqTowWn48lyjuuBaBoVOvT3mfIhdnTogYbc8KMDB48DuvvioW2kZHnhwwkrW
	 T1N/1ntFwgsnAhymhzVe0qRCq+gMwxhBF/+UvR/FCrZgHrcgzMuyXHW213txkpHfvUEZM
	 Q4yhExW2u8LGPqE4lJFfKutEZepzGws6sg7fEWC/ZKB8pJu0OMvqBu1ZoxFUyAjGrLU6L
	 2yxKLxbqDOQYF1j+MbbUY+KJxGfW7tFyMorq0wQRdYoh2eWgnqSAvWY+8R8+ATIZYww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qzNmse/OsppTTmKo7NbWmW+p/0PJ/SuRmtGtAdIaONM=;
	b=D1Irrm8ti8EXvJkDrVagxXTHGhsOSJGYY/lY/lbO89DtVVafp5CGG6h5c+aVzocKSbZ9
	 u0dqVGUq4MKUuxuJHVHmqJ1QaEfRD0Nfldj3OggEZyuoBMhvF0KP8d1A2K34loGzdfsel
	 mCk27X4Zq47GiVxRVSyNaVvy50gbSr1BcOqYHRMZTuOIlHtHvXF8m50Yvyigd7A8BhTP6
	 hjFV/313YCpMm5m+rcX2kndutp3EADaz3aN6K7sDH3gMiAoUkbLrZt5bo5SKVPlW5lVBd
	 5qWgT6D/WY6Y+H+aLyBGvYkMkb+Do1w56AWaINRE7Pp3CWkJszVNjm1Q01qsjQmcKCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WaqMcw5y;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2018606A683
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 08:58:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2018606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WaqMcw5y
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5235be7be9so81861566b.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 00:58:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797325137; x=1797929937; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qzNmse/OsppTTmKo7NbWmW+p/0PJ/SuRmtGtAdIaONM=;
        b=WaqMcw5yYaZZ3gxeTd0AKv8zu0QdD2+KdukzKgzXRpRLajK5Wo61Wev4tmrC/W+VwI
         IpswawNWt0oFl/xOHMKTWdGIetijjMWoEtgjPElgI6lyjaPC7w/ccRfHg327joooJ8HJ
         +fdfPHTnFcBurb8PgyT4iMeZxZJ621Pq26d1gXj1CV9rMc3/OfC1y2riPvDfeM4/crx8
         ST/Evfm+LJLQUoDGTbrBpRWl02xW0Wcb9OLYvsxCYshAjA5boDdOm0y/EGf0zF7K1Aon
         Iimj/n2ZnGarPfpfFdNnH8UfR2XcJa4UXFMcphdXJaBIhbPmqmmw5Ptyg2MKN4n8JJoy
         nGIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325137; x=1797929937;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qzNmse/OsppTTmKo7NbWmW+p/0PJ/SuRmtGtAdIaONM=;
        b=ytf46RDPoU/ZcOUldmjXbFjmRWCqhfmQ1BGSZKug/7CRo9AujaBvGbzPPCaLsuEItm
         +zuvVM5WoxNizXQWLAtpjmV8vFVNsbOAnlCGi7BNz2YOgy/p/ARH8RPjqTMZiecSd4EE
         pi3XOzqqfR1TNBWBPqxusoWIlq0l7TyOwv5+a3DdPH9PlwVxmjHgnpOpVX/f9jRDOECo
         ROdjWy4wubBWZgb1YAV7m9qUjLpPrfBCZDLFJWT8nYBmRdQOZNS5Qgg2x9bUhY2Ll+6j
         SOLJxhMP/A1B3zt63ti9TRySxExus5BI9HPFXO9Yj3+sCLpExWAj4kxiWgqn05095AgE
         QxmA==
X-Gm-Message-State: APuU4Z9P24Y+YrIGWOEJgSGMSPfHLelxzeBgfddnNn9cclZTTPlm9tak
	oYLPtHGV1ssndPioJzodC/tjBGEVI4tq4gsvPqbDd78GxCM3FwB+Po32yEhi0oC2BLA=
X-Gm-Gg: AZFdTZcz7QHSB4xOLLmBmC9jVDrxmmRGgaqh4HxJdfQgC+uFwDuJZLudEZCUr14SgYf
	1XgehRMdS1w3Z1fz40giQzINdeoF0+0JCIEdLDbb3KcPvrNaSkKuSqGJDxUycHnteDMs1Ta0jEP
	+6NugVgYFnA+uoKFt967mMBJtKuFICc63A2Bw22/Jal18zS42TL0TMlBo19Cv7BRFVPW0vMN0P9
	zQl6VmyT/p9YuKpzGQ92BOihLcwOHdHM9OMrJdN5Di9ENrEwv/sYXuaFhuvUpFijKCRKGt3iEFL
	WOG0XR/M0DKjKM1tJfbZ2Aoub7tEIKXunZlDmT4TIxz4YouXnaYZWnY0A36MQ/syyT+qNnPuvz5
	G6iMmCPgHm3mxnbXMSAPwd+BXm9zZxsP+jzSRt7ybeZ+plNTpX27+wgJilUwRiUUxx4Qtl+OztT
	dv9aUNxpSFdkrI4wTcdnAJbvEClFxmoewai+z+av7Iaf043QVNl1EbqvlaoGsH8rZwcZgjF5060
	rW7ZkP3TSVLJvR+F2y9sgKEpde0XCIgQ0WPgttBFmuaGLGz1Rq7vI41+4VXjbnJa33AKTnoG1lb
	W5+FoJ5KMB7N1IAO3NSRhBJpAKx27XjbyhoBR2OdBhU/97NGuQvypSqPxssk8sf/nkWaeX1gA1O
	fN/CQu4zNM+/lxG9z9ykvj5dnrVaHHX3F+Qfrv72x
X-Received: by 2002:a17:906:d54e:b0:c50:521f:13de with SMTP id a640c23a62f3a-c564b84208dmr119228566b.35.1797325137147;
        Tue, 15 Dec 2026 00:58:57 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ece1sm33637166b.37.2026.12.15.00.58.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:58:56 -0800 (PST)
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
Subject: [PATCH net-next 3/6] netxen_nic: inline P3 MMIO doorbell and status register accesses
Date: Tue, 15 Dec 2026 11:59:10 +0300
Message-ID: <20261215085913.21936-4-GermanAizek@yandex.ru>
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

On P3 adapters (such as NX3031), netxen_nic_io_read_2M() and
netxen_nic_io_write_2M() are trivial wrappers around readl()/writel(),
yet NXRDIO()/NXWRIO() dispatched through adapter->io_read/io_write
indirect function pointers on every TX doorbell, RX buffer post, status
consumer update, and IRQ rearm.

Convert NXRDIO() and NXWRIO() into static inline helpers that call
readl()/writel() directly for P3 while preserving the indirect fallback
for P2.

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
 .../net/ethernet/qlogic/netxen/netxen_nic.h   | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic.h b/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
index 3d36d23df0c6..121c6a41ebaf 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
@@ -1688,10 +1688,21 @@ int nx_fw_cmd_set_phy(struct netxen_adapter *adapter, u32 reg, u32 val);
 	(adapter->crb_read(adapter, off))
 #define NXWR32(adapter, off, val) \
 	(adapter->crb_write(adapter, off, val))
-#define NXRDIO(adapter, addr) \
-	(adapter->io_read(adapter, addr))
-#define NXWRIO(adapter, addr, val) \
-	(adapter->io_write(adapter, addr, val))
+static inline u32 NXRDIO(struct netxen_adapter *adapter, void __iomem *addr)
+{
+	if (likely(NX_IS_REVISION_P3(adapter->ahw.revision_id)))
+		return readl(addr);
+	return adapter->io_read(adapter, addr);
+}
+
+static inline void NXWRIO(struct netxen_adapter *adapter, void __iomem *addr,
+			  u32 val)
+{
+	if (likely(NX_IS_REVISION_P3(adapter->ahw.revision_id)))
+		writel(val, addr);
+	else
+		adapter->io_write(adapter, addr, val);
+}
 
 int netxen_pcie_sem_lock(struct netxen_adapter *, int, u32);
 void netxen_pcie_sem_unlock(struct netxen_adapter *, int);
-- 
2.55.0

