Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795870193;
	b=BvIMwLcH7RtGPmSYfFsv5qyPJhH8d6RDBDaG+R0OJOcyYtJuzkh7D0WWTau18pI/vHK3
	 foY6GmtCcpo2LB3W5jYS0FOgMAXIgWMRj4OASSne4HpNO8b7hbrPoWLNDXIPcK3T/FMiS
	 n6HXjWLfohzm6KHJ+T7F8+uni6QakvVCtcV4m3OW/AwrU17EQAPP6vMGXI+u+mejtVKRp
	 ni99V4bRnDt/FucEtU2t8JZZCdEgIrg5WyR3KF9SeyNUo4h0jnf4ao0gI4b9P4P4CubZ5
	 4weuY4Ase/BDH5En/cmVfjvPrXAHVnoSVzdTIu++hduTsMgx2RTmh3k+xUqDGuXEKpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795870193;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=//e4faxpPoVriy9hb1Oeu/w8cfQflBmyIFklerkyTK8=;
	b=pdRXBMsNh/u5ULneBFKdqS9ri1cHBnPodwKMj5XwFtR9Y/6Aj/v4mx97wDycLs+aPUZ0
	 hSyNNErOc/KcX6p+6dij4O8+P3l6VAGKIbl3O2Qpor4BIcVz2toiG8ElGC/2lYMEzPoXE
	 BGZtgRpU4qgdlMiEVZ8+HNLM1KerRQEKybxmp2Bt+D5Mm/nCYZwbms1FtmxSl5nJio8IO
	 zBnxOfTp6KtwisEjN9eHRpzn5jV7EVnZjZC4I4AvT728FK0yPUYeOkAPDaS8WGTzexdqy
	 vqrtP534NRj03EF3Bj47UbMC0SkgbRCOuECLYDCTLzX04FeGk7JzpMhld8TfRtvXuEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FNNMuzFF;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7050606A31C
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 12:49:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7050606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FNNMuzFF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=//
	e4faxpPoVriy9hb1Oeu/w8cfQflBmyIFklerkyTK8=; b=FNNMuzFFd1TxjUkHEy
	rA7d4zwxOTqt+JDb2yTL+JuOCtl90UUNugoo/rrCd8lfHgU2+7mNVGk3tBc2ZP+I
	4YEA6jrtQlvfJB8nmx+ESkqLvkzarRYoGxW8Rt5C7PAB9M8Ngi6Ygd+Lb7J8wWuO
	SjtOpQqwXlourF/pHkhpBA+4I=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgDXv7KdzQprWaWYIg--.23001S2;
	Sat, 28 Nov 2026 20:48:31 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: rmody@marvell.com,
	GR-Linux-NIC-Dev@marvell.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	michael.chan@broadcom.com
Cc: netdev@vger.kernel.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] bnx2: Free temporary statistics on netdevice registration failure
Date: Sat, 28 Nov 2026 20:48:27 +0800
Message-Id: <20261128124827.1272924-1-haoxiang_li2024@163.com>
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
X-CM-TRANSID:QCgvCgDXv7KdzQprWaWYIg--.23001S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Gr13KFWrAFW8GF1kAw4Dtwb_yoWfGFgE9F
	1jvry8Jr45GFyayr1Fyr4av34v9Fyqqry8Wr1jqFZakw17Zr17uw4kZF15Xw1UWr48AF98
	Jr9xta4xZ3y5KjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRNCzuDUUUUU==
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7R-3ZmsKzZ+LgQAA3a

bnx2_init_board() allocates bp->temp_stats_blk. Free it
if register_netdev() fails after board initialization,
alongside the other board resources.

Fixes: 354fcd7774a0 ("bnx2: Save statistics during reset.")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/net/ethernet/broadcom/bnx2.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/broadcom/bnx2.c b/drivers/net/ethernet/broadcom/bnx2.c
index 39a62d5c1661..7c094f1b5664 100644
--- a/drivers/net/ethernet/broadcom/bnx2.c
+++ b/drivers/net/ethernet/broadcom/bnx2.c
@@ -8600,6 +8600,7 @@ bnx2_init_one(struct pci_dev *pdev, const struct pci_device_id *ent)
 	return 0;
 
 error:
+	kfree(bp->temp_stats_blk);
 	pci_iounmap(pdev, bp->regview);
 	pci_release_regions(pdev);
 	pci_disable_device(pdev);
-- 
2.25.1

