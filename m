Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403053;
	b=DczgmWW5+zsDabEWQm4aNIlW6QAK5SaRiIUXrOv5g3qdkKqYgCLpkwRhm/RbF1aMFExt
	 JY/ZckJhqQT2/cTcyeEiDYGo1f4WhEH6YkGNtYPY6KpSz8MBSKiCWO8IbwfRUpIBJ0jyH
	 QrLWdF+jrbXCQl+Ezbhs1qiTGNwQ+joJgZosLeenrBdRCtKozp+UfOAqlWrg/kHZVGp5N
	 F4UdKo2g3QPdviDYn5IGB/S85xNLK1CcsqcVmPT0PhqiINCap8+Hmlutda6XgmysmHv4M
	 875Xp3k8jd+dPJbHXwZI5xwLG7mPpzA5dQUKS2vu84SIPicjDaNug/pYo7q8YbUnb7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aR9/bcMbVRNc6RFgbLw4QwL8J+Y+zFl3Le2n42tiIvg=;
	b=qMBT7jPgjLkKoETdXazaVKQJjTwyd1qXBWlY+IIxKS0NNUBPF1q3nMtiGkvUJ8c9tHZ9
	 UPG8eJrJL5h4f1Ynx6UyOQagJGXxU2mN9aME2GhfZ1NnBzI250ZgKkITIdO95tnrAJVyV
	 2FZymxr7YCfUDI8APa4CHlYtjYjMupenQw6CniuS8v/kGkaH35rHpG1eGmbx7LoQdGEWr
	 pd+v9HxnvwMYwdaL4W/Hgfb3D7Zo6INL5xu+uFa3EoMwbKGIs/HrrVwfQs6epoAn3TexS
	 cD/y7M9cUmwR2eoD3aaDyXQUWGjgzsWWXP1F8sAv/X7EBxk+wkVVvXcLpbjZ5TOaHQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGLcRRFz;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D9D606A692
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:37:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11D9D606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGLcRRFz
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so10747275e9.3
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 22:37:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797403050; x=1798007850; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aR9/bcMbVRNc6RFgbLw4QwL8J+Y+zFl3Le2n42tiIvg=;
        b=EGLcRRFzO5vyCFdgupfdskJgaCzWKb9oSNe/c/rlu1toFt5SePTTUCVeODNuRy+EGF
         /oV2ej6ejI+ZrJ0oLbYZV/tQnVyEhL/V+xj1W3efTOAyFbNJ6OBzPVdHmNIVI2fafW0b
         DkuM7QvkswegTJs7RJR84mPBpdW/DTJRTV8OQJoaA1seH9XHm5BqteGbwO5o1wDSLcVD
         RyjR/oS7qx6obX7HPcxlCb88zkfowSDzELy/NSoV90rBqGRlk24uGDXPp1Xg8Ng23zPw
         VerLGM/DZyXIitEnXLEpIGwHXZ5bI22NeBhAvj4XqE+phn7ZpKBCEedYs1A2rdgap4jp
         zjng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403050; x=1798007850;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aR9/bcMbVRNc6RFgbLw4QwL8J+Y+zFl3Le2n42tiIvg=;
        b=kZC2u38XO4SeW8GI++0L94VaLTMO1WEnITB7skQzOLBlavU4x0As0tFJDbAUJEYPmD
         LmzZlBoW8Yrtvbfh7IvLU0GJ8q6AVyW9rzMeRqg9CxUHxO/j5FkBFjWFkjVrzEVEQtoH
         +lmNXRTofLGbrNqOfw+WrvcM+dVZnNRPN2YFd0VB4iE7Fr5ViPCfDYgu3IdrvZVdyWVJ
         tkuCapcGq5fDXkKrCWDiBNtJ8MCDzb406PlL10s1FJxsR/oMjNmT2BJFWGlVC1O9WOJF
         4eYSMeoZvZO4t8hSE8c5Wy1kaxKl8rSXEhC5B9KqXC9CvlTbLASA/V8PA5tS3JUA25V0
         pvIQ==
X-Forwarded-Encrypted: i=1; AL+hErF0MHYDym5xH1/GBKSbKLG+P233+t06emOEspg7bKcaSSvoVgsyar77+ZdOKxMqAqc9jV+3lUA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZBYT4YGy5qzGuMUzR0Ytb/ak1FRYLEBIJoHdij6vDrrhKnnQx
	/UnZKBHvcvVE/pC0GG/JGioDnKDQNO9vx5Sy/GWfqzSO84pDiDK6ASmf
X-Gm-Gg: AZFdTZfQgoWqsWQJDLKpOPQvCopGOwEmITT3ZNIR0uaEBIsVCCbiH+DH6fIxeVMjBUG
	VsYIsJHAOgFqMY0e+omSJaHPYZDVeCnP//qipDxjrneDNKF+4AUBAj01q/dYH1+g4ZRyar0YYIN
	DaiOBAmHA7npZe5Yj4a1Hiy9ZLec0KWlBcmrO4ySlHEGlvNo/E6jhI/wwcRPoqu97G6HLbCEKP4
	QUUTH6bdlVi7AgQPUjmdmKqP7IBdSk4xsULJ5pv0Myz6vTRIST08BxegFFylK5p008tYMwbP11F
	kW5kj+UOqD/Z6z4rBUWAFEUcu5hatu7hoEYwIJ3CTs+t1oe37bA7rdLz2q094ajaepujqjC1j6c
	JPGWGjLuU5IgkHtlrlp+1RMSnBzgqzJdjGpW+5FJFaFPatMzcGqxyzJEN4uThAHIgLQ7rqs3y4q
	xbQ2XoERnIJ3tn5FgSszDjNZ3xffEnz8Ard3p+UDyWxAyX9X4+BKlaBxwx2b+Y/kP7bRiSq5rOK
	2mQKkl9FftqwjwFukPrgoVEgppnxxsWnP5NXrV8UsK9r05/vpqUPdpcCCJ4Ot6mDrIr6LKHL2xa
	rgOJUSm4c5a3ikKRPioHv/9FaoQ8m58M9trEXtMGdKInAeGaXJNmpX/2pi/X7KMgfJDw6QSEN27
	dfS5H8UVWRajV/HofcC78vh0Cf2fuJUG5jtf+Rzs3XfZYMoVtNA1g81IVAHkNPd1zWH2JI+L/bv
	sdXA==
X-Received: by 2002:a05:600c:1390:b0:4bc:39a6:e418 with SMTP id 5b1f17b1804b1-4bd936b9888mr21907985e9.28.1797403050438;
        Tue, 15 Dec 2026 22:37:30 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm135870945e9.8.2026.12.15.22.37.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:37:30 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH net-next v2 2/2] net: airoha: npu: attach passive devfreq scaling
Date: Wed, 16 Dec 2026 07:37:12 +0100
Message-ID: <20261216063717.1771359-3-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216063717.1771359-1-ansuelsmth@gmail.com>
References: <20261216063717.1771359-1-ansuelsmth@gmail.com>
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

The NPU can scale to different operating state from idle to normal to
turbo. Attach a passive devfreq that will scale the NPU frequency with the
CPU with the use of OPP table and opp-required properties.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/ethernet/airoha/airoha_npu.c  | 60 ++++++++++++++++++++++-
 include/linux/soc/airoha/airoha_offload.h |  3 ++
 2 files changed, 62 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ethernet/airoha/airoha_npu.c
index 4d3195eb00f7..107b2ed61273 100644
--- a/drivers/net/ethernet/airoha/airoha_npu.c
+++ b/drivers/net/ethernet/airoha/airoha_npu.c
@@ -12,6 +12,8 @@
 #include <linux/of_platform.h>
 #include <linux/of_reserved_mem.h>
 #include <linux/regmap.h>
+#include <linux/pm_opp.h>
+#include <linux/clk.h>
 
 #include "airoha_eth.h"
 
@@ -656,6 +658,62 @@ void airoha_npu_put(struct airoha_npu *npu)
 }
 EXPORT_SYMBOL_GPL(airoha_npu_put);
 
+static int airoha_npu_devfreq_get_cur_freq(struct device *dev, unsigned long *freq)
+{
+	struct airoha_npu *npu = dev_get_drvdata(dev);
+
+	*freq = clk_get_rate(npu->clk);
+
+	return 0;
+}
+
+static int airoha_npu_devfreq_target(struct device *dev, unsigned long *freq,
+				     u32 flags)
+{
+	struct airoha_npu *npu = dev_get_drvdata(dev);
+
+	return clk_set_rate(npu->clk, *freq);
+}
+
+static int airoha_npu_devfreq_get_dev_status(struct device *dev,
+					     struct devfreq_dev_status *stat)
+{
+	struct airoha_npu *npu = dev_get_drvdata(dev);
+
+	stat->busy_time = 0;
+	stat->total_time = 0;
+	stat->current_frequency = clk_get_rate(npu->clk);
+
+	return 0;
+}
+
+static struct devfreq_dev_profile airoha_npu_devfreq_profile = {
+	.target = airoha_npu_devfreq_target,
+	.get_dev_status = airoha_npu_devfreq_get_dev_status,
+	.get_cur_freq = airoha_npu_devfreq_get_cur_freq
+};
+
+static int airoha_npu_devfreq_probe(struct device *dev)
+{
+	struct airoha_npu *npu = dev_get_drvdata(dev);
+	struct devfreq *devfreq;
+	int ret;
+
+	npu->clk = devm_clk_get_optional_enabled(dev, NULL);
+	if (IS_ERR(npu->clk))
+		return dev_err_probe(dev, PTR_ERR(npu->clk), "failed to get clk\n");
+
+	ret = devm_pm_opp_of_add_table(dev);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to parse NPU freq thresholds\n");
+
+	npu->gov_data.parent_type = CPUFREQ_PARENT_DEV;
+	devfreq = devm_devfreq_add_device(dev, &airoha_npu_devfreq_profile,
+					  DEVFREQ_GOV_PASSIVE, &npu->gov_data);
+
+	return PTR_ERR_OR_ZERO(devfreq);
+}
+
 static const struct airoha_npu_soc_data en7581_npu_soc_data = {
 	.fw_rv32 = {
 		.name = NPU_EN7581_FIRMWARE_RV32,
@@ -804,7 +862,7 @@ static int airoha_npu_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, npu);
 
-	return 0;
+	return airoha_npu_devfreq_probe(dev);
 }
 
 static struct platform_driver airoha_npu_driver = {
diff --git a/include/linux/soc/airoha/airoha_offload.h b/include/linux/soc/airoha/airoha_offload.h
index 7589fccfeef6..ac776dc31487 100644
--- a/include/linux/soc/airoha/airoha_offload.h
+++ b/include/linux/soc/airoha/airoha_offload.h
@@ -6,6 +6,7 @@
 #ifndef AIROHA_OFFLOAD_H
 #define AIROHA_OFFLOAD_H
 
+#include <linux/devfreq.h>
 #include <linux/skbuff.h>
 #include <linux/spinlock.h>
 #include <linux/workqueue.h>
@@ -167,6 +168,8 @@ struct airoha_npu {
 #if (IS_BUILTIN(CONFIG_NET_AIROHA_NPU) || IS_MODULE(CONFIG_NET_AIROHA_NPU))
 	struct device *dev;
 	struct regmap *regmap;
+	struct clk *clk;
+	struct devfreq_passive_data gov_data;
 
 	struct airoha_npu_core {
 		struct airoha_npu *npu;
-- 
2.55.0

