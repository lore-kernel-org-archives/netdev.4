Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653990;
	b=yk2VdiP+4EFZrJ3unepDRKI1hDYuiclAU7POgX+LXmh8qzyua6/Uosv0/zEbOKKCETWm
	 etnE7J+L2HoMq1myYZz/mtOa6NDlTxKe8QciewTmKMXT832lX5OLOk3ftV4IH1gymzfGY
	 q+U/S9eBqp/2BJpxURHQaqhSSVV8+sivhxOyQoxp3VrU93AEQ5jC6dxKeVKFBNRNFbEww
	 AFje4szLEa+rof6UynEQjpdvEqyLwj18iQRWkc8dklyEaPtTkIm3+EVfyGHq2pWhACEwd
	 +hh7lsAHNM3EQCeReiwAd2LURUOfWWCLhCArHYKYo46vN84J+XYc1cDWA2nrYeA+eMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=sEX+6K07K46n42qF9U6a2kF2KwTOBoWeajeQOgSwesI=;
	b=V+XTMDIhl73EyVlbsbFvAy7tbD5U9bab3236PVQISdNzAKZaS9iK3GzWzqaKDBlo4oXD
	 6ecdCqc6wTj/ADGN2TNrZ2l6KvgPlS72xrbF1cbuxdPIKWiyfBE0ESCRO+SF2WMjuPlqF
	 ofSMV0+YEMiZfnL3/KRSup5ZX2fN9T/zOaoQgrFKV0poQYmoGQmbsFvmPVgt/VEWNEVfj
	 XBXjAcnV/1x1Bn2x42p5QUUcS/XxF3MCYjijAwWVrVUEaTeA86eWxqSrBkNLoHH0B2jKs
	 IC1aCLDIZZaFN5UWkWBLBljdPwmfCsT9Bx04An45tZauYfFtIxJ0hoN93dv6R3WVuwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="TYc/tVj9";
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75950606A691
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 18:06:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75950606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TYc/tVj9
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f32050e72so744081585a.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 10:06:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798653989; x=1799258789; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sEX+6K07K46n42qF9U6a2kF2KwTOBoWeajeQOgSwesI=;
        b=TYc/tVj93k1uFi50xuVUcGM4d6HqW7olnwuDXBh37bHbgWpHHhjgU6HIjgtc1YJGEw
         UbZmiQTP46B6658pJOrkxhhznRm1xgfyUrab+8w2mDPahqBVZblOXLtINlQyjjXS/ij0
         YcBb3mD4/x2eAMIOdrmr98FsJquqFjaKVgg0wWWj3Hyo6uQ81dDLgKnHHRXR0HKNaZTk
         RPZ+Z0GP5xEFioQHvAURqo07Z9RdT9QyTwqaHLsuCouyTpaP+aNFl5KpttyacBeHuxB1
         B7utOzQBBaVa3u35SU7j+4dTQD24ekpKn/tBO1x1P1pgYlAEI5qDUxPBcFte4T/bjWb6
         BWsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798653989; x=1799258789;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sEX+6K07K46n42qF9U6a2kF2KwTOBoWeajeQOgSwesI=;
        b=2Qt0eSBUnb8f7UqzKVrNjLgWd1BNRFZfXmVs1Z0fNt/qZ4zPJaSPAemBcPihuqCGqJ
         2ew+Y7GuqTAIkUQw8PUyfR8EthK5eqfK6fQ1SIyJFzaFMMVNyT03D++sfj1SfVt1esvR
         L1BCh0RRHtirErcytaReJfWo1OXPYd6m9ljLwHv6nfl36WRQKsT3BUeZnj4Z4Cz2A6ai
         F6gOzDTyTG05zAPONdBJ0O8QWm8FhGEeR66YwIX6uQAD3Vf0EkIzZATjMntjvEnksiqz
         QILL/yB4UiStcHlQ3leIugO0oE0/22P5wVrNC5I3Li/hVg+kXZiOfJCpZhkyu4qJr+BN
         NgzQ==
X-Gm-Message-State: AB4q+uH+YokhGni0yeLi5xtilSHTXQPuSOepBO1xrw2QV8hMJtjjaot8
	D4Cl4u1U0UglhlfDGXCBy5UMix0AlueQM1z3dow2BENYLC0nXJ+KOL/KxyBGCNKqDm3P6XZvvsM
	k84Zc4o907A==
X-Received: from qkhm10.prod.google.com ([2002:a05:620a:220a:b0:953:5f8b:3403])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:a28d:b0:94c:b660:d28f
 with SMTP id af79cd13be357-9562b554921mr3418809085a.18.1798653989097; Wed, 30
 Dec 2026 10:06:29 -0800 (PST)
Date: Wed, 30 Dec 2026 18:06:17 +0000
In-Reply-To: <20261230180619.3046891-1-jmoroni@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261230180619.3046891-1-jmoroni@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261230180619.3046891-2-jmoroni@google.com>
Subject: [PATCH iwl-net 1/3] ice: Set DMA max segment size and segment boundary
From: Jacob Moroni <jmoroni@google.com>
To: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com, 
	przemyslaw.kitszel@intel.com, jacob.e.keller@intel.com
Cc: netdev@vger.kernel.org, linux-rdma@vger.kernel.org, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, jgg@ziepe.ca, leon@kernel.org, 
	tatyana.e.nikolova@intel.com, emil.s.tantilov@intel.com, 
	aleksander.lobakin@intel.com, maciej.fijalkowski@intel.com, 
	jay.bhat@intel.com, joshua.a.hay@intel.com, madhu.chittim@intel.com, 
	david.m.ertman@intel.com, brianvv@google.com, decot@google.com, 
	Jacob Moroni <jmoroni@google.com>
Content-Type: text/plain; charset="UTF-8"

The PCI core sets a default 64K max DMA segment size and 4G segment
boundary for every device. irdma shares this PCI device with ice and
maps user memory SG lists against it. Currently, irdma sets the max
segment size to UINT_MAX when it registers the IB device, while ice
may already be doing DMA, and leaves the segment boundary at the 4G
default even though it does not require it.

The issue is that behind a translating IOMMU, iommu_dma_map_sg() pads
segments so that none of them crosses a 4G aligned address. With
segments of almost 4G, the padded length may not fit in the 32 bit SG
length, in which case the mapping fails with -EINVAL.

As a result, RDMA MR registration can fail if the memory has large
physically contiguous ranges, such as adjacent 1G hugetlb pages. When
the padding does fit, it leaves a gap in the IOVA range, so
ib_umem_is_contiguous() returns false and the MR uses PBLEs when it
would otherwise not need any.

Fix this by setting the max segment size to UINT_MAX and the segment
boundary mask to ULONG_MAX in ice_probe(), before any DMA can start.
This avoids changing dma_parms while ice is already active, and allows
the existing dma_set_max_seg_size() call to be removed from irdma once
all of the parent LAN drivers set it.

ice does not map SG lists, so the segment boundary mask only applies
to it when a buffer is bounced through swiotlb or with some arch
specific IOMMUs.

This was identified by inspecting the other irdma parent drivers after
encountering the -EINVAL MR registration failure on idpf. Compile
tested only (W=1); not runtime tested on ice hardware. AI was used
to assist with auditing the LAN DMA paths and drafting this commit
message.

Fixes: f9f5301e7e2d ("ice: Register auxiliary device to provide RDMA")
Signed-off-by: Jacob Moroni <jmoroni@google.com>
---
 drivers/net/ethernet/intel/ice/ice_main.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
index 01f535abf897..7612b553955b 100644
--- a/drivers/net/ethernet/intel/ice/ice_main.c
+++ b/drivers/net/ethernet/intel/ice/ice_main.c
@@ -5178,6 +5178,9 @@ ice_probe(struct pci_dev *pdev, const struct pci_device_id __always_unused *ent)
 		return err;
 	}
 
+	dma_set_max_seg_size(dev, UINT_MAX);
+	dma_set_seg_boundary(dev, ULONG_MAX);
+
 	pci_set_master(pdev);
 	pf->pdev = pdev;
 	pci_set_drvdata(pdev, pf);
-- 
2.98.0.rc2.307.g244b56dba8-goog

