Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798804323;
	b=s5xqhQ+OxN7psrteIA+AC7QZs0dvyJMV3vwtae48srOJLhZCRlcp9XUPP3ygTiyQeaVu
	 CgQqM9R5qYRXvNYoc0JpUhuG1djMFJSf+vmxGED03DRcjEvK+68zzls21riwab7DN66FS
	 tqiUFUeC9N08Ct2eIcxaUaPxuUwdOViGKvELDmoS34UatfoE9G+NdINNq+kQhxv7tmXtB
	 tzOkVElyzqeq9VAriPZz3IQ1iFXaHuWl07ENhnyfcJ8OnXNQO8GpWTVsDITH3hde9lhhp
	 AjEI/64WepDGWVAUuXCCZSvdF1km2SeSMPdLIZMRH5xx4pggML3j+zWWNgdFPRxqSyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798804323;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=g0X7UEelVl9KvaE1VnaoPt+YOMpwkWhLImFuIOB++wc=;
	b=Nhcu+me0UiP8Ac0NdwSw4SwXLGnup3FgTAUjmauLDkubTZaF1F/kTWMcrQq2A4wL6kUb
	 R63MyguL9mn2vwvtBk1LNWSdOcMHyvZgV0LlLKPzUp8tz5rvUqcso2jSlqsLuuDWG8P4x
	 w4wwll7/EkNFfHRA+4KSWltJ+laqM7ry/n6h5lc3IYm6Q61xpXvZS4TIOy4AsutGLl2fV
	 Ejq82LtUj5MG59syNBQFurgYXcN/5cY5SuZ5e6ZdRhJI2xS5EcDB3ebJTHreNuNe74PX4
	 s+Bh/QazHFrOOq/Kob4ieuNgYhBn2Dc3HLccy9SGvrXPdM0GgjEgoLQRRR2YZCzfyZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Bi6RftSm;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C73C6606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 11:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C73C6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Bi6RftSm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=g0X7UEelVl9KvaE1VnaoPt+YOMpwkWhLImFuIOB++wc=;
	b=Bi6RftSm47iHWydOwPLD3f9X7C3oSCxNnM5cyxgZCSeWm5+L9YGOAdCz4kZUz4
	Yw9/vA1LMFTTy2jF8IKd5+5+kMI29XEW9qTId2zbUi2lxhgUOdMKrLL/P+qbO29J
	kTyeK1mLI6TX74f3q3WTbNMGo7mEYpKWE+iEkC6iHonLQ=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3XwokkzdrtZY0UA--.2674S2;
	Fri, 01 Jan 2027 19:51:01 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: <cai.huoqing@linux.dev>
Cc: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <kuba@kernel.org>, <pabeni@redhat.com>, <netdev@vger.kernel.org>
Subject: [PATCH net] hinic: validate VF ID in PF mailbox handler
Date: Fri, 01 Jan 2027 19:51:01 +0800
Message-ID: <179880426126.16.1568333446541540187@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wD3XwokkzdrtZY0UA--.2674S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7CFWkXF1xJw1UWr43XFyfCrg_yoW5JFWxpa
	y5A3yj9wn7XayUZFZrX3W8CFZ8CrWUJ397C3yrGa4Fvan3CFykJ34xJa4aqayUJr18AF4x
	Za10qa9rtF1YqFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UCPfLUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7QWW1Gs3kyXBgQAA3A

The PF mailbox handler derives vf_id from the mailbox source function
index without checking it against the PF's VF range.  A malformed or
spoofed source index can make the registered PF mailbox callback index
vf_infos[] outside the allocated array.  Validate vf_id in
recv_pf_from_vf_mbox_handler() and reject vf_id 0 in the VF register and
unregister handlers.

This issue was found by a static analysis tool scan and has not been
reproduced at runtime.  Compile-tested only on x86_64 with an
allmodconfig-style build; no physical HINIC hardware or VF mailbox test
was performed.

Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
--- a/drivers/net/ethernet/huawei/hinic/hinic_hw_mbox.c
+++ b/drivers/net/ethernet/huawei/hinic/hinic_hw_mbox.c
@@ -338,7 +338,7 @@
 			     u16 *out_size)
 {
 	hinic_pf_mbox_cb cb;
-	u16 vf_id = 0;
+	u16 vf_id;
 	int ret;
 
 	if (recv_mbox->mod >= HINIC_MOD_MAX) {
@@ -347,14 +347,21 @@
 		return -EINVAL;
 	}
 
+	vf_id = src_func_idx - hinic_glb_pf_vf_offset(func_to_func->hwif);
+	if (vf_id < 1 ||
+	    vf_id > func_to_func->hwdev->nic_cap.max_vf) {
+		dev_warn(&func_to_func->hwif->pdev->dev,
+			 "Receive invalid VF id %u from src func %u\n",
+			 vf_id, src_func_idx);
+		return -EINVAL;
+	}
+
 	set_bit(HINIC_PF_MBOX_CB_RUNNING,
 		&func_to_func->pf_mbox_cb_state[recv_mbox->mod]);
 
 	cb = func_to_func->pf_mbox_cb[recv_mbox->mod];
 	if (cb && test_bit(HINIC_PF_MBOX_CB_REG,
 			   &func_to_func->pf_mbox_cb_state[recv_mbox->mod])) {
-		vf_id = src_func_idx -
-			hinic_glb_pf_vf_offset(func_to_func->hwif);
 		ret = cb(func_to_func->hwdev, vf_id, recv_mbox->cmd,
 			 recv_mbox->mbox, recv_mbox->mbox_len,
 			 buf_out, out_size);
--- a/drivers/net/ethernet/huawei/hinic/hinic_sriov.c
+++ b/drivers/net/ethernet/huawei/hinic/hinic_sriov.c
@@ -264,9 +264,10 @@
 	int err;
 
 	nic_io = &hw_dev->func_to_io;
-	if (vf_id > nic_io->max_vfs) {
-		dev_err(&hw_dev->hwif->pdev->dev, "Register VF id %d exceed limit[0-%d]\n",
-			HW_VF_ID_TO_OS(vf_id), HW_VF_ID_TO_OS(nic_io->max_vfs));
+	if (!vf_id || vf_id > nic_io->max_vfs) {
+		dev_err(&hw_dev->hwif->pdev->dev,
+			"Register VF id %d exceeds valid range [1-%d]\n",
+			vf_id, nic_io->max_vfs);
 		register_info->status = EFAULT;
 		return -EFAULT;
 	}
@@ -292,7 +293,7 @@
 
 	nic_io = &hw_dev->func_to_io;
 	*out_size = 0;
-	if (vf_id > nic_io->max_vfs)
+	if (!vf_id || vf_id > nic_io->max_vfs)
 		return 0;
 
 	nic_io->vf_infos[HW_VF_ID_TO_OS(vf_id)].registered = false;

