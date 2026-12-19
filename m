Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797648220;
	b=QcG9QRA71N9T7w5WxNOuXu5o/njEGM2nUu3a+DAODpK7+ktChAz7+pWwB8W7ZpweKD4n
	 ajYJR1t7eHF8iKjhC9QDigGMndaNI9J0cUq6EPLduZA2Te1k9xMxIuz3s+bpj0ztSo/YR
	 IMfgjSUqShOAom7/MuuIOHoYGFB2Ty5cmiaTqawN+YpLKa84WPq7q1MLRoRhLuJ3UxRpb
	 Xd56jXkqGKZCuhtYfwAUElGm4Mq8FwCjtX/aWO1X2lnZXGjl7IoaSNiK0JJZwUhoZeXCu
	 UHvc+eBzJzxG1pOKk9GtJVb49KUyKd250RDnGkR0E9YC/2FqngRVbRouhPXvtsWdEAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797648220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Tc5h64kX7FQBDkZEbK4vI5twiepV9YUWLEgCRxw0Iwo=;
	b=D/fOrbN5LyQ7JvAeuW9rocYqCEnni3jVz2zVXjnfkLT75wPI/fOTxE8YhpgEO3CwPLL3
	 SxRuyOAnp+Iu0A5k5bzwnKAE5ZwC+89jvoPPnpMA9xRWwuA7bwkdD1j3prw271/UdjD3I
	 ebJGviX5lFVx0YBwUJN5fTah5hUlYqMxBqG25q7yC/JEWGzj0n2/NYT8ejswoWZMjL7wE
	 Sz/NbiZX0pa2815UI/0v14pZqBjuX2Jj9vmFF02+/PRR4BT9S5wW+uM+eHHfqUgUdy7fi
	 qZmpa1GW/TX8UZmfF5XCZMWm+Mg7Zz6vddyLXfnyIYT0uRvWFkn9nMUJJhkUBPxq6iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nhoq9nPm;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE34D606A32E
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 02:43:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE34D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nhoq9nPm
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b439e37813so1502446a91.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 18:43:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797648219; x=1798253019; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tc5h64kX7FQBDkZEbK4vI5twiepV9YUWLEgCRxw0Iwo=;
        b=nhoq9nPmWz51Cx9lxRvwlRW4FrvSr6u78Zjx9VJQbyS5sCujWWf0C4mqBhvKTLDXb0
         8XazGn4CQpyRl/N6rITaffNTZEtBT25UK5J/vf4Ql4o/agmXlIerxxCyw+UZ/hVWdnZc
         4Ud2KZPA4WOMd8th3V3VbeFmzI3GuqucnUFE7xFSzy1lDgsS/7Bu0kML/fHufujBe0j2
         jYKytTwlG/YXAaevfrJt6GS6BPYkJPoEFLsx2XlSGLwAsuI4PF9jOz+Ei1HhhvBWSwD8
         8KV/AbKQkq6Fvl5PSaPFyX7MqcysQmusiS4tMYDC7sRL+FtKaDL0kL2jD3esnyNFp1JQ
         ksKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797648219; x=1798253019;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tc5h64kX7FQBDkZEbK4vI5twiepV9YUWLEgCRxw0Iwo=;
        b=S9nS8JwO5WA53WE1lVeNOSxzaCgFzp/YmmynIhI/LJg/saWSZSRJytmHenpvMYfkTw
         4OyxugI2AOi8iu/euBk5ZNJwzHNz4JUidyP/ks2N03OpF93x4tDIBsqqzotKuCmbKGmb
         g1wc0OX3z802L4S16RpVCyPd7y1cOAdXLwA6vr2d5p/VB17NjaZLgCEiuP6TBd+t0PPv
         bqBBzzxD00L94hW1xA4nBNCgQ3j3iCaUJU/akk4pPi+HQgXoBc61H5vHyJgrNCQTfHoD
         U396886f3ktXFtmjavePR/nEdWeRYQXYCFROVZ7eKLSZo4gM2NTmSAJTnXbMpSelQySM
         BMzg==
X-Forwarded-Encrypted: i=1; AL+hErE6Eis77DLEqCshbtlka4/bZXcz9gzr+jBKWR3jT1kRHpDkUU2EUqIo1nqjCSt9/sM3AVAlLLw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGySxCaE7eFC7PZ4y6CBr25HKXhanEO7B1pIJKq4zimtxoHQYqq
	wYykqkG36diTpXaWWnitgcGnXjnoA7eqZ9pwsJDokciDEry7lEZmSnHCwxcbf1+dlGs=
X-Gm-Gg: AZFdTZfNf/aN7tZ6mN1xB3XB6S9YcDAtwqFjrF4Ne3wzVnsoYy3VP4fEMgGq0Lns82A
	5DIfVj7y7UiEwveQBVpbYy222Y1XcULIB36W4P5oDZtqUQEkug5dxYerb7iDg1vkdc2pRT8HtXq
	/zvi6QbFIlDpe31Ikk1SsYq9Ps2Yw14aVDV2b8lsKRHj63HgJNXQYzWG4UYg9nNsEZT9qZZMgos
	ckp5KeAkRcrQemCwprM0kzxmn/o4EHT5BmiHxezv2NU0lg130fAGHU0S6r/RDZHkkG8FVcLx6pT
	bJMIEXoG1+hFhOZL8rR6urkzmz9ThSfN1f6y8lnJEknpJVwyEG665As6A0UKLPgRin8DywIxvxq
	E+JN4Nw9fOiBuh23p+7xM1TS5GrHPPv2yUWvRlseWdTvssEmNo1A0HT5FFEJc3Um0ygr+FpwHm3
	3oWX9Inl7cnOaeX18nvrsKPPJBzJARk78Y/DPD/IMF47jSUU4FOIln2Jx/QFYjOQBrbA24+8Xwp
	ZPDpL/LgsvmlRLcP/t6CtR0E53MAHiru96mmmenD8Fip+wZVaHdjtWxhmDCwFb8OXScp89z6t33
	g8VJ6kGXIrzk3wbNRZg7pKFdSCUVljcNz9P1b0YVfG1MzBrOOZUWexPiMBqzZTudHCKWcYFu7W+
	AFW+pBpf6SpjEpQ==
X-Received: by 2002:a17:90b:1d09:b0:3b4:ac3:8af2 with SMTP id 98e67ed59e1d1-3b9b405b58amr363124a91.27.1797648219007;
        Fri, 18 Dec 2026 18:43:39 -0800 (PST)
Received: from dell.vpn.host.chaitin.net (n058152046078.netvigator.com. [58.152.46.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264330sm152366b3a.32.2026.12.18.18.43.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:43:38 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net v2] igc: move MSI fallback into __igc_open() and clear tx_buffer_info
Date: Sat, 19 Dec 2026 10:43:31 +0800
Message-ID: <20261219024331.2242918-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

When igc_request_msix() fails in igc_request_irq(), the driver frees the
Tx and Rx rings, falls back to MSI interrupts, and calls
igc_setup_all_tx_resources() and igc_setup_all_rx_resources() without
checking their return values. If ring reallocation fails (for example,
dma_alloc_coherent() returns NULL), igc_setup_tx_resources() also leaves
tx_ring->tx_buffer_info dangling after vfree(), and __igc_open() proceeds
or unwinds into err_req_irq, freeing the rings again and causing a
double vfree(), NULL pointer dereference, and vmalloc out-of-bounds
write in igc_clean_tx_ring():

  BUG: KASAN: vmalloc-out-of-bounds in igc_clean_tx_ring
  Call Trace:
   __asan_memset
   igc_clean_tx_ring
   igc_free_tx_resources

Move the MSI-X to MSI fallback from igc_request_irq() into __igc_open()
so ring allocation and teardown remain in the same function and reuse its
existing unwind paths, and clear tx_ring->tx_buffer_info after vfree()
in igc_setup_tx_resources() to match igc_setup_rx_resources().

Fixes: 13b5b7fd6a4a ("igc: Add support for Tx/Rx rings")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Move MSI-X to MSI fallback from igc_request_irq() into __igc_open() and
  drop the extra NULL checks in igc_free_tx_resources() and
  igc_free_rx_resources(), per Tony Nguyen's review.
- Keep clearing tx_ring->tx_buffer_info on error in
  igc_setup_tx_resources().
- Testing: compile-tested with W=1 (0 warnings, 0 errors) and verified in an
  x86_64 KASAN QEMU guest via fault injection on
  igc_setup_{tx,rx}_resources() plus normal setup/free round-trips (10/10
  iterations clean; no physical I225/I226 hardware available).
- v1: https://lore.kernel.org/netdev/20261206031215.2280320-1-0xbeac@gmail.com/
 drivers/net/ethernet/intel/igc/igc_main.c | 47 +++++++++++++++--------
 1 file changed, 30 insertions(+), 17 deletions(-)

diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/ethernet/intel/igc/igc_main.c
index 1fb5f3c..2dffc61 100644
--- a/drivers/net/ethernet/intel/igc/igc_main.c
+++ b/drivers/net/ethernet/intel/igc/igc_main.c
@@ -384,6 +384,7 @@ int igc_setup_tx_resources(struct igc_ring *tx_ring)
 
 err:
 	vfree(tx_ring->tx_buffer_info);
+	tx_ring->tx_buffer_info = NULL;
 	netdev_err(ndev, "Unable to allocate memory for Tx descriptor ring\n");
 	return -ENOMEM;
 }
@@ -6138,22 +6139,8 @@ static int igc_request_irq(struct igc_adapter *adapter)
 	struct pci_dev *pdev = adapter->pdev;
 	int err = 0;
 
-	if (adapter->flags & IGC_FLAG_HAS_MSIX) {
-		err = igc_request_msix(adapter);
-		if (!err)
-			goto request_done;
-		/* fall back to MSI */
-		igc_free_all_tx_resources(adapter);
-		igc_free_all_rx_resources(adapter);
-
-		igc_clear_interrupt_scheme(adapter);
-		err = igc_init_interrupt_scheme(adapter, false);
-		if (err)
-			goto request_done;
-		igc_setup_all_tx_resources(adapter);
-		igc_setup_all_rx_resources(adapter);
-		igc_configure(adapter);
-	}
+	if (adapter->flags & IGC_FLAG_HAS_MSIX)
+		return igc_request_msix(adapter);
 
 	igc_assign_vector(adapter->q_vector[0], 0);
 
@@ -6227,6 +6214,28 @@ static int __igc_open(struct net_device *netdev, bool resuming)
 	igc_configure(adapter);
 
 	err = igc_request_irq(adapter);
+	if (err && (adapter->flags & IGC_FLAG_HAS_MSIX)) {
+		/* fall back to MSI */
+		igc_free_all_rx_resources(adapter);
+		igc_free_all_tx_resources(adapter);
+
+		igc_clear_interrupt_scheme(adapter);
+		err = igc_init_interrupt_scheme(adapter, false);
+		if (err)
+			goto err_hw_ctrl;
+
+		err = igc_setup_all_tx_resources(adapter);
+		if (err)
+			goto err_hw_ctrl;
+
+		err = igc_setup_all_rx_resources(adapter);
+		if (err)
+			goto err_setup_rx_fallback;
+
+		igc_configure(adapter);
+
+		err = igc_request_irq(adapter);
+	}
 	if (err)
 		goto err_req_irq;
 
@@ -6254,9 +6263,13 @@ static int __igc_open(struct net_device *netdev, bool resuming)
 	return IGC_SUCCESS;
 
 err_req_irq:
+	igc_free_all_rx_resources(adapter);
+err_setup_rx_fallback:
+	igc_free_all_tx_resources(adapter);
+err_hw_ctrl:
 	igc_release_hw_control(adapter);
 	igc_power_down_phy_copper_base(&adapter->hw);
-	igc_free_all_rx_resources(adapter);
+	goto err_setup_tx;
 err_setup_rx:
 	igc_free_all_tx_resources(adapter);
 err_setup_tx:
-- 
2.53.0

