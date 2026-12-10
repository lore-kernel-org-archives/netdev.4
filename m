Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918188;
	b=mosgdNOfMbMO4rFcPjck0mqV6aDWLh46PM3Yf+1UhHoEvQguTCNZVScRQStcsxAuF9aH
	 j6UvtToGVFU/BYL+eJZo6irmJY5plRxGcEGfHpR6Cy1OfWr6b3oDz5ad84LlTIXAOyw9n
	 SxoPk/c14B+VViYs9QFptkiR7alslSTl3NJRfanR5g8tTIV2Up92J3MNDSyeXikbdm/id
	 OeF8VZyazi0tLtVUV9Dg5bzgdgeqkMPQonocdn7DuQ/j/FGIz2oO2LXRDx1R8yetLum78
	 Un+CxYd/PEqKgCjhuS6v1m8qor9HmxSBHf7qXg5qYcr5kjdgNJzEgPWNSJB1/cgnqaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vF39gk2JJ/piMMwOYVtZLMUQTHAXxcktdDU2pg7lF1w=;
	b=VyOHd9o6jxB+Mp2i8iTIkUUS/pfxbabsH4oA+Y50rcEBPNxmn2+K4ACwCyA4pwAHb70a
	 sG1zAdG5040qTCIu0f9a87w34YgAS53rKHuUHLr8ptWE4m79XVO5A2HSiZrJdOVsBHT3W
	 SkMCk4lNroh9DFujbnlD+thPfBEUDf7rm/6FSDoG02aZXyejZHCbkD0xrouZA3ICabSuj
	 Euofhq8rFvNSkxOCTcr0Z5UmThSAmYKkPzcxpWBZ0i4uFZGi+FuhWixGO+NSd1o/IEmWb
	 JBDQ92d2vbed8av+ptSWrASACl41dRvJtlJCCVLum16Yq7BRg0PK+ts+q0BGMpUMekA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XjQaC5Tm;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32453606A685
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 15:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32453606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XjQaC5Tm
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1606644f8f.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 07:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796918186; x=1797522986; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vF39gk2JJ/piMMwOYVtZLMUQTHAXxcktdDU2pg7lF1w=;
        b=XjQaC5TmsDIE/v2rvrhBUgx+YBWxJKEerTh2OLWo5ExbD37L+rPxK725V5RZ+kM0+X
         WiXa5qgcMUk2HZ5zhMTD92/WGpjZGTmEksWfC0o42L6y8SVZg1uWKRo14aNizMaQnHzP
         BkEAMLXB9zrTERxMouPXUd6GcYSI3Jhw8uRdrmnHjzI2y4hmCHeONAJDo8C66oAD19sX
         8aV3PlSVxVbMv7Wr8BbeHa84/CDFlxTyxDk5BHUV2Bqo9cW4rR5P8YdQXON2j5dTivm1
         kh9J/huj4ffwPifxIFPwSSCtZ52GIMXdwJx961zJjW07/FvOAPJJTWa+HTC7hqyaC3js
         YGwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918186; x=1797522986;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vF39gk2JJ/piMMwOYVtZLMUQTHAXxcktdDU2pg7lF1w=;
        b=1565J/idnYFnTl+cEmsPr+5m/E/lRo5VnK+TwKkUvScbkQGn+8zGtyYkkwp4FoActz
         6pSBkSCPHen0y/XsleOYcwDAMP3Isb5q+DHwj2jQxysm2s2c5rwFpEXFEmNGIo4FRRIs
         Bv0b9W7gFCljAjb0R6cWx20jWOkGWjDYPySdFT48qs3/I0Bp7DwAPWMQ7gTdYKKBNI2P
         YfQo6Rsgpo5nJAoBJjfhFD6fVYxuF5IR2kZSkz90bbPaPSuCKMTz9dRf2Gdm8AJ6j5dd
         dXH66bJHaKdOGxoxhFNxYcCs3ypKcZlYVl16ImY7DOgWl4oU34q6FkjXZf8g6cHr9hHN
         2XUA==
X-Forwarded-Encrypted: i=1; AL+hErEMyvf49Y2fpDef+9j7tjQhjK7IhI5rYRrZ2mqBcHmqiJRjZfURMtvG+SH3ebXgelqO4I/Ee40=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWxpvTfzyXgeclUZWzdwdxTl0Eb5E1HdqwlIxK8LdxP3V5jgp3
	XAEawe5buChYNVttHaPFnOe6sq149SfmHhE5BstCt2b5RDSE+xTBonzL
X-Gm-Gg: AZFdTZeZ/Wte6tpQoaKuhe5VmcXaDKZhc6JFbcSi8zZaak0t2UR97ch9S+XC3XVMWu5
	hb8huP21Deq6r2AFwMoZoLNn8ByJaBaXYH5f2v8zy1rtnRtSKo4zpLxooi7OTqmu3ULeogfeopE
	w8UgW+wyqYIMh1FdtlyP8WNgEUb1TmzAK8xVj4QGB9/djUlZCCPW8uA1qIbcJgGW2klZ2gmJVco
	D6v4reyBb4A5/bc6eJ5lZYMHadbl/uQsZR3MGnjB/Fx59G1qrPqkSTQ7P43dsxb8YWHKqquBODe
	6hRZVktOyHMFqyKx5ejcJmUNCSzTylfDuyE/ksE6fgqWaGvJ9ihvDfdTUih5wPSflz2cPYgZ76i
	rWGKLUOb5GrxMbAv32EEfV9m4547ZyGjvLeUvuuyN+FIBSy6bOfR3NTdRWxfqoPdDGjxv1sFI7C
	cy3QRoqqLlsV0z2kTrIG8N9T3v5/96GxeuQMZjk0Bq6QGqCcx27nioffmISlE3sIhH/e0BThwxp
	d4XGWmO1m6MswR3POtgS1Zev1Ql9jt+/8jDVU12DBIm3mE3q7OJl59SRt9T66yvtcgkJcz9Y1Pf
	gB/K/bDEJNSecyPieZk131RVc8TGFQD8iHMG/yY3vbYtAYbei9AdFiI8GcqF1CXdhilN1MON5lw
	wJfT3/IHYLvaYt9O83r62
X-Received: by 2002:a5d:5e08:0:b0:4a7:ed95:7c95 with SMTP id ffacd0b85a97d-4e04b2b844fmr12016170f8f.51.1796918186444;
        Thu, 10 Dec 2026 07:56:26 -0800 (PST)
Received: from pierpaolo-N552VW.station (net-93-148-99-174.cust.dsl.teletu.it. [93.148.99.174])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167be0598sm7979716f8f.3.2026.12.10.07.56.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:56:26 -0800 (PST)
From: Pierpaolo Iannelli <pierpaoloiannelli18@gmail.com>
To: Sunil Goutham <sgoutham@marvell.com>,
	Geetha sowjanya <gakula@marvell.com>,
	Ratheesh Kannoth <rkannoth@marvell.com>,
	Subbaraya Sundeep <sbhatta@marvell.com>,
	Bharat Bhushan <bbhushan2@marvell.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Cc: Suman Ghosh <sumang@marvell.com>,
	stable@vger.kernel.org
Subject: [PATCH net] octeontx2-pf: Do not add headroom to XSK buffers in the CN9K refill
Date: Thu, 10 Dec 2026 16:55:01 +0100
Message-Id: <20261210155502.270174-1-pierpaoloiannelli18@gmail.com>
X-Mailer: git-send-email 2.34.1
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

otx2_refill_pool_ptrs() pushes every buffer into the aura as
bufptr + OTX2_HEAD_ROOM, but for an xsk pool bufptr is the aligned chunk
address returned by otx2_xsk_pool_alloc_buf(), which is also xdp->data.
The zero-copy receive path ignores cqe->sg.seg_addr and uses xdp->data as
the start of the packet, so on CN9K every packet received after the first
refill is read 128 bytes before the address the hardware wrote to: the
program sees stale UMEM content at the front of the packet and data_end
cuts off the tail.

cn10k_refill_pool_ptrs() and otx2_rq_aura_pool_init() already skip the
headroom for xsk pools; do the same in otx2_refill_pool_ptrs().

Not tested on OcteonTX2 hardware: the offset was reproduced with a
userspace harness that runs the real refill functions from the tree
against a model of the NPA aura, 8/8 packets read at the wrong address on
CN9K before the fix and 0/8 after. The CN10K path is unchanged.

Fixes: efabce290151 ("octeontx2-pf: AF_XDP zero copy receive support")
Cc: stable@vger.kernel.org
Signed-off-by: Pierpaolo Iannelli <pierpaoloiannelli18@gmail.com>
---
 drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c
index 90af9b9..e0eca3e 100644
--- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c
+++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c
@@ -442,7 +442,9 @@ int otx2_refill_pool_ptrs(void *dev, struct otx2_cq_queue *cq)
 	while (cq->pool_ptrs) {
 		if (otx2_alloc_buffer(pfvf, cq, &bufptr))
 			break;
-		otx2_aura_freeptr(pfvf, cq->cq_idx, bufptr + OTX2_HEAD_ROOM);
+		otx2_aura_freeptr(pfvf, cq->cq_idx,
+				  cq->rbpool->xsk_pool ? bufptr :
+				  bufptr + OTX2_HEAD_ROOM);
 		cq->pool_ptrs--;
 	}
 
-- 
2.34.1

