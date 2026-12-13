Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201772;
	b=CR5p5q34UfrCsIWG8zn7Oma4J+fVykLMPlGFgJ20m3qTg5SA/CZR6xatTT2S49gYxmb7
	 JTRfvo2GkGC19S3k3gp5UatQEMieWWOh4A7Ckwkb+WYj6tv32uqdqUF3jBAyh/NiwlfmC
	 9tteYT0pSD1IMGp+SirwAKgevCpME7ajXeKqFLrzs6P5WchxKoVgIyWRZSqWQMlaJdasl
	 6Bj3jtPakw7aCBsaxtZXgIeXx60v+Vm5O6dCqMLJh38vaXSRbJYKGQVLOutNBGBxZUncj
	 zLjBdJRCE1dDdcSsaa/ntbciJpQHQ8Ru3OuTn2N5jVdBoERBDfiHbPQ2iBDjne0fHag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yGGCTQx15uDEtz7DDtK6PECL/9Llrxmnetm13VipjcU=;
	b=AkiiCn1ODiY52KY+dkpqwl51tYlVSn6sBnyMaaHZJwVkvO3jHsvIZJr1cVjsQdXhUBGt
	 /SDPrheiXZiEgUInKU7ITD3KK1TJVowZoZ1/lKVSuK0OsdNYmLuLed7UeaF+ICuLDf9f1
	 6Dnz2+WMy2+wbO/gK4TvYhUS+bxtiqNDHV+NgKlAVqaJNNyl+d71gZmr7cFlMPeAJ4+Zf
	 tKf0VqFbkyM3G4Fq2+lQnurweC7zRPBqGH3yO0n0AMssatqGOc5uv3wo/HzepiJQinTM0
	 nZmrV7qr5bieS3SES8qA1upoyzSfLbyx9wftI8o21ViMVsgMWYsXRPgTw/2pqYbTLLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N4FIbqXo;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88DF1606A32F
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 22:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88DF1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N4FIbqXo
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso415761eec.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 14:42:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797201772; x=1797806572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yGGCTQx15uDEtz7DDtK6PECL/9Llrxmnetm13VipjcU=;
        b=N4FIbqXoR9JZf7o7/qn/NQLi29u2iz492I/TOp3sCSv1Zfa4xsNugYZ+qLu9Esq8h1
         QESDqzp9v5D6pQhaECHVcAPiWp0gEfqFFmHznefqyOdq3pO26EmZT1avZ8+aCYMXuCth
         TNSPSxPaaYbLE8s5HWpT5hCXszauiTj3sNTtR8CacNol5CkrbC1IEIVe5GXt3myuvXIQ
         BTq0F1fxfWTk66sIqI4ErNgE1GRmsJiiP/dXXQ1zHRyZBI5M5xYUTdxrYoNqTm5Z0lWD
         uyRNB4LlZlv/CgHJrB2DMA4E7xnfVCuaMgybL2ZBAuwvEoJrWcLe8RrERMxcgugFwC1R
         ybcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797201772; x=1797806572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yGGCTQx15uDEtz7DDtK6PECL/9Llrxmnetm13VipjcU=;
        b=n60029PUDcmf0mdJkz0z7RIy/Sg+Pq/4BjBgwtUHAVXSIgUzgLVDeRX6WBRCUyirHn
         akorO/81gmBz10jqA34RaOh92PeaGxTQHilVljCsc3tYz0wt04ourEWGo+3zujMyCxmA
         KuQY0QaYpsdULMPDVkxKp2AWba0f/EQu+SRkhr3weQnK2igrLMXKz1J3Ts+EjVPqQKzb
         oFLOr0SXcMMPtxXly3RMHdX8kvAD1l88QtNzJl8r2zN6beOkAqRwrO7lmsspL055q3Z7
         9bSGW2xnjvRPge9LvyIRyvyeqPQXXV/MwMUU+gnLnyyGFcvuVXPwOST2LRggU9k0OcdR
         zdfQ==
X-Forwarded-Encrypted: i=1; AL+hErHEthdlX3IJ1IxFfkbbA1IZVkip/mnep/1ZDH+GPxTUUec4ll7Duc7ATZBUh8pQi5RTZhQ1u8Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzFzHXhb5IPejFhY7DKaeNLrqwIBhHHlN2FTmkbMGYBna07bV6
	KAwfvsHj41eQCUIu7sY34v1qBPWtMvBiA4FiDR61qFF72NmYpJjDOPBN
X-Gm-Gg: AZFdTZcs3x/VwvGshzBk9AULcc1AXQ36RX86bTEo4OlvzyeYPVLt6EsDbI1MdEuVoOa
	nsfwp/bVMtSH1K+HsMxC6lqGANaM1cZL8pMXZvAN1JPGDWmT5EGWGeHQOGxi6NJXmkVFjEITbJW
	BE9B+NyFg2zQfCXmPZghluIlM8mIQmN5oO4Wl4JkJ3QA0/87OfyVgIIPONC7nvVGCDZi3cNWwmn
	pZSQ1DX5qZHBVHz8gAS/jatFCKKGtFGwXaLIfTtgCil2r10kW2PHng9dRdbBnU+ZmeRUITPVNuH
	3iWKbEJHzxo3JK/HwgFw5EqLOzEDgDLjQCci54bFlQz5Gik7pO9mjn0/WHtNfWaNKmFE1cI9oUt
	eFnj0t1cul0V+2+0egwpWOzxAgqKZG/WnUUsPlqtmW9PXBxMF/lBUFcGgA755rC8j42QioNLww5
	lBhEtOSFczo86/IBJW/hADNNtG25IB/MpWDgdW9rTz8PNYK1q0VCpkRhfiq8vBX2MzXgr6oNHHh
	Ox7hzFqLBRgq34Mh00PVK+CpXWUuAxSHXKSfwIkMgpt4I3EWKMRfVSYSGXuXsMrSqrNFefaqUAn
	Eg2XXOhElaM6AR3eGOomzdzqi0xPGkkjBiud7tQ=
X-Received: by 2002:a05:7300:2215:b0:376:6aea:ab with SMTP id 5a478bee46e88-389fc803b01mr5855557eec.3.1797201771506;
        Sun, 13 Dec 2026 14:42:51 -0800 (PST)
Received: from kq.cs.ucr.edu (kq.cs.ucr.edu. [169.235.27.223])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm32700268eec.15.2026.12.13.14.42.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:42:51 -0800 (PST)
From: Zhengchuan Liang <zcliangcn@gmail.com>
To: "David S . Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhengchuan Liang <zcliangcn@gmail.com>
Subject: [PATCH net-next] net: stop exposing device base address to userspace
Date: Sun, 13 Dec 2026 14:42:42 -0800
Message-Id: <20261213224242.1492582-1-zcliangcn@gmail.com>
X-Mailer: git-send-email 2.25.1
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

net_device::base_addr is a legacy field for device I/O addresses. Some
drivers still use it internally, but many MMIO drivers store a kernel
virtual address in it.

Unprivileged RTM_GETLINK requests expose the complete value through
IFLA_MAP, while SIOCGIFMAP exposes its low 16 bits. The generic code
cannot distinguish an I/O address from a kernel pointer.

Preserve the UAPI layouts and drivers' internal values, but report
base_addr as zero through both read paths. Leave the other map fields and
SIOCSIFMAP unchanged.

The issue was discovered using an LLM.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Zhengchuan Liang <zcliangcn@gmail.com>
---
 net/core/dev_ioctl.c | 5 +++--
 net/core/rtnetlink.c | 2 +-
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/net/core/dev_ioctl.c b/net/core/dev_ioctl.c
index f6029f60c1dc..64b36cef22a8 100644
--- a/net/core/dev_ioctl.c
+++ b/net/core/dev_ioctl.c
@@ -88,12 +88,13 @@ static int dev_getifmap(struct net_device *dev, struct ifreq *ifr)
 {
 	struct ifmap *ifmap = &ifr->ifr_map;
 
+	/* Do not expose base_addr because drivers may store a kernel pointer. */
 	if (in_compat_syscall()) {
 		struct compat_ifmap *cifmap = (struct compat_ifmap *)ifmap;
 
 		cifmap->mem_start = dev->mem_start;
 		cifmap->mem_end   = dev->mem_end;
-		cifmap->base_addr = dev->base_addr;
+		cifmap->base_addr = 0;
 		cifmap->irq       = dev->irq;
 		cifmap->dma       = dev->dma;
 		cifmap->port      = dev->if_port;
@@ -103,7 +104,7 @@ static int dev_getifmap(struct net_device *dev, struct ifreq *ifr)
 
 	ifmap->mem_start  = dev->mem_start;
 	ifmap->mem_end    = dev->mem_end;
-	ifmap->base_addr  = dev->base_addr;
+	ifmap->base_addr  = 0;
 	ifmap->irq        = dev->irq;
 	ifmap->dma        = dev->dma;
 	ifmap->port       = dev->if_port;
diff --git a/net/core/rtnetlink.c b/net/core/rtnetlink.c
index c32612840ad3..9ce85498763f 100644
--- a/net/core/rtnetlink.c
+++ b/net/core/rtnetlink.c
@@ -1764,10 +1764,10 @@ static int rtnl_fill_link_ifmap(struct sk_buff *skb,
 {
 	struct rtnl_link_ifmap map;
 
+	/* Do not expose base_addr because drivers may store a kernel pointer. */
 	memset(&map, 0, sizeof(map));
 	map.mem_start = READ_ONCE(dev->mem_start);
 	map.mem_end   = READ_ONCE(dev->mem_end);
-	map.base_addr = READ_ONCE(dev->base_addr);
 	map.irq       = READ_ONCE(dev->irq);
 	map.dma       = READ_ONCE(dev->dma);
 	map.port      = READ_ONCE(dev->if_port);

base-commit: a53bed0517b24acc34c90244e81c675f9afa6056
-- 
2.34.1

