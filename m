Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380566;
	b=b82okwgwVn6MoYULN65SMTO4enFUqPJdfUOTBEpL00QC7wAXzP59kamE3Wjuiem7XAN6
	 eJrtN/uYLZwKMaPU/qbP0uTuzz4/nEgGMhVG1KFekM5UZ/IZF1KurSVEvbLANNCdDi/J+
	 Hs592kZc/h2gcV/jwZalvY4iuSz5MlkM5U7raFXjngda9InQc/w8pARMCmtDvsayvNF+9
	 Fzgl7zW1k1lXDLCDNXKtPE3Nki15dmbx9Dxj4Xk41ICLa9LRlW/0rkciDwvfu6qApzTUa
	 hozfhmss0fUm5+MEZn47awrX7DaflPrkqZyyoNNyxp0h5i/3oh9aF40AZvTauvI9OTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380566;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=70M3fNhdBpHYuTqlasAGydFD2guhNJ8oTORdK6aUEaM=;
	b=J2Yyy0DXdnk8yTveyocRME1uhgHYLu/UcN/WSJBeFMAepiiqHcvSvTkk/6KdXdI2aL1n
	 a5UNdbwuR/juUcpCD6zqKu9/AWgEFbTzzxzVpBSi5FfNqnUvqKnCeIVlslQRRUEHb4Wse
	 BLDwFBmjBrNLB9ET6RBV7HgShfLV9jb2gpCh5fR7UUx2yGrVC+dXKf4nl0zlXytR0kd4Q
	 Zha+kRMF5zYSPhUEQotznM7Ki7GJHMzoUPuR9JpZUWs/sOch9+nrfADfXSIPv6pDHwzNQ
	 03kCkgWwWSZYTgh4g8ZfzsHWpW/KAw8pTQuBYfXz/NAcEIe69+jk738GXcdb+PvA47g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ONfj0Xok;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54EBE606A685
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 10:36:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54EBE606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ONfj0Xok
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=70
	M3fNhdBpHYuTqlasAGydFD2guhNJ8oTORdK6aUEaM=; b=ONfj0XokyvGI7hT+UR
	p0K+0YM/8qqT6JQbA46baLGJHll4qP3Oo1GVckodv8SrFtxL+Nwvq123x/0mDNSJ
	8TOBc1EKmm85Icvktf6em64A3G8iHfEQqiQJSP9dNFtGbCNIfEAV6iGKvSBlM3Y1
	fY4cgTsAwteR1TIiZNPkP/uhE=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgCHJyYklxJrq4fgJw--.16288S2;
	Fri, 04 Dec 2026 18:34:14 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	arend.vanspriel@broadcom.com,
	aleksandr.loktionov@intel.com,
	shaojijie@huawei.com,
	jacob.e.keller@intel.com,
	rdunlap@infradead.org,
	yiconghui@gmail.com,
	fuwh1120@163.com,
	u.kleine-koenig@baylibre.com,
	Tristram.Ha@micrel.com
Cc: netdev@vger.kernel.org
Subject: [PATCH net-next] net: ksz884x: skip buffer cleanup for unallocated descriptor rings
Date: Fri,  4 Dec 2026 18:34:11 +0800
Message-Id: <20261204103411.1695198-1-fuwh1120@163.com>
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
X-CM-TRANSID:PigvCgCHJyYklxJrq4fgJw--.16288S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7GFW5Ar4fWr15JF13Ar4xWFg_yoWkKrb_u3
	409r1rG3yUCr4F9r18tr4YyrWS9w1kXrZ3ursIqFyfJF9rCF93Ka4kXFWxWryxWrsrAFZ3
	Grnava43A348tjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUUGQ6PUUUUU==
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7gZO7WsSlyaBPwAA39

ksz_alloc_mem() sets the RX and TX descriptor counts before
allocating the descriptor rings. If allocation fails, pcidev_init()
calls ksz_free_mem() to clean up both rings. ksz_free_buffers()
uses the descriptor count to walk the ring, which can cause a NULL
pointer dereference when the software ring was never allocated.

Skip buffer cleanup when desc_info->ring is NULL.

Found it by self-developed static analysis tool and compile-
test passed.

Fixes: 8ca86fd83eae ("net: Micrel KSZ8841/2 PCI Ethernet driver")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/net/ethernet/micrel/ksz884x.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/micrel/ksz884x.c b/drivers/net/ethernet/micrel/ksz884x.c
index 773fdd215a15..7d55c4a1ce2e 100644
--- a/drivers/net/ethernet/micrel/ksz884x.c
+++ b/drivers/net/ethernet/micrel/ksz884x.c
@@ -4204,6 +4204,9 @@ static void ksz_free_buffers(struct dev_info *adapter,
 	struct ksz_dma_buf *dma_buf;
 	struct ksz_desc *desc = desc_info->ring;
 
+	if (!desc)
+		return;
+
 	for (i = 0; i < desc_info->alloc; i++) {
 		dma_buf = DMA_BUFFER(desc);
 		if (dma_buf->skb)
-- 
2.25.1

