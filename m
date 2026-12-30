Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618833;
	b=WSYJr8AhSCnYtZkpIVBRTZEw2QYkePy7MzB/xMTtj/tOxoGN6b4RsiwP4e7pKeE40oil
	 AxDeyl4PqyBe9EU3yZHUgeew/jAXeGapW/nSYtNVDEtVsXZN7wosbeeoUotI1kkXsDX10
	 qHwDGbfv+izIZjlnKYOiFjrMmd9/Coykgz63jUVqOAmWwktCPoS/uXybppGg1BIbko1Nc
	 atPm+3ast3L8E2qXI9mdwsTINBuVjSSP6UAxzKqDTNmdHIhO++E1TpnJ0Vfvjc240lr4D
	 67D9jFupPno0koUZTKhlIl4YN/otmzw4K6vZZQ8IxIXqPdTcd+1dR5QeTMz9i5d/mNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kLL+0zFOwfVxQXuzRWHQzZESXv3VEhPBzPz7H2EQqxM=;
	b=WMxqWerTtuhVJj/xYTK7u12mCYvk5PQjSIcEZLE1W7GB/ydAlCIH53o4bNbzPgW/VOkJ
	 a8A5ImdgR8q8F1Dy3xaHzUP+4q1DDOLwC5EaCoGNusO98DRawaQv7yc2OsRdvnlCuVU7h
	 Yu+A3fwwUXouXQhvQuBUapAM68XkAG8lNYpSrlsISY3Aud5gXIp6Jy4+i3842ELk03wIR
	 vOGDr6yJ2i/PsACEiNrf+fMcUfdMSY//tmlNAKNj/OFFaNMxZi+muYJt4/UKyd5pPEb5u
	 HRXVTtRj35LkzEadj+po5ZKgY82/ItRGjBSQrKZ5NcclRcCRzK+iXBmoNsMGOmz+y0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jxRPkSWY;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E058606A335
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 08:20:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E058606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jxRPkSWY
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b9b6a8629eso1057067a91.2
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 00:20:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798618832; x=1799223632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kLL+0zFOwfVxQXuzRWHQzZESXv3VEhPBzPz7H2EQqxM=;
        b=jxRPkSWYrug1iDAvhuQ3c+mKaqU9VQtQp9mOuXRb2wapaayiihRcaoZ+LFI3bxpHb/
         6rnkpAcQhchE2O+Y8p+OVyRBO+gXqu3j+wehoogqZzrTfjsxKngkjM2Sn9g8evhT/lMh
         xkTcbXNO/fs6eyK0PM/ZXJZNFPpCoYqPEpx4DZH3BwU5zVFa5+mMI7tALbWxZSUpqCxL
         5fKLNT/HTZu2/j+c5Vv3BUZs+UGhZ248I7Fc7b6rH+WreONHeGwOhKzQKzMXqOup2O0t
         Gw6itMINkgsCr5y9SyGSugS8vU8yh6L0MrgUW5LgT+x9ak9vPJQNxjwW1AEp8XF6UDW9
         y5tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798618832; x=1799223632;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kLL+0zFOwfVxQXuzRWHQzZESXv3VEhPBzPz7H2EQqxM=;
        b=vaUQTgmvE/tG9XqkLgBOHIqbmo0c+5sLOGCAjjlfL0jl7tZLDHrv2lQvVLfju7Ap/6
         wx2Bh7gfY0JXBSrJZnDQECC1+0/vdrhGjF+/y0B39omq3vfncNRByqQXM05j1wvlUCBa
         9F2Ge+RzNRPsT3DnjLVLoX9v99rKHOoeYC/8ukT75dFUSgLKvTYeBYlGvw0GgY0f3Lhy
         TKwltfjJE2dnrqQSg0MW73U+8T8b4Wvf7cW30E+f0pFWWL2b1UkAYnGfoFDtyns4Ex5R
         geBoJUTscARke2prt36YEx9N6sB85r8mZXTx0A7a1Q4lJcHMXRojbyU3D/MTdB7NVF7u
         JiGg==
X-Forwarded-Encrypted: i=1; AL+hErFdr7T/Xag5Hgve9O1C5GAkc6m+kD5QOv82onV6t/zXTUdSTHx7uY1laVL7S+kTCdyhbszcAQw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFby/ApF01Ko0XFQDNOutuuUcVxtD7VxLe0gepBbCGxK6wQE5h7
	6Vm5+oHVVwJB4RCduhreYCJHvqCQsY/zi7Aw4eWdS/+k5Fi47uEjCtVC
X-Gm-Gg: AZFdTZd+eWqqTZJ9slQL1hNdCw6kS3vOJDdqHybzA7pSK3+V+qpmovwB7njkRQSX0q4
	euFdvGs1O8AS1Vcd2lQ57eQ9qg306rHTQf9TYtEmkkcR4iW1D5mZJ+vGKfguqXtIVKtQ4qv+aS9
	xu0xVVQRQl70vGFNtwpQPAZzQXGA57T1e1bZ9VrGhAdOVUKtWqbzCJNJTfvl7md8xTbltHRjT/f
	p7TPGkSnWkLFA6cORnOE8H1uEChDgy9sutfjOzoeRvc/261BF7tUhVqulEoJerfiX4wXt2h80lD
	v+ohGcqJlfQPvXm9RyKwtgM0ZaBiccdGonvD+wBBM5N+Sz44D3ouqTboPZP/wEZQdQwaD1lBY45
	HODy0j1PfxKQsFESkHP3TqC2n0UwdBoCfvmsKjtf/Dr3OmTumasfT6frDxqS7GDNQBv/x/jqL3f
	OzYn5n6m8CuwudCsJhLZRM7SCSrF4lnmaEye8lcFMLNdeYl8j/F2VN3sIc5/iBt0aQov/YaBxh6
	nEbVC6QNzIlFgXUA0oL3WIWUUOFf4NNNIAsL2HbDc0LTNtiatd0Zv+g9CtA+WYZ402NSNM+HGAP
	ZKS3242uPt/L/0hkXBjGpMIemlny4jUx/WefX3S2VGs8ToRA/e/c5y4CKswX1Q==
X-Received: by 2002:a17:90b:1b0e:b0:3bb:c9da:5225 with SMTP id 98e67ed59e1d1-3bbc9da546cmr33244933a91.5.1798618832239;
        Wed, 30 Dec 2026 00:20:32 -0800 (PST)
Received: from gmail.com ([36.112.189.216])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc95d30c93sm14948904a91.12.2026.12.30.00.20.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 00:20:31 -0800 (PST)
From: Ziyu Zhang <ziyuzhang201@gmail.com>
To: Potnuri Bharat Teja <bharat@chelsio.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Divy Le Ray <divy@chelsio.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	baijiaju1990@gmail.com,
	Ziyu Zhang <ziyuzhang201@gmail.com>
Subject: [PATCH net] cxgb3: Avoid RTNL deadlock in cxgb_down()
Date: Wed, 30 Dec 2026 16:19:47 +0800
Message-Id: <20261230081947.83439-1-ziyuzhang201@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

cxgb_close() holds rtnl_lock() and calls cxgb_down(adapter, 0), which
invokes flush_workqueue(cxgb3_wq) to wait for ext_intr_handler_task.
However, fatal_error_handler_task runs on the same global single-thread
workqueue cxgb3_wq and acquires rtnl_lock() in fatal_error_task(). If a
fatal error is queued on cxgb3_wq while cxgb_close() holds rtnl_lock(),
both deadlock:

  cxgb_close()                       fatal_error_task() [on cxgb3_wq]
  ------------                       --------------------------------
  [holds rtnl_lock]
  cxgb_down(adapter, 0)
    flush_workqueue(cxgb3_wq)        rtnl_lock() <-- blocks

Because t3_intr_disable() and free_irq_resources() have already stopped
new interrupts before this point, replace flush_workqueue(cxgb3_wq) in
cxgb_down() with cancel_work_sync() on ext_intr_handler_task and the
doorbell tasks (db_full_task, db_empty_task, db_drop_task), none of
which acquire rtnl_lock().

To ensure fatal_error_handler_task cannot outlive the adapter during
PCI removal, cancel it synchronously in remove_one() after
unregister_netdev() drops rtnl_lock() and before freeing SGE resources
and the adapter. The remaining cxgb3_wq items are already cancelled
individually (qresume_task in t3_sge_stop() and adap_check_task in
__cxgb_close()).

Fixes: 20d3fc11505a ("cxgb3: reset the adapter on fatal error")
Signed-off-by: Ziyu Zhang <ziyuzhang201@gmail.com>
---
 drivers/net/ethernet/chelsio/cxgb3/cxgb3_main.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/chelsio/cxgb3/cxgb3_main.c b/drivers/net/ethernet/chelsio/cxgb3/cxgb3_main.c
index 3bee82bc0680..e6774b6eb5ed 100644
--- a/drivers/net/ethernet/chelsio/cxgb3/cxgb3_main.c
+++ b/drivers/net/ethernet/chelsio/cxgb3/cxgb3_main.c
@@ -1328,8 +1328,12 @@ static void cxgb_down(struct adapter *adapter, int on_wq)
 	free_irq_resources(adapter);
 	quiesce_rx(adapter);
 	t3_sge_stop(adapter);
-	if (!on_wq)
-		flush_workqueue(cxgb3_wq);/* wait for external IRQ handler */
+	if (!on_wq) {
+		cancel_work_sync(&adapter->ext_intr_handler_task);
+		cancel_work_sync(&adapter->db_full_task);
+		cancel_work_sync(&adapter->db_empty_task);
+		cancel_work_sync(&adapter->db_drop_task);
+	}
 }
 
 static void schedule_chk_task(struct adapter *adap)
@@ -3425,6 +3429,7 @@ static void remove_one(struct pci_dev *pdev)
 		    if (test_bit(i, &adapter->registered_device_map))
 			unregister_netdev(adapter->port[i]);
 
+		cancel_work_sync(&adapter->fatal_error_handler_task);
 		t3_stop_sge_timers(adapter);
 		t3_free_sge_resources(adapter);
 		cxgb_disable_msi(adapter);
-- 
2.34.1

