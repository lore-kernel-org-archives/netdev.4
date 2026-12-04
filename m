Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400106;
	b=rqTY8uKEEWDBSrRE5ju5gmOVB8+ZvThCchdYcvg9TYmV+eFWC8nskRAn3PlbN2eJ6Na5
	 WL14GdkI3UAGNd6w+uLYtX6fHj39ZY+pBuWK7yjJygUHTvnQGNP0UfJg6Aw/ehJAaOhEv
	 zuaIeWEFHQTdMTgAy+cjNvNLZ536xsr2TGX2PDQHQZtHGrtQTx+PaU5aoqiKFTqHg/svL
	 bNSib48M3NhlHUvmZCu7zj5FW2XNpjagfu+nXQs2yvt196Gvxhsvrv8+pW9lndQvaS/V+
	 GFWs5xmIQf7sDnaCjdJ3uwA1Nm299uFJxjkmfd/pN7cvKKgwi4TW4W4RqDZd3FesRKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400106;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=UFWzFIjDZWEPhPAx/cG3ti3lRJQ8vNDVoac7IHycnDg=;
	b=Yf9h+49Ynv+ooxWtrCg7Hu9v2geK6rtWTxo8YvTFXGe+LubDTANYtq34yI3CeukIG04J
	 3K7nP4Fhxr/rvDAJ2k9GZaFRVghHVy49+LVpFc8en4P39zvC8a+UCxo55kuE0gQGiiJFJ
	 xpKCwxf+JvzVhKkYY16oC+NwnHGDUPqqiEuOnmVXqCP4GNCmiE2XW82/IyYtU82tPQa/N
	 1kY6L/6X8GQGzjR+T/dMws+rh9oY/8F7XiAkZz5+ibQaoHcYL+mgnNNWUT+U5RjtRM1dy
	 pUCAvnYhAK/3LMq3GSgCSDdR9iY1LDEu0hUx8+wiHWipEbgFNyE/DRCH5lKUbwHrFWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ZtshfNPU;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4541B606A32C
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 16:01:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4541B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ZtshfNPU
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso1479697a91.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 08:01:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400105; x=1797004905;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UFWzFIjDZWEPhPAx/cG3ti3lRJQ8vNDVoac7IHycnDg=;
        b=t+leRRvAarTkl9Foog6k1MCquukGgWfqboDFd26biHIowdgBzaSKIRqnVDhQgT+R3l
         9mKrehMh/23hQgc8KUsaVUHILmIyDzqtgLgT6A8dGdfwY08tSFMfWNGtRMZVxjJ2A5F+
         rp83P9/yzCfgqjv8mDpk6l0k/no2xU00Km5D1PNsyAM58MIFHh2LH2M6yB2TH7I497q6
         CGp/CM+vFLL6/qq82s6gHCuRcdiSA4g9VoOd2xDeSRsQ6VHc4R4zZ+wpvmpmAZzdCIz1
         kauY5tPxwEntyYIbalu4CpUmKPcb1oSlg89s1IfpmomhlQ0iX1/fBj8dBjnBhnQ8HWG/
         60OQ==
X-Gm-Message-State: AB4q+uEuu9sxAdblQBHLOdDHdfvys5r1EaLeoCxC0xNwJ329v8EqBvtK
	ydb8PGohWq2e2k6SWj7kC0LtS+C5IKwG3M1egXtYSzIFcmI/w7yKWYuVFhvIY+JmAw5XeMX8DqH
	HvYjt+3J1qeGtnIHuNodxpRhgomhjxX793akty+RvQZILOpHDl7E+ArILUekhTUVsSnY2EVJ5O0
	xB1FPKS3YpviyWu6xICFxyxn3aCswhj2J2NjM1Ikr6tFB0QGhlPO0L2DS4cqZvdxTD3pnOE4dff
	URl2fRKoQ==
X-Gm-Gg: AZFdTZdVyUH/MUP7vAixPoeNSB5Rr0H60JxC3NESSiDIXl6XI7UR2c8FJ0VdHAS45Zr
	bHkC1NIrDPMXGmm54VZkRE81VJOP6ah6LUqPPPTk9Km8f4lPc4HRFUWoxNsO84GocXGVfeQjkXZ
	l48bV4+TET4r+DyVqjMCT49AOldZh+gTaRMXYtIeQBOFzd8TYZopXrJR9prjyNzNZr6bs8+dYW+
	jCxieWZQ3kcIX5pLA1KMeIHTWukNGHlpCQWif+pVZCzEFFnzq3YyJgq+e7g7AzF9+Pe5cJy03On
	uysgrqcFp52GtT5Qx0g/ljGoVgIthIgHp4XwP1LVjTCNLqCi85IwWuiq67rDfGRVg8iodNdJg2H
	ChH0Gq9LcZ0hgUrspN9NQJjOhrhrkLuW6AzDvMuFiLrDaEFqk7cef0PvPn+74WSiC3WyDn/ednd
	pgvrpvbuN55X7i3cxlvJ9PpYRmQQXmpny4oFvm
X-Received: by 2002:a17:90b:5845:b0:3ac:9ed8:f301 with SMTP id 98e67ed59e1d1-3b5e064a4c3mr1561543a91.30.1796400105137;
        Fri, 04 Dec 2026 08:01:45 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5de259fb5sm769448a91.1.2026.12.04.08.01.44
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 08:01:45 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9905fc56b60so782570241.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 08:01:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796400104; x=1797004904; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UFWzFIjDZWEPhPAx/cG3ti3lRJQ8vNDVoac7IHycnDg=;
        b=ZtshfNPUOs2JJk/pkDkzUY0M/e4OMTZ0HXw6x9gLe3QNajuneCJYJyqByrBkG0On4b
         7u2J3jWlyv1qkFldRKRkM1DdGl5lTAIoSlYXdAohLRDom01aPto6M7G0q1udL5U54Dck
         iEfvvNO+xA6YDHTLkrhZWtphE/qGgxHawKiWA=
X-Received: by 2002:a05:6102:510b:b0:7d2:ca2b:ad5b with SMTP id ada2fe7eead31-7dad6b46323mr4204874137.42.1796400103389;
        Fri, 04 Dec 2026 08:01:43 -0800 (PST)
X-Received: by 2002:a05:6102:510b:b0:7d2:ca2b:ad5b with SMTP id ada2fe7eead31-7dad6b46323mr4204770137.42.1796400102651;
        Fri, 04 Dec 2026 08:01:42 -0800 (PST)
Received: from mgmt5.dhcp.broadcom.net ([192.19.222.250])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05633dfsm25686976d6.11.2026.12.04.08.01.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:01:41 -0800 (PST)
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
	Suresh Rupanagudi <suresh.rupanagudi@broadcom.com>,
	Siva Reddy Kallam <siva.kallam@broadcom.com>
Subject: [RDMA v2 06/13] RDMA/bng_re: Add PD verbs
Date: Fri,  4 Dec 2026 07:47:58 -0800
Message-ID: <20261204155249.1002019-7-siva.kallam@broadcom.com>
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

From: Suresh Rupanagudi <suresh.rupanagudi@broadcom.com>

This patch adds below verbs.
- bng_re_alloc_pd
- bng_re_dealloc_pd

Signed-off-by: Suresh Rupanagudi <suresh.rupanagudi@broadcom.com>
Signed-off-by: Siva Reddy Kallam <siva.kallam@broadcom.com>
Signed-off-by: Sachin Holla <sachin.holla@broadcom.com>
---
 drivers/infiniband/hw/bng_re/bng_dev.c   |  3 ++
 drivers/infiniband/hw/bng_re/bng_res.c   |  7 +++-
 drivers/infiniband/hw/bng_re/bng_res.h   |  3 ++
 drivers/infiniband/hw/bng_re/bng_sp.c    | 27 ++++++++++++++-
 drivers/infiniband/hw/bng_re/bng_sp.h    |  8 +++++
 drivers/infiniband/hw/bng_re/bng_verbs.c | 43 ++++++++++++++++++++++++
 drivers/infiniband/hw/bng_re/bng_verbs.h |  8 +++++
 include/uapi/rdma/bng_re-abi.h           |  5 +++
 8 files changed, 102 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/hw/bng_re/bng_dev.c b/drivers/infiniband/hw/bng_re/bng_dev.c
index 34b65b52e7a2..cec881c28640 100644
--- a/drivers/infiniband/hw/bng_re/bng_dev.c
+++ b/drivers/infiniband/hw/bng_re/bng_dev.c
@@ -42,6 +42,9 @@ static const struct ib_device_ops bng_re_dev_ops = {
 	.mmap_free		= bng_re_mmap_free,
 	.add_gid		= bng_re_add_gid,
 	.del_gid		= bng_re_del_gid,
+	.alloc_pd		= bng_re_alloc_pd,
+	.dealloc_pd		= bng_re_dealloc_pd,
+	INIT_RDMA_OBJ_SIZE(ib_pd, bng_re_pd, ib_pd),
 	INIT_RDMA_OBJ_SIZE(ib_ucontext, bng_re_ucontext, ib_uctx),
 };
 
diff --git a/drivers/infiniband/hw/bng_re/bng_res.c b/drivers/infiniband/hw/bng_re/bng_res.c
index 08ac4d62fd57..471f3bfb71f7 100644
--- a/drivers/infiniband/hw/bng_re/bng_res.c
+++ b/drivers/infiniband/hw/bng_re/bng_res.c
@@ -409,6 +409,7 @@ static int bng_res_alloc_dpi_tbl(struct bng_re_res *res,
 
 void bng_res_free_tbls(struct bng_re_res *res)
 {
+	ida_destroy(&res->pd_ida);
 	mutex_lock(&res->dpi_tbl_lock);
 	bng_res_free_dpi_tbl(&res->dpi_tbl);
 	mutex_unlock(&res->dpi_tbl_lock);
@@ -419,10 +420,12 @@ int bng_res_alloc_init_tbls(struct bng_re_res *res)
 {
 	int rc;
 
+	ida_init(&res->pd_ida);
+
 	rc = bng_res_alloc_dpi_tbl(res, res->dattr);
 	if (rc) {
 		dev_err(&res->pdev->dev, "DPI tbl alloc failed\n");
-		return rc;
+		goto free_pd_ida;
 	}
 
 	rc = bng_sp_alloc_sgid_tbl(&res->sgid_tbl,
@@ -436,6 +439,8 @@ int bng_res_alloc_init_tbls(struct bng_re_res *res)
 
 free_dpi_tbl:
 	bng_res_free_dpi_tbl(&res->dpi_tbl);
+free_pd_ida:
+	ida_destroy(&res->pd_ida);
 
 	return rc;
 }
diff --git a/drivers/infiniband/hw/bng_re/bng_res.h b/drivers/infiniband/hw/bng_re/bng_res.h
index 77e7c5569833..0c7b7c286a35 100644
--- a/drivers/infiniband/hw/bng_re/bng_res.h
+++ b/drivers/infiniband/hw/bng_re/bng_res.h
@@ -8,6 +8,7 @@
 #include "xid_allocator.h"
 #include <linux/bnge/hsi.h>
 #include <linux/sizes.h>
+#include <linux/idr.h>
 
 #define BNG_NQE_MAX_CNT		(128 * 1024)
 
@@ -226,6 +227,8 @@ struct bng_re_res {
 	struct xid_manager		*qp_xids;
 	struct xid_manager		*ah_xids;
 	struct bng_re_sgid_tbl		sgid_tbl;
+	/* PD ids, 0 .. dattr->max_pd - 1 */
+	struct ida			pd_ida;
 };
 
 #define to_bng_re_res(ptr, member)	container_of(ptr, struct bng_re_res, member)
diff --git a/drivers/infiniband/hw/bng_re/bng_sp.c b/drivers/infiniband/hw/bng_re/bng_sp.c
index 83921f23a423..786d591a91b3 100644
--- a/drivers/infiniband/hw/bng_re/bng_sp.c
+++ b/drivers/infiniband/hw/bng_re/bng_sp.c
@@ -98,7 +98,7 @@ int bng_re_get_dev_attr(struct bng_re_rcfw *rcfw)
 	attr->max_mw = le32_to_cpu(sb->max_mw);
 
 	attr->max_mr_size = le64_to_cpu(sb->max_mr_size);
-	attr->max_pd = 64 * 1024;
+	attr->max_pd = le32_to_cpu(sb->max_pd);
 	attr->max_raw_ethy_qp = le32_to_cpu(sb->max_raw_eth_qp);
 	attr->max_ah = le32_to_cpu(sb->max_ah);
 
@@ -329,3 +329,28 @@ int bng_sp_del_sgid(struct bng_re_sgid_tbl *sgid_tbl, u32 index, bool update)
 		index, hw_id, sgid_tbl->active);
 	return 0;
 }
+
+/*
+ * PD ids are software only, no firmware command is involved. They are
+ * handed out by an IDA and range over 0 .. max_pd - 1.
+ */
+int bng_sp_alloc_pd(struct bng_re_res *res, struct bng_sp_pd *pd)
+{
+	u32 max_pd = res->dattr->max_pd;
+	int id;
+
+	if (!max_pd)
+		return -ENOSPC;
+
+	id = ida_alloc_max(&res->pd_ida, max_pd - 1, GFP_KERNEL);
+	if (id < 0)
+		return id;
+
+	pd->id = id;
+	return 0;
+}
+
+void bng_sp_dealloc_pd(struct bng_re_res *res, struct bng_sp_pd *pd)
+{
+	ida_free(&res->pd_ida, pd->id);
+}
diff --git a/drivers/infiniband/hw/bng_re/bng_sp.h b/drivers/infiniband/hw/bng_re/bng_sp.h
index c93fe6ec0bcc..e3fa2bcbeae2 100644
--- a/drivers/infiniband/hw/bng_re/bng_sp.h
+++ b/drivers/infiniband/hw/bng_re/bng_sp.h
@@ -52,6 +52,10 @@ static inline bool bng_re_is_internal_queue_memory(u16 dev_cap_flags)
 	return dev_cap_flags & CREQ_QUERY_FUNC_RESP_SB_INTERNAL_QUEUE_MEMORY;
 }
 
+struct bng_sp_pd {
+	u32	id;
+};
+
 int bng_re_get_dev_attr(struct bng_re_rcfw *rcfw);
 
 int bng_sp_alloc_sgid_tbl(struct bng_re_sgid_tbl *sgid_tbl, u16 size);
@@ -66,4 +70,8 @@ int bng_sp_add_sgid(struct bng_re_sgid_tbl *sgid_tbl,
 
 int bng_sp_del_sgid(struct bng_re_sgid_tbl *sgid_tbl, u32 index, bool update);
 
+int bng_sp_alloc_pd(struct bng_re_res *res, struct bng_sp_pd *pd);
+
+void bng_sp_dealloc_pd(struct bng_re_res *res, struct bng_sp_pd *pd);
+
 #endif
diff --git a/drivers/infiniband/hw/bng_re/bng_verbs.c b/drivers/infiniband/hw/bng_re/bng_verbs.c
index 59fa84040476..95317907d612 100644
--- a/drivers/infiniband/hw/bng_re/bng_verbs.c
+++ b/drivers/infiniband/hw/bng_re/bng_verbs.c
@@ -459,3 +459,46 @@ int bng_re_del_gid(const struct ib_gid_attr *attr, void **context)
 
 	return rc;
 }
+
+int bng_re_alloc_pd(struct ib_pd *ib_pd, struct ib_udata *udata)
+{
+	struct bng_re_pd *pd = container_of(ib_pd, struct bng_re_pd, ib_pd);
+	struct ib_device *ibdev = ib_pd->device;
+	struct bng_re_dev *rdev = container_of(ibdev, struct bng_re_dev, ibdev);
+	int rc;
+
+	pd->rdev = rdev;
+
+	rc = ib_is_udata_in_empty(udata);
+	if (rc)
+		return rc;
+
+	rc = bng_sp_alloc_pd(&rdev->bng_res, &pd->sp_pd);
+	if (rc) {
+		ibdev_err(&rdev->ibdev, "Failed to allocate PD: %d\n", rc);
+		return rc;
+	}
+
+	if (udata) {
+		struct bng_re_pd_resp resp = {};
+
+		resp.pdid = pd->sp_pd.id;
+		rc = ib_respond_udata(udata, resp);
+		if (rc) {
+			ibdev_err(&rdev->ibdev, "Failed to copy PD udata\n");
+			bng_sp_dealloc_pd(&rdev->bng_res, &pd->sp_pd);
+			return rc;
+		}
+	}
+
+	return 0;
+}
+
+int bng_re_dealloc_pd(struct ib_pd *ib_pd, struct ib_udata *udata)
+{
+	struct bng_re_pd *pd = container_of(ib_pd, struct bng_re_pd, ib_pd);
+	struct bng_re_dev *rdev = pd->rdev;
+
+	bng_sp_dealloc_pd(&rdev->bng_res, &pd->sp_pd);
+	return 0;
+}
diff --git a/drivers/infiniband/hw/bng_re/bng_verbs.h b/drivers/infiniband/hw/bng_re/bng_verbs.h
index 0357ec9afda4..d73ffb34a56e 100644
--- a/drivers/infiniband/hw/bng_re/bng_verbs.h
+++ b/drivers/infiniband/hw/bng_re/bng_verbs.h
@@ -28,6 +28,12 @@ struct bng_re_user_mmap_entry {
 	u8 mmap_flag;
 };
 
+struct bng_re_pd {
+	struct ib_pd		ib_pd;
+	struct bng_re_dev	*rdev;
+	struct bng_sp_pd	sp_pd;
+};
+
 int bng_re_query_device(struct ib_device *ibdev, struct ib_device_attr *ib_attr,
 			struct ib_udata *udata);
 int bng_re_modify_device(struct ib_device *ibdev, int device_modify_mask,
@@ -47,4 +53,6 @@ int bng_re_mmap(struct ib_ucontext *context, struct vm_area_struct *vma);
 void bng_re_mmap_free(struct rdma_user_mmap_entry *rdma_entry);
 int bng_re_add_gid(const struct ib_gid_attr *attr, void **context);
 int bng_re_del_gid(const struct ib_gid_attr *attr, void **context);
+int bng_re_alloc_pd(struct ib_pd *ib_pd, struct ib_udata *udata);
+int bng_re_dealloc_pd(struct ib_pd *ib_pd, struct ib_udata *udata);
 #endif /* __BNG_RE_VERBS_H__ */
diff --git a/include/uapi/rdma/bng_re-abi.h b/include/uapi/rdma/bng_re-abi.h
index d5cda958b0f8..3f571fd35a23 100644
--- a/include/uapi/rdma/bng_re-abi.h
+++ b/include/uapi/rdma/bng_re-abi.h
@@ -39,4 +39,9 @@ struct bng_re_uctx_resp {
 	__aligned_u64 uc_db_mmap_key;
 };
 
+struct bng_re_pd_resp {
+	__u32 pdid;
+	__u32 comp_mask;
+};
+
 #endif /* __BNG_RE_UVERBS_ABI_H__*/
-- 
2.43.5

