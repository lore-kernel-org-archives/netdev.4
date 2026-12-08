Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731512;
	b=5C/rraSmhsEUSPLBWGTso4sRiYNde9fIWmIt5UsPzCIW+LJc/FhEvHGFoT5eH/AzmPRl
	 N+6uZPYRtwGsv/skPfQqGeH8W1ZQQ1VQ2KUCqwYfwriT7cdsuAI7VliWbirvc6g0DPyO6
	 QvWaTufM0DxPL7D51nIOTTHWocsw09RJ0Bi8amaLS/ZQ8TeQj9wI8iqxR+nn57mXlKl2n
	 89DfdR8D+BOQXysYI/jAGwTdFTYPburVDcjZ30gcoZnaF/+hHoXEP0LLi8QKke6R7rceY
	 j0yFPG2bsbB7CrkxYLJEmFabbb/4LImPLf3G2GxUG4XSFi7c14hMwLvyKVSs/Zrlx2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731512;
	h=DMARC-Filter:DKIM-Signature:Cc:From:Subject:Message-Id:X-Mailer:To:
	 Date:Received:In-Reply-To:Content-Transfer-Encoding:Mime-Version:
	 X-Original-From:References:X-Lms-Return-Path:Content-Type;
	bh=5nJtVU/E1vddQT1WYAu3Okk5/Wd9j36xE5rj+dzwZjM=;
	b=unh1+y2dz4OxpitjYFdcKQFZW0lwpK/ymqVX+4e0VKSUG4MpitVqWa0K/VmKCezdP2q9
	 XDmv59wQqGugBomPjm/1kk1XEFf5Cr50GAA1pXXsfmXoAAtDby2V7m7QOVvWCBY+j4akC
	 o8FjgdcbIRgCQSbKSfLSqoXZkLSsMTJs20ak8lIIFb/hk/ihSQcMrmWAawusClet0NGX0
	 F+Pzp21eti+GpgY9zcH5Fqyk86BzRAqsfxRz9Yojv5Jqqaxw1An7saJrnz258vvL+4CrX
	 A88HiOWpce98xijLJRw40fnPJR1bq6sR6TIh7la9cfm7+lWWz5dqafi3r/16Gt8Ksyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yunsilicon.com;
	spf=pass smtp.mailfrom=yunsilicon.com;
	dkim=pass header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=WQQOjETl;
	arc=none smtp.remote-ip=209.127.231.51
Received: from va-2-51.ptr.blmpb.com (va-2-51.ptr.blmpb.com [209.127.231.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0089A606A339
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 12:05:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0089A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=WQQOjETl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2403070942; d=yunsilicon.com; t=1796731507; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=5nJtVU/E1vddQT1WYAu3Okk5/Wd9j36xE5rj+dzwZjM=;
 b=WQQOjETlSUUYGfEr4OdA09DaKXRnLj14SLZThadtqmZKPDu04jY8LvlIDK2L37jKd0iEEf
 IvvinoolLk7PwxUFRpfNJN1CJSxFLok71UJtYwJBAyeTGRjm6wiCeB4mThxHrYA85++QUK
 pdYCuD8NkTXCy9WoZjNnbN2rEegPSxC+LI1IoOX4wCrxA0QHdr1egcVAXrc3eMlf2o+8Zo
 aaay1nNuoJAC8NCqHtiaMFvCJsm8eoKHf862WA6HRbjp48OIabbye4ZqWJXschkqRvP8ds
 OQ2HtpV0EyNv24OV7Msn+nuNN6XM0YFajqobWT49WI/JD6WDoG7jNKUnpApfrA==
Cc: <weihg@yunsilicon.com>, <netdev@vger.kernel.org>, 
	<kerneljasonxing@gmail.com>
From: "Xin Tian" <tianx@yunsilicon.com>
Subject: [PATCH v3 04/11] net/xsc: query HCA capabilities and reset function resources
Message-Id: <20261208120503.692010-5-tianx@yunsilicon.com>
X-Mailer: git-send-email 2.25.1
To: "Andrew Lunn" <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, 
	"Eric Dumazet" <edumazet@google.com>, "Jakub Kicinski" <kuba@kernel.org>, 
	"Paolo Abeni" <pabeni@redhat.com>, "Leon Romanovsky" <leon@kernel.org>, 
	"Junxian Huang" <huangjunxian6@hisilicon.com>
Date: Tue, 08 Dec 2026 20:05:05 +0800
Received: from DESKTOP-TGBQGEC.localdomain ([180.152.18.210]) by smtp.feishu.cn with ESMTPS; Tue, 08 Dec 2026 20:05:04 +0800
In-Reply-To: <20261208120454.692010-1-tianx@yunsilicon.com>
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Xin Tian <tianx@yunsilicon.com>
References: <20261208120454.692010-1-tianx@yunsilicon.com>
X-Lms-Return-Path: <lba+26b17f271+75606f+vger.kernel.org+tianx@yunsilicon.com>
Content-Type: text/plain; charset=UTF-8

The firmware knows how the function is provisioned: the maximum CQ size,
the segment counts, the QP depth, the MAC port and the MSI-X range all
come from it, and nothing can be sized before they are known. Read them
at probe, and reset the function resources so a rebind starts from a
known state.

Signed-off-by: Xin Tian <tianx@yunsilicon.com>
---
 .../ethernet/yunsilicon/xsc/common/xsc_cmd.h  |  4 +-
 .../ethernet/yunsilicon/xsc/common/xsc_core.h | 15 ++++
 .../net/ethernet/yunsilicon/xsc/pci/main.c    | 68 +++++++++++++++++++
 3 files changed, 86 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/yunsilicon/xsc/common/xsc_cmd.h b/drivers/net/ethernet/yunsilicon/xsc/common/xsc_cmd.h
index 4dc650f83..b9ddacc8b 100644
--- a/drivers/net/ethernet/yunsilicon/xsc/common/xsc_cmd.h
+++ b/drivers/net/ethernet/yunsilicon/xsc/common/xsc_cmd.h
@@ -17,7 +17,9 @@ struct xsc_core_device;
 #define XSC_MAX_NUM_PCIE_INTF		2
 #define XSC_MAX_PF_NUM_PER_PCIE		8
 
-/* hca_cap mbox version */
+/* hca_cap mbox version; firmware fills msix_base/msix_num only for
+ * requests below V3, so the version must stay under it
+ */
 #define XSC_CMD_QUERY_HCA_CAP_V1	1
 
 enum {
diff --git a/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h b/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
index a6f0149ed..8ded9ad7e 100644
--- a/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
+++ b/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
@@ -24,6 +24,15 @@
 #define XSC_PAGE_SHIFT_4K		12
 #define XSC_PAGE_SIZE_4K		(_AC(1, UL) << XSC_PAGE_SHIFT_4K)
 
+struct xsc_caps {
+	u32		max_cqes;
+	u32		send_ds_num;
+	u32		recv_ds_num;
+	u8		log_max_qp_depth;
+	u16		msix_base;
+	u16		msix_num;
+};
+
 struct xsc_cmd;
 
 struct xsc_core_device {
@@ -33,6 +42,12 @@ struct xsc_core_device {
 	void __iomem		*bar;
 	int			bar_num;
 
+	u8			mac_port;
+	u8			pcie_no;
+	u8			pf_id;
+	u16			glb_func_id;
+
+	struct xsc_caps		caps;
 	struct xsc_cmd		*cmd;
 };
 
diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/main.c b/drivers/net/ethernet/yunsilicon/xsc/pci/main.c
index 021155962..62c0188b5 100644
--- a/drivers/net/ethernet/yunsilicon/xsc/pci/main.c
+++ b/drivers/net/ethernet/yunsilicon/xsc/pci/main.c
@@ -29,6 +29,61 @@ static int xsc_set_dma_caps(struct pci_dev *pdev)
 	return err;
 }
 
+static int xsc_cmd_query_hca_cap(struct xsc_core_device *xdev,
+				 struct xsc_caps *caps)
+{
+	struct xsc_cmd_query_hca_cap_mbox_out *out;
+	struct xsc_cmd_query_hca_cap_mbox_in in;
+	int err;
+
+	out = kzalloc_obj(*out, GFP_KERNEL);
+	if (!out)
+		return -ENOMEM;
+
+	memset(&in, 0, sizeof(in));
+	in.hdr.opcode = cpu_to_be16(XSC_CMD_OP_QUERY_HCA_CAP);
+	in.hdr.ver = cpu_to_be16(XSC_CMD_QUERY_HCA_CAP_V1);
+	in.cpu_num = cpu_to_be16(num_online_cpus());
+
+	err = xsc_cmd_exec(xdev, &in, sizeof(in), out, sizeof(*out));
+	if (err)
+		goto err_free;
+
+	xdev->glb_func_id = be32_to_cpu(out->hca_cap.glb_func_id);
+
+	caps->max_cqes = 1 << out->hca_cap.log_max_cq_sz;
+	caps->send_ds_num = out->hca_cap.send_seg_num;
+	caps->recv_ds_num = out->hca_cap.recv_seg_num;
+
+	xdev->mac_port = out->hca_cap.mac_port;
+
+	caps->msix_base = be16_to_cpu(out->hca_cap.msix_base);
+	caps->msix_num = be16_to_cpu(out->hca_cap.msix_num);
+
+	caps->log_max_qp_depth = out->hca_cap.log_max_qp_depth;
+
+	xdev->pcie_no = out->hca_cap.pcie_no;
+	xdev->pf_id = out->hca_cap.pf_id;
+
+	kfree(out);
+	return 0;
+err_free:
+	kfree(out);
+	return err;
+}
+
+static int xsc_reset_function_resource(struct xsc_core_device *xdev)
+{
+	struct xsc_function_reset_mbox_out out;
+	struct xsc_function_reset_mbox_in in;
+
+	memset(&in, 0, sizeof(in));
+	in.hdr.opcode = cpu_to_be16(XSC_CMD_OP_FUNCTION_RESET);
+	in.glb_func_id = cpu_to_be16(xdev->glb_func_id);
+
+	return xsc_cmd_exec(xdev, &in, sizeof(in), &out, sizeof(out));
+}
+
 static int xsc_pci_init(struct xsc_core_device *xdev)
 {
 	struct pci_dev *pdev = xdev->pdev;
@@ -89,6 +144,19 @@ static int xsc_pci_init(struct xsc_core_device *xdev)
 		goto err_cmd_cleanup;
 	}
 
+	err = xsc_cmd_query_hca_cap(xdev, &xdev->caps);
+	if (err) {
+		pci_err(pdev, "failed to query hca caps: err=%d\n", err);
+		goto err_cmd_cleanup;
+	}
+
+	err = xsc_reset_function_resource(xdev);
+	if (err) {
+		pci_err(pdev, "failed to reset function resource: err=%d\n",
+			err);
+		goto err_cmd_cleanup;
+	}
+
 	return 0;
 
 err_cmd_cleanup:
-- 
2.43.0
