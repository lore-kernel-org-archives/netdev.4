Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796754263;
	b=eeEoIITTOIqLIAg87f9tIa8v9N7tWLhs7ZALmyZmgSDpHesg8zaewjhcURDgfsSpQRZV
	 vQtJdcUNh1Sibe7+gwSGfuQHify2LCD+DGxPbr8/o26Lb2GLsuEfS+djZW0XWWJWXOwqu
	 dTAWymDEgOUlrWD6E+ufS1L45wnNwv/gY578OAdcePeoN8ji1qv9NZcndQbS1pRUDDoM7
	 r3C+WX++mFOiI/nKCBhveMyUXUlQjX/KGD5+o0+n34xlzr7zn//hcURz1Juv/6MRtJnVl
	 O9y7xcZ0/CXyhB7Xq9UTbn72j1laBslYr6dGv5eniMb48sHHqbMQviBT0Z9G2XZ+dWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=6GGJ7QMWHUtUh8PmF9FVmckqyUUXzAGZjKR+whg7WWc=;
	b=qKhbOy86hwa+LlIu+SsPfFv/sgKFjKcn9+GgCym2QbCWo8OHx44gRry2ehguqx8mPNbx
	 mkk9c60a9D2t8F4f+niUID6BvpUx1+3M2KD09BuNSsOO95luE/Iy1cRDcgq58362uCulV
	 C878fTO2FO2k1t3nxV8tg3h4IXo2zhKSHbqmSvJ4WJuintZvj1mpHE2n6tkbgOsxde3IV
	 xyeSOgR+ikIyA1K/f1VueM+1/AHSDP1RHt/3V6vseAH8ye6OpB+CoN2i0QiJylvkgzRcf
	 ljCR3mcmUWiOOe73nBhngSlgwTPXvytSaYga8B/2G68+/IK4SdSMmoL4iO+uWRaGKCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hqdMJe/G";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC054606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 18:24:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC054606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hqdMJe/G
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so60267a12.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 10:24:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796754261; cv=none;
        d=google.com; s=arc-20260327;
        b=W36KyrgNWSb1Rs1+pjrkhPuAe1v+tnQlcpwjSNtPu3LHznMhVFIQAg4G7zN/yXGQYw
         RuRTTvf7nqvF/LFL/rFqvvPHQNItZ2F3VnaHkRYKcd7Reel+5mMRiygDxPUXNDDpkTZR
         Asy4UJ/BSfhoCmKaTp0EdRNT2F2qZjCVUPD9TFN/bpJsA9ZfVWdSyYgFUJ+Y/FFCB0nk
         yLAwjSv/uYOcxE+2g9sTLLXgr6KIN+3Myt+zEwJS1Fpr0Jw1PjIxuIAvgoFXw6TVV/Ru
         jkMsMWdwsnqBtTQQI8P2X7zdJ/7lLa8Obwmui6GfIG+HpBKoY6N8qfhkQuxcX5OmcAPL
         GQ0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=6GGJ7QMWHUtUh8PmF9FVmckqyUUXzAGZjKR+whg7WWc=;
        fh=E4Y0khzEY2d5r5klJbVdBSGA25dLhGRNDHJJHCorlts=;
        b=bOFQkyP0vv4hgf7nRM0NQfaF1NjD1Oa+3sTTTzl1UlWq0nsiTsXgTRjL0wyc0ykIwF
         pIoYbYdEOAWlv+qUOLphlHspnGYmkhXhZhzAnmgQkktXKEaNjCiSi38NWEP1SsdV7KZN
         9gxXynbrsAo7E46JyhAegzyQdaumxxo7eRhGPUhvKdURrC58D93CP84XtzNvq2m3kLCL
         jKCs+ETosSwka1GmCHme7FaacfP/vPRoLs9tcj1l8O5ocAOlKsI/pd0B93KzuZF9FisR
         /Fw1i5EuJ+J+fM/7vbOFCQUJZ+B5FaVpKDJo+OGVOCDWRSJ/7R+PE3tkIBooxEyMpJHL
         dfWQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796754261; x=1797359061; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6GGJ7QMWHUtUh8PmF9FVmckqyUUXzAGZjKR+whg7WWc=;
        b=hqdMJe/GSupfbOywZxIBigup/Qpu+bIO5jmpkKQoI3kUggYZUnqMNrAs4fef6ih1zQ
         48Lzm/bK1AEE3OdBcNyjYd51M7+Wea6f1KS8r6VGdQcJLOe9dHSXO9ARDw/Qn+OLo/lf
         RNBwn67/LCai0A0+c0c2bdKxrRmtixWv5OVwwCG4L3Dq3nA2p3iOUwcbBnStb6YZchsP
         McP48or83CG4ZPQ2FOpRaluCziJdZ+3PJnA53Q288UEEEiWon9XaEwLLWyBJRIRhw64O
         PVSP78tB0Njw15eqZR0HlltHDXAeB2MQh5spofRTyriOBAOI271oac/MV/cFcl2BGBV8
         i11g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754261; x=1797359061;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6GGJ7QMWHUtUh8PmF9FVmckqyUUXzAGZjKR+whg7WWc=;
        b=hT8CgODRLS8GTSjvQNrSRkuo6ekkih9XvIm5AqSPpsSIXPxQH06xuGRucq0gqXEyo2
         istuOKmSwwoapaK61IlM2CvOs69FBDQ3+Q5Mzw9i1ECmopeitLotochavFjaUnlWXLIW
         xZM2MylmTxqSkCpHenjac2ZYG266pHsjeTtV4HUhyDdpvSoU3kLuixN5q1ZQjMEHiBTW
         sXNHYsBVe/RpTbxeY7ZJRXxkbLNM7xzXf2isdn+qgTTAF4YwGGpTlkywxk1aLV1G7s7f
         hWQjjcksV/gJSiHDyIJ5CtTutDTiERv37iCu1Y7tq40JMrK+MD6ZPWUqP84jtHxP58oR
         Yu2g==
X-Forwarded-Encrypted: i=1; AL+hErFqaMCBf8CDMzQzYMpEKEhoZtYP6ZTEOtENOVZb3+1weEVANu1EaAF6oCeQSuCcxHbCVdG8WKE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGT6ScVRfqUKOCLlxBVA+n2bsjOBDkA79S7Qzg9rWnRnO+TQpSu
	+hrNAC9jnMZ4VxHAZp9r58gvg0qmgtPY4TxwNk7tdffp3TWWzqPuVzFN0egQS8o2J9w5/QzqTbI
	ya2cgqqN+9OKfvdjWWKhqAIAOlzJ6hszvhd5z1stqZg==
X-Gm-Gg: AZFdTZeYDgc2e6xnYGJizOaml3z3u/iUmM7ISBcCcQdCRzI5+zvYZ00rMfpJsJMSzda
	NS0egqPBlg37fHnTNQHzeOW6F4nBjSVgVpCoSaKUBPpS4VoXs3/rt5Lz0xsmrKZ+aHVz9hl0vUu
	ePWcEvNk5kEmfmut6ChKOD/3bormo4PMWhEpudZ0gDmMB3uNpbED0aMb5+WeBEuwmRIwUOFeST6
	twfd1djO9/xBhl6U58KNAVfD5T4tTBG1LCruCe21RzxhXZRkTC37gmOD8jTaov6dQsvnwZ5WFPn
	ivOEzeTY6AQYAWvaxch4MainLjvUUMvkmlLDlh7fJkdCdNi8y09eOUeHFyTvdXHIqHYhSybA7mn
	zHDTZrJ9Jkp255KVHfoj2nxiid/mKvbn0agt4jOjWD0eKyDlMJNBw/X3IGRxjiZvc8FEc8SjTNG
	J88kFFlJB3vai4gmpZGQILvJOLf7QJ2/8K3lp3ptOTNbWQTNAn
X-Received: by 2002:a05:6402:4501:b0:6b3:baae:fd29 with SMTP id
 4fb4d7f45d1cf-6bcc1837ac9mr9805897a12.23.1796754261017; Tue, 08 Dec 2026
 10:24:21 -0800 (PST)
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
Date: Tue, 8 Dec 2026 21:24:44 +0300
X-Gm-Features: Aa3M54rkbLnXtSi5bwnaHXrpMXGR22d0zGV3xEKsBwWN7A2zr7qbHA9sudfotyM
Message-ID: <CAMnMt5YZ+rDvHhauREUT-TtjqssoRseFkevngTii==Sr57Vvcw@mail.gmail.com>
Subject: [PATCH 3/6] netxen_nic: inline P3 MMIO doorbell and status register accesses
To: Manish Chopra <manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>, 
	"GR-Linux-NIC-Dev@marvell.com" <GR-Linux-NIC-Dev@marvell.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From 56517ff1e06f989ebe0bdf1e42ac73069fc08db1 Mon Sep 17 00:00:00 2001
From: Herman Semenoff <GermanAizek@yandex.ru>
Date: Tue, 8 Dec 2026 19:07:31 +0300
Subject: [PATCH 3/6] netxen_nic: inline P3 MMIO doorbell and status register
 accesses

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

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
b/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
index 3d36d23df0c6..121c6a41ebaf 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
@@ -1688,10 +1688,21 @@ int nx_fw_cmd_set_phy(struct netxen_adapter
*adapter, u32 reg, u32 val);
  (adapter->crb_read(adapter, off))
 #define NXWR32(adapter, off, val) \
  (adapter->crb_write(adapter, off, val))
-#define NXRDIO(adapter, addr) \
- (adapter->io_read(adapter, addr))
-#define NXWRIO(adapter, addr, val) \
- (adapter->io_write(adapter, addr, val))
+static inline u32 NXRDIO(struct netxen_adapter *adapter, void __iomem *addr)
+{
+ if (likely(NX_IS_REVISION_P3(adapter->ahw.revision_id)))
+ return readl(addr);
+ return adapter->io_read(adapter, addr);
+}
+
+static inline void NXWRIO(struct netxen_adapter *adapter, void __iomem *addr,
+  u32 val)
+{
+ if (likely(NX_IS_REVISION_P3(adapter->ahw.revision_id)))
+ writel(val, addr);
+ else
+ adapter->io_write(adapter, addr, val);
+}

 int netxen_pcie_sem_lock(struct netxen_adapter *, int, u32);
 void netxen_pcie_sem_unlock(struct netxen_adapter *, int);
-- 
2.55.0
