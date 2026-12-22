Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953847;
	b=UXe319zoqxmtDQfSiYsiejoJM6JSWzvMHgnnSPQD9WrWT/1I2wps51edV4opA5sFzu5t
	 k9DjbiVn4oAzLg92iy6hLOxBMEG4iCAgtxCxfl7VVG2ZWN5g4/+BS0psbgOp3xqgBQdi/
	 +X/uwrjCS4FOH4VUbDq8dQFXBFB2xvCm1fK6DnAo+OKrcknmUce451CwUsRPALV01Pn0e
	 vhnnig9o2JB4Qo1TCB4VgC0/RM+VCm+cwn6A4F2JpciE8r1J6s64EdEzbB74fJ858RuaX
	 k76WwYW4hZBs5Nn7Ud4nkKFMoDHE99fzZd2KU61bjoSDYNGwdIGbA0u4YE32RwA3KRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m7rao81lVSAjsTaTLGtRqCGoWIYBZ99+YpjqlWhcgVI=;
	b=rP4Z4/AEGF6iAZN73swdVIf6A8Jvj10MSoQ6NoGUH7Qq7aVdmmIpvH2xSYwvyCnHrZB1
	 GS87N26ppqF7vULNEXyVGtBKZuLiklzN8qgRdoQWx0tJeB5AKaF9XOZBt1/g7eslnjbA5
	 O6TFPdv5Xc1xsXteZMZQRxCf/FmjDEwLeLSRYptXQfBfq2OKVRh+viwf+L1BNhVUYxC0W
	 Ij2N9L3De3t3VBQrusqKF39l6JjYtbRs7weeLj3ZU5PH2pqN+Tv2G/ZFc3xIsXuedz8I0
	 Oivf4F09ClXb1GcCMBUkZdmySYrydrraoQjiekg4NBeZtf1pc6S6vimCjLkoQc+XCEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBmYXJ1b;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8220C606A692
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 15:37:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8220C606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBmYXJ1b
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso562384f8f.2
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 07:37:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797953846; x=1798558646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m7rao81lVSAjsTaTLGtRqCGoWIYBZ99+YpjqlWhcgVI=;
        b=kBmYXJ1bkALx5ru9e2wnBOnIH5x0dgvRWqEpTXaGGdVYdlxW57q/iyvjJUaKhhFav1
         aG0RfTFxeO0uJHdUR/xuZkwGBttLSmtlyf8dbaRxMIM782HiAhb6fLnfg4sSg65R2dN7
         T6iZGhy6ozZszdgBjm9OYgZAmBIoov3T6mRpphQ+N4PgjoUROXvcfl47bvn5yui0PVLr
         ManEDeD3pQs+4Eac3y28fLrR8hhpz154uuKiX+p6OerkCKloVNt5OAos2sApPdKwOg5h
         Cli+AUgUieKYjl05pPyr9l2737LbbeXzEWziiKQwLWCs2byZtji/AZAk0GUWcEk2HcNV
         kLhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953846; x=1798558646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m7rao81lVSAjsTaTLGtRqCGoWIYBZ99+YpjqlWhcgVI=;
        b=PZaU+ttBuraGe9hodJO7JedZVVudXIsMZs/k9QyQKO71O51zPNfXLcaK2gxv8+2D6t
         RvMOhSxB3icw771CqjOaCbwU8+UtSIkLsfZKCs4KM/KHdBDKoZvx8DCeAyZUEcIt/ZIa
         6lbyaBVbLDcF0FxlIVHtqwByniJArrqy/V8G/S+BSgImHdkO/7DO5hKGboMpDeTUzU1G
         4zYdkdDXfegYHPD75ojvDDvMP8gL28E1EZwWauufliqtjTr9amh3K1HjYbDCbkPJf055
         t+0dwjU3hsw2KGRn7oIXsCmtLuTiT4CywgymUvcX2VWahe0NI8sXDDZoDBs2pmes6GgG
         I5dw==
X-Forwarded-Encrypted: i=1; AL+hErGnl5vO+AgHnL0qpqH0KRXWOAp9yEzFts01BwBNjSWN8PMiB8f5aPOJTYSdOGuwxo8cpR9UiFw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3C/qKqd9FkWi8j6AzmaSpiuFQwbrWWuVaIbH5aNKA8CIwQrQC
	pMhGRAu3aVgw+Lv1L0l5x3gibH+hj6ijmJY0plLOtb0nSuq8pFyH5ks8
X-Gm-Gg: AZFdTZedBJ0FHTp7X+/+8dFv2EJ5foi0kadD1gZ1LcZezWuxz7EakbKOP5LS0piPSBL
	It1HQrkMYukUPGZKp8T+NphM3M0EvCwCjbaM2xstZtwiNYlq2RlBZBZYAPHRuuExYS8iy3npWtS
	PyScig1+d+hTZF35JvGkucClfMX7UtN/CTpjbbO8RgZ0+tyO7Zf0KAV/X0D564kjQw7J0Pw5cz5
	mw2VW2c/NSt4H3RCFc7Ze/pQnPi8AkyNg/EjHgcAHyOzYjvZYJjElSkuxzDb9w2V1cH7IyVJSVM
	RnYJcv4sZw1BEzP4ILS5UHGTmxkKMuAlYxvXCB4RZz6g6tlucFNGwUGwG8v4Ix7UzcA5z+dnDkN
	v1xRVs32yYmVK6f+5W29u8sh8VP5KkhtKyXWrP1r+AgI1oO37QTBmkAwDKCA/ZV5HtgaHqtO/pt
	x1rCbK/JwN7Hbd7DhMlqpnD9ooos+eBfYvMr02onzeQ7geM/UMWDXBwrf+2BPQYjcknVKWYtj4x
	bOzFUqUl08r3YDmvfUDrgfITHvQKCg7aPwXpSgz/XHmal5PAeFNdJkgRr7J6T9O63m6+xxqoirw
	D7ZZwpM/z4aVVCtoW72eJ0j75AK+ARmgv9MoZgFyocxqEjFv7w9zcrxLS8yaxGaCz3dxkbVUwFo
	lotroW8LdjFJBVuYjDwXhrgSLrN8NH7XbHFXWEkRHVtiSI+DPlhDt5gp9k5dv6t0K
X-Received: by 2002:a05:600c:3b2a:b0:4bc:9068:fc5b with SMTP id 5b1f17b1804b1-4bdcf8bfc8amr46833865e9.17.1797953845894;
        Tue, 22 Dec 2026 07:37:25 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (ip157-104-231-195.pool-bba.aruba.it. [195.231.104.157])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm251430705e9.9.2026.12.22.07.37.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:37:25 -0800 (PST)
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
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Cc: Christian Marangi <ansuelsmth@gmail.com>
Subject: [PATCH net-next v3 2/2] net: airoha: npu: attach passive devfreq scaling
Date: Tue, 22 Dec 2026 16:37:09 +0100
Message-ID: <20261222153711.369425-3-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222153711.369425-1-ansuelsmth@gmail.com>
References: <20261222153711.369425-1-ansuelsmth@gmail.com>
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
 drivers/net/ethernet/airoha/airoha_npu.c | 116 +++++++++++++++++++++++
 1 file changed, 116 insertions(+)

diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ethernet/airoha/airoha_npu.c
index 4d3195eb00f7..b6ca13d05b96 100644
--- a/drivers/net/ethernet/airoha/airoha_npu.c
+++ b/drivers/net/ethernet/airoha/airoha_npu.c
@@ -5,6 +5,7 @@
  */
 
 #include <linux/devcoredump.h>
+#include <linux/devfreq.h>
 #include <linux/devm-helpers.h>
 #include <linux/firmware.h>
 #include <linux/platform_device.h>
@@ -12,6 +13,8 @@
 #include <linux/of_platform.h>
 #include <linux/of_reserved_mem.h>
 #include <linux/regmap.h>
+#include <linux/pm_opp.h>
+#include <linux/clk.h>
 
 #include "airoha_eth.h"
 
@@ -118,6 +121,12 @@ struct airoha_npu_soc_data {
 	struct airoha_npu_fw fw_data;
 };
 
+struct airoha_npu_devfreq {
+	struct clk *clk;
+	struct devfreq_dev_profile profile;
+	struct devfreq_passive_data gov_data;
+};
+
 #define MBOX_MSG_FUNC_ID	GENMASK(14, 11)
 #define MBOX_MSG_STATIC_BUF	BIT(5)
 #define MBOX_MSG_STATUS		GENMASK(4, 2)
@@ -656,6 +665,104 @@ void airoha_npu_put(struct airoha_npu *npu)
 }
 EXPORT_SYMBOL_GPL(airoha_npu_put);
 
+static void airoha_npu_devfreq_release(struct device *dev, void *res)
+{
+	dev_pm_opp_of_remove_table(dev);
+}
+
+static int airoha_npu_devfreq_get_cur_freq(struct device *dev, unsigned long *freq)
+{
+	struct airoha_npu_devfreq *ctx;
+
+	ctx = devres_find(dev, airoha_npu_devfreq_release, NULL, NULL);
+	*freq = ctx ? clk_get_rate(ctx->clk) : 0;
+
+	return ctx ? 0 : -ENODEV;
+}
+
+static int airoha_npu_devfreq_target(struct device *dev, unsigned long *freq,
+				     u32 flags)
+{
+	struct airoha_npu_devfreq *ctx;
+	unsigned long rate = *freq;
+	struct dev_pm_opp *opp;
+	long rounded_rate;
+	int ret;
+
+	ctx = devres_find(dev, airoha_npu_devfreq_release, NULL, NULL);
+	if (!ctx)
+		return -ENODEV;
+
+	opp = devfreq_recommended_opp(dev, &rate, flags);
+	if (IS_ERR(opp))
+		return PTR_ERR(opp);
+	dev_pm_opp_put(opp);
+
+	rounded_rate = clk_round_rate(ctx->clk, rate);
+	if (rounded_rate < 0)
+		return rounded_rate;
+	if (rounded_rate != rate)
+		return -EINVAL;
+
+	ret = clk_set_rate(ctx->clk, rate);
+	if (ret)
+		return ret;
+
+	*freq = clk_get_rate(ctx->clk);
+	return *freq == rate ? 0 : -EIO;
+}
+
+static int airoha_npu_devfreq_get_dev_status(struct device *dev,
+					     struct devfreq_dev_status *stat)
+{
+	stat->busy_time = 0;
+	stat->total_time = 0;
+
+	return airoha_npu_devfreq_get_cur_freq(dev, &stat->current_frequency);
+}
+
+static const struct devfreq_dev_profile airoha_npu_devfreq_profile = {
+	.target = airoha_npu_devfreq_target,
+	.get_dev_status = airoha_npu_devfreq_get_dev_status,
+	.get_cur_freq = airoha_npu_devfreq_get_cur_freq,
+};
+
+static int airoha_npu_devfreq_probe(struct device *dev, struct clk *clk)
+{
+	struct airoha_npu_devfreq *ctx;
+	struct devfreq *devfreq;
+	int ret;
+
+	if (!clk || !IS_ENABLED(CONFIG_DEVFREQ_GOV_PASSIVE) ||
+	    !IS_ENABLED(CONFIG_CPU_FREQ))
+		return 0;
+
+	ctx = devres_alloc(airoha_npu_devfreq_release, sizeof(*ctx), GFP_KERNEL);
+	if (!ctx)
+		return -ENOMEM;
+
+	ret = dev_pm_opp_of_add_table(dev);
+	if (ret) {
+		devres_free(ctx);
+		if (ret == -ENODEV)
+			return 0;
+		return dev_err_probe(dev, ret, "failed to parse NPU freq thresholds\n");
+	}
+
+	ctx->clk = clk;
+	ctx->profile = airoha_npu_devfreq_profile;
+	ctx->profile.initial_freq = clk_get_rate(clk);
+	ctx->gov_data.parent_type = CPUFREQ_PARENT_DEV;
+	/* The governor can invoke the callbacks during registration. */
+	devres_add(dev, ctx);
+	devfreq = devm_devfreq_add_device(dev, &ctx->profile, DEVFREQ_GOV_PASSIVE,
+					  &ctx->gov_data);
+	if (IS_ERR(devfreq))
+		return dev_err_probe(dev, PTR_ERR(devfreq), "failed to add devfreq\n");
+
+	return 0;
+}
+
 static const struct airoha_npu_soc_data en7581_npu_soc_data = {
 	.fw_rv32 = {
 		.name = NPU_EN7581_FIRMWARE_RV32,
@@ -699,6 +806,7 @@ static int airoha_npu_probe(struct platform_device *pdev)
 	struct airoha_npu *npu;
 	struct resource res;
 	void __iomem *base;
+	struct clk *clk;
 	int i, irq, err;
 	u32 val;
 
@@ -711,6 +819,10 @@ static int airoha_npu_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	npu->dev = dev;
+	clk = devm_clk_get_optional_enabled(dev, NULL);
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk), "failed to get clk\n");
+
 	npu->ops.ppe_init = airoha_npu_ppe_init;
 	npu->ops.ppe_deinit = airoha_npu_ppe_deinit;
 	npu->ops.ppe_init_stats = airoha_npu_ppe_stats_setup;
@@ -776,6 +888,10 @@ static int airoha_npu_probe(struct platform_device *pdev)
 	if (err)
 		return err;
 
+	err = airoha_npu_devfreq_probe(dev, clk);
+	if (err)
+		return err;
+
 	err = airoha_npu_run_firmware(dev, base, &res);
 	if (err)
 		return err;
-- 
2.55.0

