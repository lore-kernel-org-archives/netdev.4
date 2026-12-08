Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731537;
	b=WPxK9ITEvF6rA2Oz4lnzj2pN294YVufDhjP75zAxx/pughG72WBDYdrXcDlYqdmd/5j7
	 SmJx16xtnxH4m4hUVCTDK6M8LC5beZ2MHZ/xvXOpX2oi3kAZoCgu6uGakKwDE+yFVKwe1
	 NxNy1AZRy/1Z9Hp9rDcCINY6U2YP2SJLXS9NBExwarH2zgltOr+jVyvepRdpVT8p/3NY1
	 EIIewjNYwN8CgQGoG6Yur4veyIEaJEYhCC1nOE7MtDVFY7sUyWoqSZmiUIabdY2NMRXoS
	 NZ3PihJKfhQYp4hJi7woayi9cPbCN9yV+g1N+gr6z3RiBNx/A/V1QWebQxUPH2zv9ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731537;
	h=DMARC-Filter:DKIM-Signature:From:Subject:Received:X-Lms-Return-Path:
	 Content-Transfer-Encoding:Date:Message-Id:Mime-Version:X-Mailer:
	 Content-Type:To:Cc:X-Original-From;
	bh=whBPuzUem1TI2uKfYnMRqFMJcUkWMpI281P5eC62XfQ=;
	b=iGONlYEZno8ypAE5d6H0ltYGwxNRK8W4bTVfWKJ2WysI9UPI1shIJKhvvKgDNVN7pnDC
	 9wS4K/BSlsd/uvDSGfRwwoy7L6b3kwAtS+FD4My/iQdJ7aaQPoziQJG1aWS1xIvCt43Lm
	 DWPQTFQVBFRbDa98m2EJ1qtAJHyVr4dKqz2wEYhSQndcBLPuA/TRdwoJ6TbEEB7CuW4/1
	 R9tQ3oR7R/ru+Zr+YmkuB4NRZKK+3ptRflXkp+SORrNY8dgxvrTjlnhHEpxs7I1nB2nLc
	 waoTdGGj31b+jkjrWkA1NK94GU9C09xa93ATLhJh0vvyKYLWyxwF2oj/3Qc/xa1Y7Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yunsilicon.com;
	spf=pass smtp.mailfrom=yunsilicon.com;
	dkim=pass header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b="bND/F4vz";
	arc=none smtp.remote-ip=209.127.231.44
Received: from va-2-44.ptr.blmpb.com (va-2-44.ptr.blmpb.com [209.127.231.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ADC0606A33E
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 12:05:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ADC0606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=bND/F4vz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2403070942; d=yunsilicon.com; t=1796731533; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=whBPuzUem1TI2uKfYnMRqFMJcUkWMpI281P5eC62XfQ=;
 b=bND/F4vzETjCJpNVEVOAauyu5YUIz+JSahvF2tll4yd88yzJT9Bc5nnHbHXTaGIoaQkv04
 T35vBT8iEPHFTKzc2Yn3/ayrjxPWgqqlU6TKRZXTNO2b4lqQSrb7atOztNdkgx+kLgmpoy
 t0kAeXEpSyYPdDfyUk3hTylLrhQR2pfaESjqCI5gadm7ZM0KVoF8NlbdU4GFNiR0+9ruV1
 cRE/JWRu8beXe2Mc5YK1+Sc4ROneeD+pzn04veBvyde3C8qcLVQpAYWANM/OpoJtxMR5hL
 EhXd/HeQocQohuUAfcqy0c9ZHO429L8rfOTXRDJHrR6Df/hKfVZB69vXQJVXRA==
From: "Xin Tian" <tianx@yunsilicon.com>
Subject: [PATCH v3 00/11] net/xsc: add the Yunsilicon XSC ethernet driver
Received: from DESKTOP-TGBQGEC.localdomain ([180.152.18.210]) by smtp.feishu.cn with ESMTPS; Tue, 08 Dec 2026 20:05:30 +0800
X-Lms-Return-Path: <lba+26b17f28b+e589b5+vger.kernel.org+tianx@yunsilicon.com>
Content-Transfer-Encoding: 7bit
Date: Tue, 08 Dec 2026 20:05:30 +0800
Message-Id: <20261208120454.692010-1-tianx@yunsilicon.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.25.1
Content-Type: text/plain; charset=UTF-8
To: "Andrew Lunn" <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, 
	"Eric Dumazet" <edumazet@google.com>, "Jakub Kicinski" <kuba@kernel.org>, 
	"Paolo Abeni" <pabeni@redhat.com>, "Leon Romanovsky" <leon@kernel.org>, 
	"Junxian Huang" <huangjunxian6@hisilicon.com>
Cc: <weihg@yunsilicon.com>, <netdev@vger.kernel.org>, 
	<kerneljasonxing@gmail.com>
X-Original-From: Xin Tian <tianx@yunsilicon.com>

This series adds a minimal ethernet-only driver for the Yunsilicon XSC
converged network adapter (PCI vendor 0x1f67).

The driver is split into two modules that share the xsc prefix and talk
over the auxiliary bus:

  1. xsc_pci (CONFIG_YUNSILICON_XSC_PCI) - the PCI core driver.  Owns the
     PCI function, the command queue, the event queues, MSI-X and the
     CQ/QP resource pools, and publishes one auxiliary device per PF.
     Patches 01-06.

  2. xsc_eth (CONFIG_YUNSILICON_XSC_ETH) - the ethernet driver.  Binds to
     the auxiliary device, registers the netdev, brings up a single TX/RX
     queue pair with NAPI and page_pool, and tracks the link state from
     the port events.  Patches 07-11.

The series deliberately omits RDMA, statistics, offloads (TSO/checksum),
RSS and the configuration interfaces (ethtool, module parameters,
ndo_change_mtu), and supports only the compressed-BAR PF form of the
hardware.  These will follow once the base driver is accepted.

Changes since v2:
- Leave one command-ring slot free so a full ring is not read as empty,
  and stop bus-master DMA before freeing the command rings (P03)
- Pin QUERY_HCA_CAP below V3 so the firmware fills the MSI-X fields (P04)
- Leak the EQ ring on a CREATE_EQ timeout rather than free pages the
  device may still DMA into (P05)
- On DESTROY_CQ failure still drop the reference and wait for in-flight
  handlers before returning (P06)
- Clamp every ring so it never outruns its completion queue, and skip the
  WQ/page_pool free on open rollback if DESTROY_QP failed (P08)
- Subtract the raweth QP base when programming the ENABLE_NIC_HCA rqn_base
  (P08)
- Serialise open/close and the link event handler with a state lock (P09)
- Fix the TX stop/wake race (maybe_stop/completed_wake with BQL), and size
  the poll budget to a quarter of the ring (P10)
- Build the RX skb over the whole page so truesize matches what the page
  pool hands out, and skip the refill under netpoll (P11)

Xin Tian (11):
  net/xsc: add Yunsilicon XSC ethernet PCI driver skeleton
  net/xsc: add doorbell and cmdq MMIO accessors
  net/xsc: add the command queue
  net/xsc: query HCA capabilities and reset function resources
  net/xsc: add event queues and MSI-X
  net/xsc: add CQ and QP helpers
  net/xsc: add the ethernet netdev
  net/xsc: add the single TX/RX channel
  net/xsc: report link state changes
  net/xsc: add the transmit path
  net/xsc: add the receive path

 MAINTAINERS                                   |    7 +
 drivers/net/ethernet/Kconfig                  |    1 +
 drivers/net/ethernet/Makefile                 |    1 +
 drivers/net/ethernet/yunsilicon/Kconfig       |   27 +
 drivers/net/ethernet/yunsilicon/Makefile      |    9 +
 .../ethernet/yunsilicon/xsc/common/xsc_cmd.h  |  562 ++++++++
 .../ethernet/yunsilicon/xsc/common/xsc_core.h |  309 +++++
 .../ethernet/yunsilicon/xsc/common/xsc_reg.h  |   23 +
 .../net/ethernet/yunsilicon/xsc/net/Kconfig   |   17 +
 .../net/ethernet/yunsilicon/xsc/net/Makefile  |    9 +
 .../net/ethernet/yunsilicon/xsc/net/main.c    | 1209 +++++++++++++++++
 .../net/ethernet/yunsilicon/xsc/net/xsc_eth.h |   34 +
 .../yunsilicon/xsc/net/xsc_eth_common.h       |  113 ++
 .../ethernet/yunsilicon/xsc/net/xsc_eth_rx.c  |  212 +++
 .../ethernet/yunsilicon/xsc/net/xsc_eth_tx.c  |  101 ++
 .../yunsilicon/xsc/net/xsc_eth_txrx.c         |   99 ++
 .../yunsilicon/xsc/net/xsc_eth_txrx.h         |   36 +
 .../ethernet/yunsilicon/xsc/net/xsc_eth_wq.c  |   80 ++
 .../ethernet/yunsilicon/xsc/net/xsc_eth_wq.h  |  150 ++
 .../ethernet/yunsilicon/xsc/net/xsc_queue.h   |  103 ++
 .../net/ethernet/yunsilicon/xsc/pci/Kconfig   |   17 +
 .../net/ethernet/yunsilicon/xsc/pci/Makefile  |    9 +
 .../net/ethernet/yunsilicon/xsc/pci/adev.c    |  129 ++
 .../net/ethernet/yunsilicon/xsc/pci/adev.h    |   14 +
 .../net/ethernet/yunsilicon/xsc/pci/alloc.c   |  207 +++
 .../net/ethernet/yunsilicon/xsc/pci/alloc.h   |   18 +
 drivers/net/ethernet/yunsilicon/xsc/pci/cmd.c |  723 ++++++++++
 drivers/net/ethernet/yunsilicon/xsc/pci/cmd.h |   85 ++
 drivers/net/ethernet/yunsilicon/xsc/pci/cq.c  |  130 ++
 drivers/net/ethernet/yunsilicon/xsc/pci/cq.h  |   13 +
 .../ethernet/yunsilicon/xsc/pci/doorbell.c    |  134 ++
 drivers/net/ethernet/yunsilicon/xsc/pci/eq.c  |  314 +++++
 drivers/net/ethernet/yunsilicon/xsc/pci/eq.h  |   38 +
 .../net/ethernet/yunsilicon/xsc/pci/main.c    |  258 ++++
 .../net/ethernet/yunsilicon/xsc/pci/pci_irq.c |  346 +++++
 .../net/ethernet/yunsilicon/xsc/pci/pci_irq.h |   16 +
 drivers/net/ethernet/yunsilicon/xsc/pci/qp.c  |  181 +++
 drivers/net/ethernet/yunsilicon/xsc/pci/qp.h  |   14 +
 .../net/ethernet/yunsilicon/xsc/pci/vport.c   |   38 +
 39 files changed, 5786 insertions(+)
 create mode 100644 drivers/net/ethernet/yunsilicon/Kconfig
 create mode 100644 drivers/net/ethernet/yunsilicon/Makefile
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/common/xsc_cmd.h
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/common/xsc_reg.h
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/net/Kconfig
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/net/Makefile
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/net/main.c
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth.h
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_common.h
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_rx.c
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_tx.c
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_txrx.c
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_txrx.h
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_wq.c
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_wq.h
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/net/xsc_queue.h
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/pci/Kconfig
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/pci/Makefile
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/pci/adev.c
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/pci/adev.h
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/pci/alloc.c
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/pci/alloc.h
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/pci/cmd.c
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/pci/cmd.h
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/pci/cq.c
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/pci/cq.h
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/pci/doorbell.c
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/pci/eq.c
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/pci/eq.h
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/pci/main.c
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/pci/pci_irq.c
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/pci/pci_irq.h
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/pci/qp.c
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/pci/qp.h
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/pci/vport.c

-- 
2.43.0
