Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457216;
	b=tme23HKOVlP55TDmc7SYUglj8NFhyXmZdbQjKiAcuYnNG+vdVSP1wOEgAwBFjYkdmpoT
	 8wbEf1n7MCuCVyVLqTrfT+Z+U8X5Xnk72U5M1X00BR1Tbo2YIVsPL3mZZ+CKKS7uXZgqn
	 fhB02mxfoBCilpPEsXDl8K45mkTBGoJEnYoYxvJ82yATOWal8fEwE01KoMwEv9W/+mXQT
	 gG7XAc8ujPPK32vtKNOqILflAZyfz8FoDlVL8LwzrgT+7rVf/UFN9B5fLGoMJU+2H9Gaw
	 IYbN69skCe5EXX1BHysy7ErqJNkzJ8bLLK46dSRa/v++J+pTd7bcNxpcFm7WUFvxe2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=sUurxLPe59vqCjRivSWMS+khW+VbrlBJZAvIGLesDc0=;
	b=ojdSOcN8aPsqnviCpNLRgmU8tzqRLBGsSKcerVvvm5S7kPaBMkKZVcibQq0zq36b+dSG
	 En5hscWbZKfUoaiV/SXOHP7La3DulAzhHO6ij7TBQOl3zVxs2iL9CQeLH9s8wF/JUg7x9
	 O+NP/kXmMpz6vhovwCayBg06kzm4gXtV+HGmh4iZW0EyVw9pQAIw8SYSWJtMZ/+gHTquH
	 mHR82wDqQ0I+iehUR8Erg/+LxfFUa//Iu4PLZV2pBVBPWfLHdSLIlSY+8TORHstCDUpdr
	 s1S386CFN/VvhhTMUOMDyRi+wNEfcUE01ARTfFiwQK/OfOJ2NkWywipiE+0IR4pHHPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NsTKkD0x;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D0A606A685
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 21:40:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11D0A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NsTKkD0x
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c516a574bffso20454666b.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:40:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797457213; x=1798062013; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sUurxLPe59vqCjRivSWMS+khW+VbrlBJZAvIGLesDc0=;
        b=NsTKkD0xatBsvQhPyYMiCVJs2uvopEg6InMn+XGjDQ3eVt8QKKIUFfBv9Jm+kogGL+
         5AvXHlKyy5r8Df++wqhBiriHIopuTVEMEAfA3h7QH1JxkWYah1SxUfP+O5HSujUWxrcl
         ofGOZbPvWtePO/W5SOSDeX7kACC0o3Q/kmgMJtbgrtWZwGQ0obSvQDT6wAWrPcpCKofH
         hHz8Pnt3UX/Ya9on6ISaP2dPR+WpbvAMVo/IVWwtZvDaq0DTxQ9F5FeBiYagvucxQ6hE
         NxoPYOkE8MtCA8fjtUcw7/czu4SQIjMGWFBpcbgMQzqBxEnptai4GLKsNgFvtRbOiksQ
         E+xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457213; x=1798062013;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sUurxLPe59vqCjRivSWMS+khW+VbrlBJZAvIGLesDc0=;
        b=BMn1nyk/xliip5qbTT5eLFWvbYywhp9BzqbHCGQdrNQJOX5nS5Lqe0vbsC4bQDYVi8
         RpYovrFM2wx9FyHFTmRr3T6Jww4DpjoUjyMEo+SAKDdy5i91AlYvf4rk0D4l2kzTCHRE
         a6MEwsP4oDfgvw+okndSHb9H9j9yXycFHzI6rS1wmes+KltXIIiGiU3OJgF5X1ovHMlv
         Ar6v4tAChc5V41Fz+LmZbLR5u4epBa2v1SX8IakXzy1y2sxdfiQAf7tACXamcYLHMv7f
         JfQZAjZ6Op8xBvkaTF48hcWVf4g+TJktvzSi16Qdd/aHxk57d6rkzY0Xy03n66m7lfw3
         Kn0g==
X-Gm-Message-State: AB4q+uEv+N1CDMrz8V84TUe3I0THiysxfIgluto0TsYDtE2SABWkBkME
	GYS8Zs4Sg5KzK1XzQUqu/QvRDRkYf8upyES0a3TPjzIsHMTuhEWyCbTKO1COOpbr
X-Gm-Gg: AZFdTZd1WRKra8x/2tFcj4NgVL3Bq2DFum423tLoU8/9Z3kgv0Phn0ZZ7UyCRzM81rT
	0MfdGF2YbEF51n8Rb6D8um10RA5VuTV+qUZiQAAObTCvrJ3P8+HMZYQnL/LSGHrLGkC+BrNGiQB
	ZMoAY5g8N+o07R1BmjPvjGuCXPWxXjBlDSvSso6ZmG9BHnj+S5kjE2q08c3ant6GkMQTibtO3oQ
	dsmFMHBfGZS3NW5HBHSxAa1naJj6x7FJ7uv1bkLWl73W6kHU3nyUktIKWe+A/B4sVP70g578Vxj
	tBprAK5evo+9P9kmldOe+UujsBaunv2AUWWc54X3w88RRvtlKrShBVoP6mAUPP1ooXs48Rw0sfR
	qfSuJDUr/Cjk18J40x0iT+94x/gzhV1LL+3iztTJ0Oa0tJ+yUf8eS8WKAKJUfBEKDq3VaDAWh2Y
	ziqcu7Sx+e0IBSJEtVeerxmIOmvBOHPiNcgRzqWDpxaiwDvfckvojzYLQwfiGd1zxNDja8ejptr
	K6KNd2CuTS80MUHxJEmCWSL3NuV7bbHCkqGarnmloXVjhgGh8OlryXlykGVD982B4hrPobOJm/u
	Xmx1opFov7MYUlGI3M5nz+Z58+WYibc0EYiVqufkuzrAxvorDw==
X-Received: by 2002:a17:907:608d:b0:c55:dfe7:45d5 with SMTP id a640c23a62f3a-c567517d445mr295769466b.41.1797457213300;
        Wed, 16 Dec 2026 13:40:13 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae302sm115115766b.6.2026.12.16.13.40.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:40:12 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rajashekar Hudumula <rajashekar.hudumula@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Russell King <linux@armlinux.org.uk>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH net-next v5 0/2] Add Broadcom BCMBCA SYSTEMPORT driver
Date: Wed, 16 Dec 2026 22:40:10 +0100
Message-ID: <20261216214012.273316-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This is a driver for the SYSTEMPORT Ethernet controller in BCM47622
(BCM6755 on ASUS RT-AX56U). UniMAC is like in bcmsysport, but the DMA
engine is different, so it is a new driver.

Tested on RT-AX56U: v4 on the WAN port with iperf3 TCP 940 Mbit/s both
directions. v5 on the LAN SYSTEMPORT (with my local switch patches):
iperf3 TCP with the router as endpoint, RX 909 / TX 620 Mbit/s, a 20 MB
HTTP download with the right sha256, ping up to 1500 bytes, max MTU,
10x link down/up and reboot with the interfaces up.

Changes since v4 (all from Sashiko):
- add a .shutdown callback, so the DMA is stopped before kexec
- open: stop the DMA before the rings are allocated, so a DMA that does
  not stop does not leak the new rings
- when the rings are leaked, orphan the TX skbs
- RX: enable the 2 byte pad after the RSB (RBUF_4B_ALGN), the IP header
  is now 4 byte aligned; RSB mode field is 2 bits
- do not set RXCHK_SKIP_FCS, UniMAC strips the FCS
- do not set the EEE/PM bits in TOPCTRL_PM_CNTL, no EEE support yet
- read-backs before the reset and flush delays with readl()
- probe: use the resource from devm_platform_get_and_ioremap_resource()

Changes since v3:
- stop: if the DMA does not stop, do not free the rings (leak them)
- stop: disable TX queue again after TX NAPI is off, stop it before
  register_netdev()
- RX: read RDMA_PINDEX with readl() for ordering, reset the descriptor
  status when the old buffer is reused
- UniMAC reset: do not keep an old SW_RESET bit, read back before the
  delay, same for the TOPCTRL flush
- stats: use u64_stats_t
- Kconfig: fix the name of the SYSTEMPORT driver in the help text
- all from Sashiko; add Conor's Ack on 1/2

Changes since v2:
- RX: do not drop frames with RSB byte 0x0e bit 0 set. It is not an
  error bit, v2 dropped all TCP frames (ping still worked)
- probe: stop the DMA left running by CFE after a network boot
- RX/TX NAPI: ack the interrupt before the last ring check (Sashiko)
- TX: fix tx_cons ordering with smp_store_release/load_acquire, drop
  too long skbs, try_stop on a full ring (Sashiko)
- lock UMAC_CMD read-modify-write (Sashiko)
- set max_mtu, RSB and frame must fit into one RX buffer
- name the IRQs <ifname>-rx/-tx
- binding: describe the interrupt router, drop the mdio node from the
  example, BCM6755 uses the BCM47622 compatible (Conor Dooley)

v4: https://lore.kernel.org/all/20261213104515.2030408-1-wafgo01@gmail.com/
v3: https://lore.kernel.org/all/20261209080642.24787-1-wafgo01@gmail.com/
v2: https://lore.kernel.org/all/20261206193516.136771-1-wafgo01@gmail.com/

Wadim Mueller (2):
  dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
  net: ethernet: broadcom: Add BCMBCA SYSTEMPORT driver

 .../net/brcm,bcm47622-systemport.yaml         |   75 +
 MAINTAINERS                                   |    7 +
 drivers/net/ethernet/broadcom/Kconfig         |   13 +
 drivers/net/ethernet/broadcom/Makefile        |    1 +
 .../net/ethernet/broadcom/bcmbca_sysport.c    | 1230 +++++++++++++++++
 5 files changed, 1326 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
 create mode 100644 drivers/net/ethernet/broadcom/bcmbca_sysport.c


base-commit: b7b7a42a794cd3db87b993dd6ae806271a039263
-- 
2.56.1

