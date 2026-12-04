Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410399;
	b=MzohH9AuOa66rs6taM+BNidMOAH8aq/PR1M5/yMwJQtQt5NKXldhDaK+w/T98iQ6LsgU
	 FKVwHMSo9gU12Yjx556uofxhqSWdQj7Hym7bo4V1dqMmUzPLLMk5Ls+D5RENMctNyLHw9
	 CFPtqu5cr8O3qNEvSXva9I8aaiUyg8y+7gDO9k/LnK9HwqDZZVmJ07+VOERODH1uPoxux
	 3a+XqrXlwWBxflA23Wv5E8IJaF4sprM2E6iIYeOuyV+p8XzgkGUbf3m/ww/YnAAePkkfQ
	 +WWhZu3vQPRg+LyZQwmhSeQYIqmWhHtpk4CVrtZFMSjpsO5XFXHYjZEiF4+Iom/WEvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Sqi+ajOOgB/eik33inC6A7IJ2WNsXV1FvgA01ooCrkM=;
	b=RYiLO45nFc/b4JpkKe0TtVnAdFoL2Z3sxHPh21hYSaItr6w7c9vaNU227Sg0T/no8GrI
	 LbrWGaff9e8B7tblpHL/BUA2qZ2zB+yQ53kCc+5keCNZVvXLnHV4ZaZ/ew5IW88D9EYte
	 HO0wyUFzdrEao8O38HzqMXjIt/w9s7N6MxAbZKR4IYKEazKI+5brVZ5vZNL5ZN0pfkrCC
	 4k0Zq8UMfYMQxK5iRx2bhaH7Sz4n99yKcJ7YZKya2T0xLungR9snEq8dMgxfKDsnnU+qW
	 Xg0QRqzwQ2F5sD8WZUsDIrQSX3hbWo8Ye4oeP4CMByEELiWWxIRHtVz3jvpTpqVu8HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dAB538MR;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2501606A32D
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 18:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2501606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dAB538MR
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so11651275e9.3
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 10:53:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410397; x=1797015197; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sqi+ajOOgB/eik33inC6A7IJ2WNsXV1FvgA01ooCrkM=;
        b=dAB538MRbE4BAGEZYYD8kHUN7g5J9wIgnf5Eb/yg5oUFe+HbYq0ZGyE1e7kxDFvP/5
         LNE45m/2MadjKxrPoYYXBVhe4vn1g234iLHA1TjbBtFJlnRQrDev9EMYo7qJOfaubxll
         qBoVTc9BHVzSIP6zWKTGERbEcTVlJLgp/e0a1QqmmJKBKQOUg28Z1Q7SSEGANFGNikqG
         PQFQp87jxb/mIUNDVfcZRCKlOCq7uDoSwXY0X0XVSwdK7BWAUcm8qBfCHOrkOfb38LJf
         dZiOTdMzbm4prPFIWsbjAVtoXUQxMKy+lbj9nSzzIOlKAbZ06VFnzSNhbLCWpy+KEdzQ
         lSAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410397; x=1797015197;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sqi+ajOOgB/eik33inC6A7IJ2WNsXV1FvgA01ooCrkM=;
        b=Rt3W+OkBrWFrEZI0EFP953adrGS5akg0t1GhT39hk5BJlYj5BDOjm5FisovfJaYJXk
         d6JAMef4FvzOF0oZvIGJ/e8Say0LIS+HNOxYMlPtjsQT76eniPIwczkd5qhKGqwDKWAV
         Phuhle0gQFCIvjZaBiW3hOrHFSd9GoF9sQ6Z1Pkl5pDK4fKAwnb/FaugZ0lOp1aa0WIL
         GC8SCfTYDKRicbCZVNV9Wn/qIUKtyqRAweM8jAck3GPiaqStnad1fEw6FkB9UC7vSzJZ
         mMLUd7dgxT1lFADK8PFWBVJqP3xFdDLoRddcrDqaH10aCsWIL+eODCAKH8H8Qx58AAFm
         Yyuw==
X-Forwarded-Encrypted: i=1; AL+hErE66jzaHhuGkZ/esbTsWjn4aYJpG1w0eR0+/AZnOY99ki2EjXQd4Of+iXRzVHzqkjFLJCtEtAI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+xH+pE5uPRj4Syh2ilxzBaBQrO25tty84rb1ojWnIgvuQ8bAKB
	VP6r0jAQc5Yr6jwYFyofAPa41LcKQK1tC3Nu+P4Ws4EwVEHw5xVvhFxR
X-Gm-Gg: AZFdTZcnOMJAlTf9KcpjH8xwtnYHX9ScyRoh5E/Tvfe6QDrFftj+HECdewKNsuRml2m
	/TRuhm445ZAXKge6Z2xCgUq+Nb5N2BMySGFHL/EnNLeRZJV1dEeMS9ZH2cVwyDsLntcPwIxwl8b
	ts1yGdORoH7gO9BP8/jvSzsZ04P98AI1mjJFSgkh4l43P+m65l9GZmkb2xlC9OzQqHfipw2ewEY
	jUn0ICjdmqjH7zERYAPYaqs771mb2vgLIWHe55pkechUB9G1RsdJAg4Lo1j2vYwqBWMraMBDFTb
	9W/RIysW/12LAHEty6fUIlq0gm+5+5trRLI3PbKbJ8GT3JMxbmqBP176brNZD91EZer7TshIRUD
	3EgQLQ1hyLLduisd237gI69gOYQU89Xedo+WDlyaY5Z7dWuy55VzPLi8ronsTUF/qur+a9BQn7U
	DXuLbdTOh86naampl3jbuDO+oYEaK4V6tsxY5bFgQ4nh9/AHtEekqDCqR6fxqqX8Ss4Wf1S8AkM
	c92lRy6Qnbdj4U8PwbYdZJbfVkC0JGsC1PlE1Oh7R1EiB/n041li8UNWjkWlgPE4gsBmRyEK/m+
	E3PhO9nJj5Kh6p9JYIHsECF5BXOFwdWG+jqn/slzJ1udGd8bLUMUKRi2uO/MP+JVcnGoLpcQInj
	KbMCgcUCn523/bqJqySvht41eyEIqkpT7VJQyZnGDfsmT8ZgmIhi8XA==
X-Received: by 2002:a05:600c:4514:b0:4bb:7571:5743 with SMTP id 5b1f17b1804b1-4bbeb8bf3a0mr58964565e9.27.1796410397185;
        Fri, 04 Dec 2026 10:53:17 -0800 (PST)
Received: from varodek-gpd-pocket-4.tailae96b8.ts.net (mob-194-230-144-43.cgn.sunrise.net. [194.230.144.43])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25cd84sm70336315e9.3.2026.12.04.10.53.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:53:16 -0800 (PST)
From: Vaibhav Gupta <vaibhavgupta40@gmail.com>
To: Bjorn Helgaas <helgaas@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Bjorn Helgaas <bjorn@helgaas.com>,
	Saeed Mahameed <saeedm@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Tariq Toukan <tariqt@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Vaibhav Gupta <vaibhavgupta40@gmail.com>,
	Carolina Jubran <cjubran@nvidia.com>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] net/mlx5: Use generic power management
Date: Fri,  4 Dec 2026 19:52:52 +0100
Message-ID: <20261204185308.6819-1-vaibhavgupta40@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <dbcb3cfa-25e0-40c8-a3fa-e381a8db5445@nvidia.com>
References: <dbcb3cfa-25e0-40c8-a3fa-e381a8db5445@nvidia.com>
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

Switch to the generic power management and remove the usage of legacy
(pci_driver) hooks.

Signed-off-by: Vaibhav Gupta <vaibhavgupta40@gmail.com>
---
v2: The patch itself is no different than v1. v2 because it has been
resigned and compile tested after rebasing it over linux-next-20261204
and torvalds-linux at commit 8dac6df92a2e.
---
 drivers/net/ethernet/mellanox/mlx5/core/main.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/main.c b/drivers/net/ethernet/mellanox/mlx5/core/main.c
index 0439fcfb9ce5..faa6f16fad9b 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/main.c
@@ -2209,8 +2209,9 @@ static void shutdown(struct pci_dev *pdev)
 	mlx5_pci_disable_device(dev);
 }
 
-static int mlx5_suspend(struct pci_dev *pdev, pm_message_t state)
+static int mlx5_suspend(struct device *device)
 {
+	struct pci_dev *pdev = to_pci_dev(device);
 	struct mlx5_core_dev *dev = pci_get_drvdata(pdev);
 
 	mlx5_unload_one(dev, true);
@@ -2218,13 +2219,16 @@ static int mlx5_suspend(struct pci_dev *pdev, pm_message_t state)
 	return 0;
 }
 
-static int mlx5_resume(struct pci_dev *pdev)
+static int mlx5_resume(struct device *device)
 {
+	struct pci_dev *pdev = to_pci_dev(device);
 	struct mlx5_core_dev *dev = pci_get_drvdata(pdev);
 
 	return mlx5_load_one(dev, false);
 }
 
+static DEFINE_SIMPLE_DEV_PM_OPS(mlx5_pm_ops, mlx5_suspend, mlx5_resume);
+
 static const struct pci_device_id mlx5_core_pci_table[] = {
 	{ PCI_VDEVICE(MELLANOX, PCI_DEVICE_ID_MELLANOX_CONNECTIB) },
 	{ PCI_VDEVICE(MELLANOX, 0x1012),
@@ -2286,8 +2290,7 @@ static struct pci_driver mlx5_core_driver = {
 	.id_table       = mlx5_core_pci_table,
 	.probe          = probe_one,
 	.remove         = remove_one,
-	.suspend        = mlx5_suspend,
-	.resume         = mlx5_resume,
+	.driver.pm      = pm_sleep_ptr(&mlx5_pm_ops),
 	.shutdown	= shutdown,
 	.err_handler	= &mlx5_err_handler,
 	.sriov_configure   = mlx5_core_sriov_configure,
-- 
2.56.1

