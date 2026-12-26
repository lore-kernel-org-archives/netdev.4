Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798249891;
	b=g1N0lGBo+14SyUu67FLwmh93A0vdqDmjnWMqxFbgooif/3fAxrNJDz/sDogDqS2tqrYQ
	 aN1csHHC4nTIa5kYsiYatnk0Crf3PXoVnFFFAafzMnA6l8FPTi0rGvuuGVeXbypvxOov9
	 D86i73Zt+w/M9yuGuL3Io+WH1/fxT01rGpcBlGjD1N1MLDqmDFA7SR3lwSAbyCQeXg0Xp
	 BocIDuqqMV/55iOG3mRBO/cpafLDXyA5Et4tbw6aHPNiCvpim47CQJxHq1Ftb2nFBcZj1
	 Xqw7M7pjldPXCkCRhv3Gq6ITh8hHiLB0bsUkRSzYvHpYUmBdvFKgV/jkQG4CzTFs7jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798249891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qDNc7UTnt25RyUX5cM1o66VNC0x/YqeWFLS3rRhAxS4=;
	b=KiT4PY1dimOxSiyofWQ6duMipP1V9/xOvlEZTnViSblwQLtCdR8P7esxz3N2Q8AWu8LM
	 WBVNyL6SO53NsSgLL4+cxcj0eBczfauHKI3huAdyZOyoANtrvthFTcSvWZ24oOQkehoLK
	 P/0kB3mh7PlpE7TDPqX5lk2s4uVZ6VVmi5zjD4ZfkW+iVUELlwnFwWx+ZHSqViqrsXkAe
	 rRRYlPU49McLYS7DugGjCsaF8gxXijKCjIR9FbsO8RQOoJv6XAkTb4X21qghoSvnVIyXB
	 nHkLL9tz3mq6KH0nlabNyn0NZLsc3OI6U7k7nuFpTHhwDFBksR1UTCjpEsyntft1bSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jISCvetX;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA39F606A31F
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 01:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA39F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jISCvetX
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-38d397221d8so170642eec.1
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 17:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798249890; x=1798854690; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qDNc7UTnt25RyUX5cM1o66VNC0x/YqeWFLS3rRhAxS4=;
        b=jISCvetX13PE/bZp873l7Kc7E1HJ30Gvmu8CRuzTDhn3XxIzT90Ppdt9kS64oZ27Q4
         XdcFYJzIRoFLLBD+u3BFpvm4hFZOGPv2cUpoXJ+b+d70YQywzqOAGUnO8qAh/FvgJR8n
         SqF2bG/ASW+UPGjvGTIInSJgwOmYFtAxNYsfKpCG3bEadC4hJK/RiPqs/gGMubxZfRnM
         c6s4G+7BYk+k2ayeszbarrM1zmPQfh9nC4oaVW5Y1mGzmEgCcLwgG9mZCMDCX+ZmKZ9Y
         R7MzP0nokK+MI1J+9sqyuH1haeATKOZZYllLXXC7njawEBFFZqQFmtl1W0tCI7tEPuzl
         1VeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798249890; x=1798854690;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qDNc7UTnt25RyUX5cM1o66VNC0x/YqeWFLS3rRhAxS4=;
        b=NqN0yZZQ9JZkAcBMFVX4EldQirKS67yjZbIssAbutnDfXldzzQJ94P++LGl0bsnlju
         bL7UYLRkxFbv5hWCrPeptUwd1B117Yw7sludz8MgN9ZFv8tdcqmOgMy69DiqFnoxR+gg
         FQBoBRAfpF4U5hACiokOzabFzRGxRqLbWmStN+ko2ydXpdMQfB69sNlP4vCZujVNmB9I
         d5/44r/bzR80LDYMueF7oaTwxbefrj2yghu0Axz4BeIBYZt1clVT66PW+57ieAVxo6f1
         hxhQAAtSGHcXxD1IV1ANT/KRKfEbh8gSp0+Vrx/zmi/NBBST7nUOhj7VuSQURKkDu4mI
         NMiA==
X-Gm-Message-State: AB4q+uH7XefhG99gtlhJSZ8+lJ73HX6Xcxvrzv3l7qperIZFmUUBjbFF
	p6J1ENBbQ70dYG8f7mwEa5UshIDmOWnhR8Y4Evf8BW09YaFCA9IAPz8bFu0WAfPPnOY=
X-Gm-Gg: AZFdTZfQNCpnxMi5wNJDgCrXq3w7kcqfG2w7ic2Yvlt3ErhrgubPJbyHgXFp8ogNe+y
	BBLauuiQg+crRDkOfySUF6jJl5mEWeAQT4kCXrThA9a4Q6tklJ954ebDzUVnln7JwBtXHj9eoKi
	zCnTtrl9ew4dsCvtFfIxQ7+pShPz3mK5ScgF0zBdn+lU6hmLaHoLaLTrc53kc/+VA233wEEcuLM
	V7kM/9yQR3+QSslUFxnZX/GtK9f5nYo8BXlNIbvCKYnMvIuS8KjkBJblLyQZuLBqL3AONt+lSwY
	/I9bifA00fAOBMvBb/l/fdU9wV2XhrRcDsPdS/nh2bYcYR756knXYYgiFGnKkLs+06Lj/A+UM6L
	qKzxfQNmoC41fiV/IOlnU8SPEHDuiTcdE7rLWMRH3r5CRA9ul36aUss3/IXnHYZLRB5AsKZqb43
	q2XLwjJebb2ura1xEqQ0TAhwCfttBgi3uLfpxaHTHa1w+c3l1ASKR96X5eaoTw2tSVxfa1JKiWT
	et5zgDKhlwaWPIQVzQBQsjGisdCEKV3HxmDfRQ430Z84hHvxZhfEHuIUDUq1Shqie2P/iVm/toA
	EkUw89qUky2eb4t/CssR6HojRhSATYGqwAWidtxzz9xAoKrl+4gDFc9pYBcOl/e0AmiDm+LM6w5
	+
X-Received: by 2002:a05:693c:881a:20b0:38d:2f4f:52a6 with SMTP id 5a478bee46e88-38d2f4f56e0mr3191689eec.31.1798249889557;
        Fri, 25 Dec 2026 17:51:29 -0800 (PST)
Received: from server.lan ([103.213.4.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm24112674eec.12.2026.12.25.17.51.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 17:51:29 -0800 (PST)
From: Coia Prant <coiaprant@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew@lunn.ch,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	heiko@sntech.de,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	florian.bezdeka@siemens.com,
	Coia Prant <coiaprant@gmail.com>
Subject: [PATCH net 3/3] net: pcs: xpcs: rockchip: keep CSR clock always on
Date: Sat, 26 Dec 2026 09:51:10 +0800
Message-ID: <20261226015110.3693417-3-coiaprant@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261226015110.3693417-1-coiaprant@gmail.com>
References: <20261226015110.3693417-1-coiaprant@gmail.com>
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

The XPCS CSR clock (PCLK_XPCS) is currently runtime-PM gated when the
device is idle.  This breaks in-band AN and speed changes: after a
100M <-> 1000M switch the AN_INTR_STS register is no longer refreshed,
so the driver reports link down even though the SerDes PHY has
successfully renegotiated.

Despite its name, PCLK_XPCS is not merely an APB register-interface
clock.  On RK3568 the CRU exposes a single clock for the XPCS, which
feeds both the CSR interface and the core logic -- the AN state machine
lives in this domain.  Gating it does not just make register accesses
fail; it stops AN from making progress at all, which is why re-enabling
the clock later does not recover the stale AN_INTR_STS value.

The OEM driver keeps PCLK_XPCS enabled unconditionally.  Do the same:
grab the CSR clock with devm_clk_get_enabled() and drop the runtime PM
callbacks, leaving only system suspend/resume to keep PD_PIPE powered
for MAC WoL.

While here, fix one thing in the same file:

 - xpcs_rk_addr_format() returns a 20-bit address encoding, but is
   typed as ptrdiff_t.  That is semantically wrong (it is not a pointer
   difference), wastes half the width on 64-bit builds, and turns the
   subsequent `csr << 2` into a signed left shift.  Use u32: FIELD_PREP()
   already returns u32 and readl()/writel() take unsigned offsets, so
   the type chain now aligns end to end.

This bug has now cost three rounds of debugging.  First, the stmmac XPCS
lifetime refactoring, which took a whole night of chasing call traces
before the pcs_init/pcs_exit split even made sense.  Then the "PCLK_"
prefix, a historical misnomer from the CRU naming scheme -- a week of
bring-up when this driver was integrated, chasing this state machine,
and a guard lost in the immortalwrt refresh of the OOT patch, which let
the MAC clock be updated in-band on non-1000Mbps speeds and broke
in-band AN (out-band is not supported here); nobody runs a full
10/100/1000Mbps matrix on snapshots, so it slipped through.  Finally,
another weekend to find that the real cause was this clock all along.
My good friend, the chief developer of immortalwrt, has already fixed
this issue and sends his apologies (x).

Clearly the IETF has no protocol police, and the kernel community has no
naming police either:

    A clock misnamed, a developer in tears;
    two lines of salt for the names we trust.

And this is why AI will not replace hardware engineers -- this one was
debugged with AI assistance.  A joke, and a truth:

  - Whenever hardware engineers worry about being replaced by AI, they
    double the manual length -- always enough to blow AI's context
    window.
  - AI falls into the same traps -- the hardware engineer turns out to
    be a master of semantic deception and anti-debugging.

Fixes: b9e7cb89aac8 ("net: pcs: xpcs: add Rockchip RK3568 platform glue driver")
Signed-off-by: Coia Prant <coiaprant@gmail.com>
---
 drivers/net/pcs/pcs-xpcs-rk.c | 127 ++++++++++------------------------
 1 file changed, 38 insertions(+), 89 deletions(-)

diff --git a/drivers/net/pcs/pcs-xpcs-rk.c b/drivers/net/pcs/pcs-xpcs-rk.c
index fe6aee5b6382..aa58d25994a6 100644
--- a/drivers/net/pcs/pcs-xpcs-rk.c
+++ b/drivers/net/pcs/pcs-xpcs-rk.c
@@ -14,7 +14,6 @@
 #include <linux/clk.h>
 #include <linux/device.h>
 #include <linux/io.h>
-#include <linux/iopoll.h>
 #include <linux/math.h>
 #include <linux/mdio.h>
 #include <linux/module.h>
@@ -25,8 +24,6 @@
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
-#include <linux/pm_runtime.h>
-#include <linux/property.h>
 #include <linux/sizes.h>
 #include <linux/time.h>
 
@@ -37,48 +34,26 @@ struct dw_xpcs_rk {
 	struct mii_bus *bus;
 	void __iomem *reg_base;
 	struct phy *serdes_phy;
-	struct clk *csr_clk;
-	struct clk *eee_clk;
 	u8 eee_mult_fact;
 };
 
-static ptrdiff_t xpcs_rk_addr_format(int dev, int reg)
+static u32 xpcs_rk_addr_format(int dev, int reg)
 {
 	return FIELD_PREP(0x70000, dev) | FIELD_PREP(0xffff, reg);
 }
 
 static int xpcs_rk_read_reg(struct dw_xpcs_rk *pxpcs, int dev, int reg)
 {
-	ptrdiff_t csr;
-	int ret;
-
-	csr = xpcs_rk_addr_format(dev, reg);
-
-	ret = pm_runtime_resume_and_get(&pxpcs->pdev->dev);
-	if (ret)
-		return ret;
-
-	ret = readl(pxpcs->reg_base + (csr << 2)) & 0xffff;
+	u32 csr = xpcs_rk_addr_format(dev, reg);
 
-	pm_runtime_put(&pxpcs->pdev->dev);
-	return ret;
+	return readl(pxpcs->reg_base + (csr << 2)) & 0xffff;
 }
 
-static int xpcs_rk_write_reg(struct dw_xpcs_rk *pxpcs, int dev, int reg, u16 val)
+static void xpcs_rk_write_reg(struct dw_xpcs_rk *pxpcs, int dev, int reg, u16 val)
 {
-	ptrdiff_t csr;
-	int ret;
-
-	csr = xpcs_rk_addr_format(dev, reg);
-
-	ret = pm_runtime_resume_and_get(&pxpcs->pdev->dev);
-	if (ret)
-		return ret;
+	u32 csr = xpcs_rk_addr_format(dev, reg);
 
 	writel(val, pxpcs->reg_base + (csr << 2));
-
-	pm_runtime_put(&pxpcs->pdev->dev);
-	return 0;
 }
 
 #define ROCKCHIP_MMD_MII1	2
@@ -190,7 +165,8 @@ static int xpcs_rk_write_c22(struct mii_bus *bus, int addr, int reg, u16 val)
 	if (dev < 0)
 		return 0;
 
-	return xpcs_rk_write_reg(pxpcs, dev, reg, val);
+	xpcs_rk_write_reg(pxpcs, dev, reg, val);
+	return 0;
 }
 
 static int xpcs_rk_read_c45(struct mii_bus *bus, int addr, int dev, int reg)
@@ -218,7 +194,8 @@ static int xpcs_rk_write_c45(struct mii_bus *bus, int addr, int dev, int reg, u1
 	if (dev < 0)
 		return 0;
 
-	return xpcs_rk_write_reg(pxpcs, dev, reg, val);
+	xpcs_rk_write_reg(pxpcs, dev, reg, val);
+	return 0;
 }
 
 static struct dw_xpcs_rk *xpcs_rk_create_data(struct platform_device *pdev)
@@ -265,9 +242,10 @@ static int xpcs_rk_serdes_phy_poweron(struct dw_xpcs_rk *pxpcs)
 	int ret;
 
 	/*
-	 * The power domain is required and must be enabled, which allows us to
-	 * dynamically turn the CSR clock on/off using PM while keeping the PCS
-	 * powered on.
+	 * The XPCS lives in the PD_PIPE power domain. The domain must be
+	 * kept powered on while the driver is bound, otherwise any
+	 * register access triggers a synchronous external abort (SError)
+	 * on the SoC.  Mark it always-on for the lifetime of the device.
 	 */
 	ret = dev_pm_genpd_rpm_always_on(dev, true);
 	if (ret) {
@@ -328,46 +306,35 @@ static int xpcs_rk_init_res(struct dw_xpcs_rk *pxpcs)
 	return 0;
 }
 
-static void xpcs_rk_exit_clk(void *data)
-{
-	struct dw_xpcs_rk *pxpcs = data;
-	struct device *dev = &pxpcs->pdev->dev;
-
-	pm_runtime_force_suspend(dev);
-	clk_disable_unprepare(pxpcs->eee_clk);
-}
-
 static int xpcs_rk_init_clk(struct dw_xpcs_rk *pxpcs)
 {
 	struct device *dev = &pxpcs->pdev->dev;
+	struct clk *csr_clk, *eee_clk;
 	unsigned long rate;
 	u64 mult;
-	int ret;
 
-	pxpcs->csr_clk = devm_clk_get(dev, "csr");
-	if (IS_ERR(pxpcs->csr_clk))
-		return dev_err_probe(dev, PTR_ERR(pxpcs->csr_clk),
-					 "Failed to get CSR clock\n");
-
-	pxpcs->eee_clk = devm_clk_get(dev, "eee");
-	if (IS_ERR(pxpcs->eee_clk))
-		return dev_err_probe(dev, PTR_ERR(pxpcs->eee_clk),
-					 "Failed to get EEE clock\n");
-
-	ret = clk_prepare_enable(pxpcs->eee_clk);
-	if (ret) {
-		dev_err(dev, "Failed to enable EEE clock\n");
-		return ret;
-	}
+	/*
+	 * The CSR clock (PCLK_XPCS) must stay enabled at all times.
+	 *
+	 * The XPCS AN state machine and link status registers are
+	 * refreshed by this clock.  If it is gated while the link is
+	 * up, the in-band AN result and any subsequent speed change
+	 * are not latched into AN_INTR_STS, and the driver will
+	 * report link down after a 100M <-> 1000M switch even though
+	 * the SerDes PHY has renegotiated successfully.
+	 *
+	 * Matches the Rockchip OEM driver, which keeps PCLK_XPCS on
+	 * unconditionally.  Do not switch this back to runtime PM.
+	 */
+	csr_clk = devm_clk_get_enabled(dev, "csr");
+	if (IS_ERR(csr_clk))
+		return dev_err_probe(dev, PTR_ERR(csr_clk),
+				     "Failed to get/enable CSR clock\n");
 
-	pm_runtime_set_suspended(dev);
-	pm_runtime_enable(dev);
-
-	ret = devm_add_action_or_reset(dev, xpcs_rk_exit_clk, pxpcs);
-	if (ret) {
-		dev_err(dev, "Failed to register devm for xpcs_rk_exit_clk: %d\n", ret);
-		return ret;
-	}
+	eee_clk = devm_clk_get_enabled(dev, "eee");
+	if (IS_ERR(eee_clk))
+		return dev_err_probe(dev, PTR_ERR(eee_clk),
+				     "Failed to get/enable EEE clock\n");
 
 	/*
 	 * Compute the multiplier for the EEE clock so that
@@ -385,7 +352,7 @@ static int xpcs_rk_init_clk(struct dw_xpcs_rk *pxpcs)
 	 * threshold where DIV_ROUND_CLOSEST_ULL() would return 0 and the
 	 * subtraction below would underflow.
 	 */
-	rate = clk_get_rate(pxpcs->eee_clk);
+	rate = clk_get_rate(eee_clk);
 	if (!rate)
 		return dev_err_probe(dev, -EINVAL, "Invalid EEE clock rate\n");
 
@@ -552,22 +519,6 @@ struct dw_xpcs *xpcs_rk_create(struct device *dev, struct device_node *pcs, int
 }
 EXPORT_SYMBOL_GPL(xpcs_rk_create);
 
-static int xpcs_rk_pm_runtime_suspend(struct device *dev)
-{
-	struct dw_xpcs_rk *pxpcs = dev_get_drvdata(dev);
-
-	clk_disable_unprepare(pxpcs->csr_clk);
-
-	return 0;
-}
-
-static int xpcs_rk_pm_runtime_resume(struct device *dev)
-{
-	struct dw_xpcs_rk *pxpcs = dev_get_drvdata(dev);
-
-	return clk_prepare_enable(pxpcs->csr_clk);
-}
-
 static int xpcs_rk_system_suspend(struct device *dev)
 {
 	/*
@@ -588,10 +539,8 @@ static int xpcs_rk_system_resume(struct device *dev)
 	return 0;
 }
 
-static _DEFINE_DEV_PM_OPS(xpcs_rk_pm_ops,
-			  xpcs_rk_system_suspend, xpcs_rk_system_resume,
-			  xpcs_rk_pm_runtime_suspend, xpcs_rk_pm_runtime_resume,
-			  NULL);
+static DEFINE_SIMPLE_DEV_PM_OPS(xpcs_rk_pm_ops,
+				xpcs_rk_system_suspend, xpcs_rk_system_resume);
 
 static struct platform_driver xpcs_rk_driver = {
 	.probe = xpcs_rk_probe,
-- 
2.47.3

