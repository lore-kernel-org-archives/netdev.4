Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829952;
	b=x3xkTfrv/RzJkh9KYpizdYF/5mRTuvWLoQbJ74f3KRkTbiTECj+xuFODBi3epGoMJ0yO
	 l14tnnh0amltTzzchUQpjJyQ5UHV6XlsE/Mf7G8Ch2wKQ0hoqT7AdKHulIu+c4p5yNEWT
	 RhL5mpLabmrdHA7DwjP5svPPM5pr0CVhinXti84PJD5mq5He/3AkdAuzUWQODilQIL8wX
	 iJHTnuhuBy9qTdsJhadCE502LV1/hl+LeiUzVROK1UZ+Umqaqa/2zgFG4PLclZN58bdkW
	 jMs4uLF0H1RX0N7TvHMLKFN+z3vVX/OFF2QwNzWYGy96CknxQs9Gs2lgY2OER2IedEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829952;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=l0GpCfpUjYgo1IG0zb7oaBu93BnUuVYFZ/XfeDI7aJc=;
	b=Qqfaks/WeUEQJrFC71/R+VcH/YxRw3f0Qfb1eclNyAod5Q/PXl7XEnnDQB0JbkOeVyhs
	 tDcf2hcZF4joonjvVaKOQf5kO+6Ql8BhCOECEn3Fm4BjpTDpEOLnTvYPNck8EMHAo1tc+
	 kZMP6oWeEUe4SbNxKnwJm5O9sEsRa/6fJ3GCecrfbzo66fElkAMfQmvYg0U4Lq54LbI5K
	 G9sPzWRlh1DSbohsWi2m4uOStcTQ+0oUheFX0hyfnG/EHNQveoREpLHys4zeK4Or6yItl
	 mCaI4CCbtw02nvtFf1MQcP8ls1EfXvEq8R/r34PBnqYi60kp1C97VNZafy/gTnCGqzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFBC6606A332
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 05:12:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFBC6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowAAHLUYmtShr6Z6BAA--.2313S11;
	Mon, 21 Dec 2026 13:12:29 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>
Cc: Mark Bloch <mbloch@nvidia.com>, Leon Romanovsky <leonro@nvidia.com>,
 netdev@vger.kernel.org
Subject: [PATCH] net/mlx5e: replace smp_mb__after_atomic() with smp_rmb() in
 __flow_flag_test()
Date: Mon, 21 Dec 2026 05:12:06 -0000
Message-ID: <179782992658.3852368.2380872140482444780@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:zQCowAAHLUYmtShr6Z6BAA--.2313S11
X-Coremail-Antispam: 1UD129KBjvJXoW7ZFyrGw15JFy8Cry7KF4rZrb_yoW8XFyrpF
	4kJryjqFZ7Xw18W397JrW8Xw4fCw4kK3s8uF4fZw1rX3sayay7Grn5Cay3CF15CrWUXF9I
	yw4xAwnrA3Z8Ja7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmEb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vE
	x4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52
	x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWU
	AwAv7VC2z280aVAFwI0_Cr0_Gr1UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrw
	CY1x0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_GrWl42xK82IYc2Ij64vIr41l4I8I3I0E
	4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGV
	WUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_
	Ar0_tr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1lIxAIcVCF04k26cxKx2IYs7
	xG6r1j6r1xMIIF0xvEx4A2jsIE14v26F4j6r4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4U
	JVWxJrUvcSsGvfC2KfnxnUUI43ZEXa7IU56KuUUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Replace `smp_mb__after_atomic()` with `smp_rmb()` in `__flow_flag_test()` (`drivers/net/ethernet/mellanox/mlx5/core/en/tc_priv.h`) because `test_bit()` is not an atomic RMW.

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `drivers/net/ethernet/mellanox/mlx5/core/en/tc_priv.h:190`

```c

static inline bool __flow_flag_test(struct mlx5e_tc_flow *flow, unsigned long flag)
{
	bool ret = test_bit(flag, &flow->flags);

	/* Read fields of flow structure only after checking flags. */
	smp_mb__after_atomic();
	return ret;
}

#define flow_flag_test(flow, flag) __flow_flag_test(flow,		\
						    MLX5E_TC_FLOW_FLAG_##flag)

```

Analysis:
LKMM combinator misbinding in `drivers/net/ethernet/mellanox/mlx5/core/en/tc_priv.h:190` (`__flow_flag_test`).

Verification:
Verified directly against the target source tree; full project build and hardware test were not executed in this environment.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_priv.h b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_priv.h
--- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_priv.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_priv.h
@@ -187,7 +187,7 @@
 	bool ret = test_bit(flag, &flow->flags);
 
 	/* Read fields of flow structure only after checking flags. */
-	smp_mb__after_atomic();
+	smp_rmb();
 	return ret;
 }

