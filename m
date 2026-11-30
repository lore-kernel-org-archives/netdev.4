Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796079408;
	b=FvMWABzcOVd276R4/IbyA7TrQofQO6/Z6RrBPCCF8+0gQx+nefNrkw/9Jyk8Agq2el+f
	 jR1pD9yhtrw+NlEbsBTof4BwOcv4u+owGSty537JqnAMFJTXDpwPchk+7G4/idueKaIUL
	 9dNtOTPh7GntSxIMg4K3NTM3YLNUKESdqgb2O55MkUTi/hZcooVqsHwd2Wyl+6byfY+h6
	 M8zOSal+4VClpegl/ewY0POyJTVa5ELBTnHRte2cUxKkxAWvvES0ZVWx8dU8saRus96mD
	 7KMw8MX6rgoMjVjoxUVHP18GG6hc/cc1TI3DXNft4qfw9d9NaRq3b9xGUb7LcMifS7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079408;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eJaxnuFLqgX3hBtr6tqqC9Ryu72Utoi3t1S0zhc5KX4=;
	b=kbhhKlcX12lYw18KYjSHnbzDyx4dCpqvx19AzUW7JGDM1jZhqR7A8SOF63YGV8pkoWn/
	 vzogWJFFypr9IMqGP026o5gCfkPQAAwHvwFz9LUjSzSMJ+CDS25pApvs2gyEtW2TLCqut
	 lCTmA0SpYdtoCIIzq7oGBMnhf0ZyERQ2M2OCi5rqTOobjexbMwuDfUBaPWhIoOKGBKEMu
	 iDuEAxYYw+Udw6R3bwKyznWHAPexUJjbNulnNTN7Y2YshssIRNDC9y4jNQjBOpHoH4QbN
	 kz5iOZUeqXCzoKE2ghzh7nYXTDbwOFfI7A209e/picO3xYBefl+wPsxHqhNf2aqpqOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZqPJGan;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23905606A31A
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 22:56:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZqPJGan
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796079407;
	b=QPOtwdO+jjKT9vshIf9JiynOvBc1g6oycR581/aCITv/zftVsB49JGngsrVCB0WrUwxN
	 rtVYgzbdnnI14gOAdK33ttPb3FdKSPC0t4siqDF3eUv83sCtdicub/xVnZzqWs/QB0XxB
	 xIGx0nK4j8aOA/CooASmtXdkQhKWzTrs3u7BD9fzJP7RZh2Ync/rhz9KRRA9RxRpJVEct
	 0RoLoUdgofn/BFFudYD9cWVKVHF7lAt0VjKqduwGOpLEbyzI93NoqH/DxQ/NlxBhts0KV
	 txaFkfMF1/33QBGkggOCt8UYvfWkMYYFSMr2dqMTha8B+JiBT6yY2/2MAqlJP1/R+cw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796079407;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eJaxnuFLqgX3hBtr6tqqC9Ryu72Utoi3t1S0zhc5KX4=;
	b=u0JDChHV04bCBtauiDUBTqgA0eFbp9awHY2XgLV/0zOgHpIVqiLL0GR0pYcY+FKm6zDC
	 l4t80Gnayfvgg9tsvmvupJmPS2wh/fSPqSfBEZE/H4syGh2/KhZnj6T2it4PNsCKyoTnz
	 F5XnGh6+D+Kxc/oG/1PZPJzORj5/qnOunywozq1UQo+fPwV6V5hE3iFbKmvuMXLzUjBDJ
	 /QO3nJ9NAfbvGbTgThZvgcLQ0Dx8uZTdCRlaKiCzlEw3VVlvU6gokU/+sRKq4VBs0laYH
	 cwrfR1WKDAtQ9HfZksqt+QxTNXzevnov3gkCWT2F1Hxrp0Lsc8s6bBMW/uZ2hxQPNQQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5C54E1F008A0;
	Mon, 30 Nov 2026 22:56:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796079407;
	bh=eJaxnuFLqgX3hBtr6tqqC9Ryu72Utoi3t1S0zhc5KX4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=GZqPJGanrxepchcueDSBp+eWNODO7LhoJ6MeLJqpWdR4bTzofzYaJWU3WLmbLA2Mk
	 yU3lmEDxmXzqAunlmTYzw2g92x4o2uMwSN66EJQbWLoE4C/3tm8MZ7v5fu1+qKO6Dg
	 KpXu/gfcfRkp6nZ9ktsUWNP0vtwcGpTVy1XFh4pUJW3TjhnnAJlPTZDptHh8zDmxO9
	 p4ssJguSzxC5KEaAfdS0YOUI1e+wvJHVtpHwFRJyZTOawiTWVeHLq943rnqjYRw0t7
	 Yadh8p/lFtFFE066Ocjpnvx4kqTSo3iQIn+qGnJVlLrNOpzBxbSnDEwfhQDVzKKz+u
	 jhPzwmvaKNCRw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DE5134EAAB;
	Mon, 30 Nov 2026 22:56:34 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 02:56:31 +0400
Subject: [PATCH net] net: wwan: t7xx: Do not call pcim_enable_device() on
 every reinit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-s2p-d64-v1-1-c9147b2eedb0@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQ6CQBAEv0L67CbOIJvoV4wHgQbGw0p20JgQ/
 s6qx6pUaoUzGx2XakXm29yeqYAcKnTTPY0M1heGHjWK6Dm4zqGPp8BamthE1oMoSj1nDvb5na5
 IXHD7S3+1D3bL94Ft2wGg6Yh1cAAAAA==
X-Change-ID: 20261129-s2p-d64-e315656e3f12
To: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>, 
 Liu Haijun <haijun.liu@mediatek.com>, 
 Ricardo Martinez <ricardo.martinez@linux.intel.com>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Sergey Ryazanov <ryazanov.s.a@gmail.com>, 
 Johannes Berg <johannes@sipsolutions.net>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Philipp Stanner <pstanner@redhat.com>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>
Cc: netdev@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796079393; l=1796;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=bWj0mLyUX9+I8qhbn3+DL9caJUiPL2Ixy8dqFiW043o=;
 b=44oUuQv5+k4mgy+UtmXIyNEbgQfVUqzwRr4HSeUgg1914i+FcGzhH3nA0c78RzjPNGYH4QWms
 MG3q8PsVFPXB6JsMrVHYTEWNHtmnyRwtMEmOgdqySczWDLCOh0eaJ2u
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

t7xx_pcie_reinit() runs on resume from L2 or L3 and on every reprobe
after a modem reset. It calls pcim_enable_device(), which did nothing
for an already enabled managed device until commit 77f79ac8de0f
("PCI: Remove struct pci_devres.enabled status bit"). Since then each
call raises the enable count. Since commit f748a07a0b64 ("PCI: Remove
legacy pcim_release()") each call also registers a new
pcim_disable_device() devres action, and the actions pile up until the
device is unbound.

The device is enabled once in t7xx_pci_probe() and the driver never
disables it, so drop the call from the reinit path.

Fixes: 77f79ac8de0f ("PCI: Remove struct pci_devres.enabled status bit")
Fixes: f748a07a0b64 ("PCI: Remove legacy pcim_release()")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
 drivers/net/wwan/t7xx/t7xx_pci.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/drivers/net/wwan/t7xx/t7xx_pci.c b/drivers/net/wwan/t7xx/t7xx_pci.c
index c51c3b267186..47593e759238 100644
--- a/drivers/net/wwan/t7xx/t7xx_pci.c
+++ b/drivers/net/wwan/t7xx/t7xx_pci.c
@@ -496,12 +496,6 @@ static void t7xx_pcie_interrupt_reinit(struct t7xx_pci_dev *t7xx_dev)
 
 static int t7xx_pcie_reinit(struct t7xx_pci_dev *t7xx_dev, bool is_d3)
 {
-	int ret;
-
-	ret = pcim_enable_device(t7xx_dev->pdev);
-	if (ret)
-		return ret;
-
 	t7xx_pcie_mac_atr_init(t7xx_dev);
 	t7xx_pcie_interrupt_reinit(t7xx_dev);
 

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-d64-e315656e3f12

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


