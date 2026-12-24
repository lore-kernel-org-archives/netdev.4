Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=47.88.81.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798111686;
	b=IjmdZ4bbfuP5m3jaSASKrAhCAPNZXIdh5m0dIH2/yxY7Pgpc6L7KCzt58U8ptpLVu7ug
	 U8yWISn+xsCwfYwpGrd0Bd9qs2gFYGbFUjqqUBmAdz07KVleq8U6+yIO8aQUMiXtGBbf/
	 ay3HxTUU7vuu9WLHXZBImJ87XwF2axv1k/vgjEwEMNgJAzAPohcQ3vd957W4hHMetm2mg
	 izszAt+nk+gBnfFNRimSZhT6GVm2R/lXKvd/44+plp7CMbRSGZEugE0rAI/supAnnhc1E
	 0/4p5DP6Yy9YzM9thJASO9aZUo+bh/d2aUNo+vnjMQsJd8vQpZJSu1uO199pUkKoOmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111686;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=Z6c1jcYqHgRfoCvqQ+A3N2WnXw8yZ0hniet1yh/oowk=;
	b=U3xT5M8MJuywtnnPdNre6fe+xF7+wbQqiICrolpIKT66xQrqjdZvg25BVqG7FMpgrpz2
	 3Ik3hurcZkZdwAGEKQIz2I7ZkdhXt6+kAYx3aiNbfO79f/sHbTBZXK/XtAMigIBKfOWK4
	 CtwfJZ5SnI1SCgi9yDVklS00EcuHxDGjUrMT/ihgnx3ICTeHFLbNrJiMpgPqyeGGLwFVO
	 wJwpUmEGy6VlrwBjsfFUjtOAX+6khBigGwuSYQy38vEyCDmuYEb13/CpkERNpJwCbKv2C
	 nEkPlRGRk5av2WfsCfK6Z8mcF9YGHz+RJ45CfkkovA6+fm+F5KlnXgBmK6oj603IrUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=VynbzXlM;
	arc=none smtp.remote-ip=47.88.81.211
Received: from mail-m81211.netease.com (mail-m81211.netease.com [47.88.81.211])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B18AA606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 11:28:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B18AA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=VynbzXlM
Received: from localhost.localdomain (unknown [61.154.14.87])
	by smtp.qiye.163.com (Hmail) with ESMTP id 722146175;
	Thu, 24 Dec 2026 19:27:52 +0800 (GMT+08:00)
From: Shawn Lin <shawn.lin@rock-chips.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	Jakub Kicinski <kuba@kernel.org>
Cc: linux-rockchip@lists.infradead.org,
	netdev@vger.kernel.org,
	Marius Dinu <marius@psihoexpert.ro>,
	Heiko Stuebner <heiko@sntech.de>,
	Coia Prant <coiaprant@gmail.com>,
	Eric Dumazet <edumazet@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Shawn Lin <shawn.lin@rock-chips.com>
Subject: [PATCH v2] net: pcs: xpcs: rockchip: fix RK3288 regression from PM_GENERIC_DOMAINS
Date: Thu, 24 Dec 2026 19:27:37 +0800
Message-Id: <20261224112737.1381154-1-shawn.lin@rock-chips.com>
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
X-HM-Tid: 0aa2a7ceb9ad03a4kunm71cfce7cca02f
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZH0hLVh0ZTxhCTkpLGRpPQlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ0xZV1kWGg8SFR0UWUFZT0tIVUpLSU
	JDQ0xVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=VynbzXlMlX+tbKVIYV6yUjD1+h41M4qWJQIem2yBG/WLPeHbEqJsxcK6YIfIyHDDKZ9EfhmOxJfc/qt6qWBYIDILQHANG5paeUBDLzJIXHt2iRc9DnPmyzHg5GYSFiH+pK772AliHSAxyou6MLCRyhZ8ysh3rSL32Jn0IHrYoNs=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=Z6c1jcYqHgRfoCvqQ+A3N2WnXw8yZ0hniet1yh/oowk=;
	h=date:mime-version:subject:message-id:from;

PCS_XPCS_ROCKCHIP selects PM_GENERIC_DOMAINS if PM. Since
DWMAC_ROCKCHIP now selects PCS_XPCS_ROCKCHIP on all Rockchip platforms,
enabling DWMAC on 32-bit RK3288 turns on PM_GENERIC_DOMAINS and
PM_GENERIC_DOMAINS_OF.

RK3288 has no usable genpd provider because ROCKCHIP_PM_DOMAINS depends on
HAVE_ARM_SMCCC_DISCOVERY, while RK3288 uses rockchip,rk3066-smp instead of
PSCI. All devices with power-domains then fail to attach to a domain and
fail probe when CONFIG_MODULES=n:

  rockchip-rga ff920000.rga: ignoring dependency for device,
  assuming no driver
  ...
  panfrost ffa30000.gpu: ignoring dependency for device,
  assuming no driver

Drop the select from PCS_XPCS_ROCKCHIP instead of pulling genpd in. The
driver only uses dev_pm_genpd_rpm_always_on(), which has a stub returning
-EOPNOTSUPP when CONFIG_PM_GENERIC_DOMAINS is disabled, so no Kconfig
dependency is needed. RK356x still gets PM_GENERIC_DOMAINS from
ROCKCHIP_PM_DOMAINS, which provides the PD_PIPE domain the XPCS requires.

On RK3288, DWMAC_ROCKCHIP still selects PCS_XPCS_ROCKCHIP and builds the
glue driver, but it no longer forces genpd on. If the XPCS device is never
instantiated the driver simply never probes; if it is probed without genpd,
dev_pm_genpd_rpm_always_on() fails and probe exits cleanly.

Fixes: b9e7cb89aac8 ("net: pcs: xpcs: add Rockchip RK3568 platform glue driver")
Reported-by: Marius Dinu <marius@psihoexpert.ro>
Closes: https://lore.kernel.org/linux-rockchip/ayqmOrAOREbtzgdZ@GRAPHRT/
Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>

---

Changes in v2:
- Only drop the PM_GENERIC_DOMAINS select from PCS_XPCS_ROCKCHIP instead of
  adding a Kconfig dependency, a conditional select and an xpcs_rk_create()
  stub.

 drivers/net/pcs/Kconfig | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/net/pcs/Kconfig b/drivers/net/pcs/Kconfig
index 108d47257bee..19ae5af2335a 100644
--- a/drivers/net/pcs/Kconfig
+++ b/drivers/net/pcs/Kconfig
@@ -27,7 +27,6 @@ config PCS_XPCS_ROCKCHIP
 	tristate "Rockchip XPCS controller support"
 	depends on OF && (ARCH_ROCKCHIP || COMPILE_TEST)
 	select GENERIC_PHY
-	select PM_GENERIC_DOMAINS if PM
 	help
 	  Support for XPCS controller on Rockchip RK356x SoC.
 
-- 
2.25.1

