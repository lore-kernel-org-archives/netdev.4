Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400140;
	b=YN/gtxmtAWSGzXNeSqy/Bd71m9pbKjxMl1rQeLb2csO4rZ9Qwp5ba+OClaPZ3tD2xOpw
	 S8rwMb51siRgm8YLDHf16KVv4LUQ67NOr1G366OnDFoFxmdSZAZA1pJB9fMnfP/4nhAW4
	 6CgWRTIBEpjjdvsirajEePvAUdCkZewoiTZUQXyyMzoNCm+lcsEMkjlYT6sVr9E6SvM6S
	 HEOsmEBprbNFm9RwhiOSSBMnnihUwjw5xWDxiYNw2v4q9mlC2OXKSGROXoFdWQ9bk4Nt8
	 sBWH92lW6sgFCgAayynrK+sOb8KXv1zGCEGexejiqTB1sGk//gOE4rDu1C4ed3wNcIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400140;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=YbBF5E+uGa5LJmQDPU6AiVa8ZYod+9qB22bpAusacD8=;
	b=hfkjFRl6e3XlrbMjfjRwvow2L0DEBPY4Ih4tAI8bEHPbb9gSSokpKSSBgod8rcQM8ZEs
	 uZ9pB9pSJqQ23/yK4i26SxXazvmnIH52EK3u4EstaDg/vR/ngPXlo5ddM7QZgus9WNl8j
	 IqnftNaVUZF7v4B5jhhU2T1uxZMt4JPcavvafQ089CBDuXqxrhE+qU1JLtsD8WckTS5aC
	 kPVGrLl+dj5wW4kdfZ6a/gVDs7aP70t60P3ygoLmu3swAnDOAKpDXk2J63mILsw/B4QtF
	 IdXdUqAlPxyDvXHe1QN3NNxeTUjC2hIxbQsnIIOofTFQwHmoX9+wKQNL6NQUkQ7KahA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=b3fu92WE;
	arc=none smtp.remote-ip=74.125.82.100
Received: from mail-dl1-f100.google.com (mail-dl1-f100.google.com [74.125.82.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F36606A68E
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 16:02:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0F36606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=b3fu92WE
Received: by mail-dl1-f100.google.com with SMTP id a92af1059eb24-1b546061d58so2560854c88.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 08:02:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400139; x=1797004939;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YbBF5E+uGa5LJmQDPU6AiVa8ZYod+9qB22bpAusacD8=;
        b=uZrRyqNsPnG5xdjXpHIWtynEUlqr2MR25FH3+5RN/fbh8anxHR2pZ+kus5Z9zB+gca
         N+IDCfa6kep9JTgt3g6UWlDYIEQsd0q+sHrRI8r8wN1Xv1AV4wCAFHLixDiq/qaKhikc
         a7N2gJ4MY+eTFhzGHnO66t415yuS5ac0oQdqviZ75bKMPTdT+PQutj722nCJwQsPcZxE
         PSAzlKcgly3FDpvr/m3bjIIRd66G8aqZg26sWoXZI2EjPM2foBNd91KJKGvx5m6bl5Ur
         hax0BgFkWbtSjs7/IXcD3VMJjMZ+uAhIwatg/5t1qbkgnG0Kqk9gw3pIP1zhKC4rzVAx
         SOjg==
X-Gm-Message-State: AB4q+uG/qdO1/1F0C1Ai41TyjkSrIHrnnASdxqZSWvY3+x/WslIvzLcZ
	YiEkWh/QEHi5/QyWoGG3oIigaxv3K1yO7Kvqs+OoGVn4kwKqPIzoWILXdm+qC2jCSfc+J7mHmWt
	WozQNmMhfe2ltcoFEw3QMoLUEzn+vPsDjsM6GpLT5HlOPS09P+LMNcFq8skbKrWVy5awtlrtohA
	EuDRyHe5eIOusO46Tvop/jCd0qlNnLpEskKHM1mJkFDGeS3l3adKKanZrGa/RaQDuEmTn5Ac3l0
	/WdDtw0enYq
X-Gm-Gg: AZFdTZcU07Jtt1Od05Yl6VLn/Nk2t7J4YDTboZ39oPXnehMcdMULv7GRzQ2oeZwTnXL
	MrfgRjzw2oMVJbGNX5fTaV6EkNM+dMYWCT8icjeYThhka0N+FQlgRx7XJEoRaLRUnp8npBk9xSE
	sMchh8GizqaJtX4scY+9V5aGm7HsqRcyRr/hWPMuZzAMNdG4uimwqiYR+2M8/yYPnI9kcjglHvZ
	l+FkMJehmUWj5YNkDXKmsfbu0ad/WwvU+lmTAcBYvj+/RfQofDJB9FgWjDl6XC8f6sjheuCCoCN
	mTXFT0eUYSuJj9CKffV2W94d0pIKwk2Gpe2dpK7XWVcEIb0ApeOGp4R5NPjXDQSNcg/+J05ISuX
	qKaw7EmqNyYGG0MT/2NQNCE8mBJ1FA/PC/bJ2BSLHvsPCOotZrT5lRTL5CQeGQgvcsNjcyCai00
	dmmDMCtuLpuMWFxMZI6UqfAccgstKQwB8CIQ==
X-Received: by 2002:a05:7301:d805:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-38751fc94b6mr2395131eec.3.1796400138415;
        Fri, 04 Dec 2026 08:02:18 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-387521ace5asm379566eec.13.2026.12.04.08.02.17
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 08:02:18 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921d248bf3eso19626026d6.2
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 08:02:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796400137; x=1797004937; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YbBF5E+uGa5LJmQDPU6AiVa8ZYod+9qB22bpAusacD8=;
        b=b3fu92WEbeIXm2g22cX3VfMCc3vKfs81NkJt0eJdlWjJdg/dp9aFPpWxfrZxKiTBVo
         boA+V6rNPE11HRIs4mfwCcw33FiRY54trxLoiDGrtvaw53b9CInpV6ScA0EYUiGIntKO
         HYiTUSPYMLWegbM5Um0ESQrJ3QRO64piQ17EQ=
X-Received: by 2002:a05:6214:268d:b0:91e:9664:6e93 with SMTP id 6a1803df08f44-921e245f31cmr39069756d6.25.1796400137018;
        Fri, 04 Dec 2026 08:02:17 -0800 (PST)
X-Received: by 2002:a05:6214:268d:b0:91e:9664:6e93 with SMTP id 6a1803df08f44-921e245f31cmr39068956d6.25.1796400136274;
        Fri, 04 Dec 2026 08:02:16 -0800 (PST)
Received: from mgmt5.dhcp.broadcom.net ([192.19.222.250])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05633dfsm25686976d6.11.2026.12.04.08.02.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:02:15 -0800 (PST)
From: Siva Reddy Kallam <siva.kallam@broadcom.com>
To: leonro@nvidia.com,
	jgg@nvidia.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	vikas.gupta@broadcom.com,
	ajit.khaparde@broadcom.com,
	dharmender.garg@broadcom.com,
	sachin.holla@broadcom.com,
	Siva Reddy Kallam <siva.kallam@broadcom.com>
Subject: [RDMA v2 13/13] RDMA/bng_re: Register with ib-core
Date: Fri,  4 Dec 2026 07:48:05 -0800
Message-ID: <20261204155249.1002019-14-siva.kallam@broadcom.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261204155249.1002019-1-siva.kallam@broadcom.com>
References: <20261204155249.1002019-1-siva.kallam@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

This patch registers with ib-core

Signed-off-by: Siva Reddy Kallam <siva.kallam@broadcom.com>
Signed-off-by: Sachin Holla <sachin.holla@broadcom.com>
---
 drivers/infiniband/hw/bng_re/bng_dev.c | 69 +++++++++++++++++++++++++-
 drivers/infiniband/hw/bng_re/bng_re.h  |  3 +-
 2 files changed, 70 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/hw/bng_re/bng_dev.c b/drivers/infiniband/hw/bng_re/bng_dev.c
index d5175943db80..7ff5286bb446 100644
--- a/drivers/infiniband/hw/bng_re/bng_dev.c
+++ b/drivers/infiniband/hw/bng_re/bng_dev.c
@@ -5,6 +5,8 @@
 #include <linux/pci.h>
 #include <linux/auxiliary_bus.h>
 
+#include <net/addrconf.h>
+
 #include <rdma/ib_verbs.h>
 #include <rdma/bng_re-abi.h>
 
@@ -454,7 +456,8 @@ static int bng_re_dev_init(struct bng_re_dev *rdev)
 
 	if (rdev->aux_dev->auxr_info->msix_requested < BNG_RE_MIN_MSIX) {
 		ibdev_err(&rdev->ibdev,
-			  "RoCE requires minimum 2 MSI-X vectors, but only %d reserved\n",
+			  "RoCE requires minimum %d MSI-X vectors, but only %d reserved\n",
+			  BNG_RE_MIN_MSIX,
 			  rdev->aux_dev->auxr_info->msix_requested);
 		rc = -EINVAL;
 		goto msix_ctx_fail;
@@ -632,6 +635,55 @@ static int bng_re_dev_init(struct bng_re_dev *rdev)
 	return rc;
 }
 
+static int bng_re_register_ib(struct bng_re_dev *rdev)
+{
+	struct ib_device *ibdev = &rdev->ibdev;
+	int ret;
+
+	/* ib device init */
+	ibdev->node_type = RDMA_NODE_IB_CA;
+	strscpy(ibdev->node_desc, BNG_RE_DESC " HCA");
+	ibdev->phys_port_cnt = 1;
+
+	addrconf_addr_eui48((u8 *)&ibdev->node_guid, rdev->netdev->dev_addr);
+
+	ibdev->num_comp_vectors	= rdev->nqr->num_msix - BNG_RE_MAX_RSVD_IRQ;
+	ibdev->dev.parent = &rdev->aux_dev->pdev->dev;
+	ibdev->local_dma_lkey = BNG_RE_RSVD_LKEY;
+
+	ib_set_device_ops(ibdev, &bng_re_dev_ops);
+	/*
+	 * Associating the netdev also makes ib-core report port state:
+	 * its netdevice notifier dispatches IB_EVENT_PORT_ACTIVE and
+	 * IB_EVENT_PORT_ERR on NETDEV_UP/CHANGE/DOWN for this port.
+	 */
+	ret = ib_device_set_netdev(&rdev->ibdev, rdev->netdev, 1);
+	if (ret)
+		return ret;
+
+	dma_set_max_seg_size(&rdev->aux_dev->pdev->dev, UINT_MAX);
+	ibdev->uverbs_cmd_mask |= BIT_ULL(IB_USER_VERBS_CMD_POLL_CQ);
+	return ib_register_device(ibdev, "bng_re%d", &rdev->aux_dev->pdev->dev);
+}
+
+static int bng_re_ib_init(struct bng_re_dev *rdev)
+{
+	int rc;
+
+	set_bit(BNG_RE_FLAG_ISSUE_ROCE_STATS, &rdev->flags);
+	/* Register ib dev */
+	rc = bng_re_register_ib(rdev);
+	if (rc) {
+		dev_err(&rdev->aux_dev->pdev->dev,
+			"Failed to register with IB: %d\n", rc);
+		clear_bit(BNG_RE_FLAG_ISSUE_ROCE_STATS, &rdev->flags);
+		return rc;
+	}
+	ibdev_info(&rdev->ibdev, "Device registered with IB successfully\n");
+
+	return 0;
+}
+
 static int bng_re_add_device(struct auxiliary_device *adev)
 {
 	struct bnge_auxr_priv *auxr_priv =
@@ -654,8 +706,14 @@ static int bng_re_add_device(struct auxiliary_device *adev)
 	if (rc)
 		goto re_dev_dealloc;
 
+	rc = bng_re_ib_init(rdev);
+	if (rc)
+		goto re_dev_uninit;
+
 	return 0;
 
+re_dev_uninit:
+	bng_re_dev_uninit(rdev);
 re_dev_dealloc:
 	mutex_destroy(&rdev->qp_lock);
 	mutex_destroy(&rdev->bng_res.dpi_tbl_lock);
@@ -667,6 +725,7 @@ static int bng_re_add_device(struct auxiliary_device *adev)
 static void bng_re_remove_device(struct bng_re_dev *rdev,
 				 struct auxiliary_device *aux_dev)
 {
+	ib_unregister_device(&rdev->ibdev);
 	bng_re_dev_uninit(rdev);
 	mutex_destroy(&rdev->qp_lock);
 	mutex_destroy(&rdev->bng_res.dpi_tbl_lock);
@@ -681,6 +740,14 @@ static int bng_re_probe(struct auxiliary_device *adev,
 	struct bng_re_en_dev_info *en_info;
 	int rc;
 
+	/*
+	 * bnge publishes the netdev only after auxiliary_device_add()
+	 * returns, so a synchronous probe can run before it is set.
+	 * Defer; the retry is triggered once bnge's PCI probe binds.
+	 */
+	if (!aux_priv->auxr_dev->net)
+		return -EPROBE_DEFER;
+
 	en_info = kzalloc_obj(*en_info);
 	if (!en_info)
 		return -ENOMEM;
diff --git a/drivers/infiniband/hw/bng_re/bng_re.h b/drivers/infiniband/hw/bng_re/bng_re.h
index 47aa3bf29dd1..76927316e585 100644
--- a/drivers/infiniband/hw/bng_re/bng_re.h
+++ b/drivers/infiniband/hw/bng_re/bng_re.h
@@ -23,7 +23,8 @@
 
 #define	rdev_to_dev(rdev)	((rdev) ? (&(rdev)->ibdev.dev) : NULL)
 
-#define BNG_RE_MIN_MSIX		2
+/* 2 reserved vectors (AEQ, MPC) + at least 1 fast-path NQ completion vector */
+#define BNG_RE_MIN_MSIX		3
 #define BNG_RE_MAX_MSIX		BNGE_MAX_ROCE_MSIX
 
 #define BNG_RE_PAGE_SHIFT_1G	(30)
-- 
2.43.5

