Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568083;
	b=FmQimxcEEqteHLlqMwnfjsH/9IoxKaWrZti0n6a0Du+KrDoXCqCzWpJSbzFxr50lARfN
	 qkzyCeDFy/nCDKI7jy4sUY1se3AFJC2YRj7wZjY61ODGlQW4LegwRJL/BRZ28jYLBjmwY
	 fxFyChBN9JRcUnVBMoVNoPAql5PKyCL0IThn0Uiyix3rsluvLFcq8LsyVMw5X7jiujLlB
	 KDixRnH8RLEcUJwJYgaH06pDqUXQvE1S3KtMXewa4VdXjDN7SR783O6n8WWWz7DclixTB
	 1gQprNILoUbUyx0REn6VVTVpoQThIjH3oyrFx52HNjQ7KDTAAnUfKrLqqQibVva1F8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568083;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3+R2Tla21kc0FEq23a5cQf9bGu7YZcJ7DipjwuFRryg=;
	b=A3XwD0GaQ4AKll/thrQW62aXSl1DpYTgTlaLUooAdiqKpqO22IWVq5vI+y6+wWM0lVR2
	 GtpMO3dzg3fGrMumsQL51mk10Jf+5ZXPaajO1RsQAXJ5bbv+ixczFQx9Rsug5jTaGrc4w
	 ah0fhQEkatSXWm3aj7CAtbYhTFww/bqHsLYJfizVVZ/IayBqSGYCZibSPHbi28bQRgimm
	 QtMNasjlNcBQCcjApX3pdgTG5/ZoN6R/XXyND7a1zftBRXskuWFokXwATR3r7LHLQhWMb
	 AWP0InzmtFxwpro6VqJ0No5QU0rEqXOsFvepmwPPUV9TDCHZBrBbKSkoc4WojbGpevQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Fej78Uh+;
	arc=none smtp.remote-ip=162.62.57.49
Received: from out162-62-57-49.mail.qq.com (out162-62-57-49.mail.qq.com [162.62.57.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE15606A33C
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 04:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CE15606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Fej78Uh+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797568072; bh=3+R2Tla21kc0FEq23a5cQf9bGu7YZcJ7DipjwuFRryg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fej78Uh+fUQcRsR8ZPpTQMssIhXMpch8z0Cbv2r1WGVrJUuiiqy5Ad2oC11iJAGcL
	 JbgUzwHT7OQ+1ONv06efsSPWuzrPvAPwAy4kH2VJa6qRdVduGwBsTxz+hkMxuC0fzI
	 uZYhoOp7nlX4BjW1JCOXnpXn6AoCAL/ngOu/gE/E=
Received: from LAPTOP-A8STVENV ([39.170.111.4])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 6EA25646; Fri, 18 Dec 2026 12:27:42 +0800
X-QQ-mid: xmsmtpt1797568070tyvzx6zlp
Message-ID: <tencent_2E9B326B974A9428C5B2BAE62D97A4FFAC06@qq.com>
X-QQ-XMAILINFO: OATpkVjS499uz7eH7BcFZraCkBUrMYZoV6jDkY9vI9P1qNphnEHny3XoP5TOrq
	 fvqY7AhsL4BGkGPi4n1V0DXOSb6wGARXBIJ08E9ckjAArxndgbPfY7X58LY0DHfEGE29kSX+JylT
	 mNWf0u8TTmc81L4bhWT17DOsVQIv0mA0P0y/flfZc35eKkiQKIOluazFkRBshGqSgplJO33n3RN+
	 UDAonqxU+009ou3U7aPX37ZXN4M62KKcAuGcwRYRlS3KYd2V8S+LgcYfLnZV7m/q7XRb6eR3F3Lj
	 JJo0aQDwv7MvkF9CPuWRlkaAhucSg+UjZiO0eQNAwA6ZJMZSCiA0Vs0QBoY367bIzfjg37Io6aSY
	 tbJKLR+nwjKwMvbgOS1nGTWdhD0jkZ+cq2lg42AM1SIFd9BD/RhozWVBKJ45NkHbtUvTkfX9fuUC
	 pybI7ftTJVKgnIidf3SLZ4UOKSYS6bOaiCUClxsQr3E3Enoq8idjJDqC67hyZPMtbmlSWynp8Dc6
	 68sAza6vYOiLEptWME474eNasj7jToHn6FE7tAptiaARHFLuqquKZHS1KRy47vbIVXw6Gofr96La
	 lxBdchcXVH//QnahNPBMvMHd8teefmvqZrVAbm/fmBHp7j29R634UH12Y389PfrdBqHjO46jfqXk
	 O4lryG06ngVbzmfJ+cGAV9h2HJxh5/y6772RsJVOAyg6i+F3xlwQrsO6E2i+WkLi4c2+y9IQ5vcu
	 0P/cdFpi4iTWvDq/RYVWP+GE7sOFSrvvpj7qTUjFwONxrCumiQ5mO63TIy4ZqHBU0NYszv8MYBvU
	 iFvz1ZRgoXfol4jKvk/wSggFZRye8XFR0TnORrBcvG+xzpsW4s/erH/cvbyYjAe2wIq5oAxf1RB/
	 3dNzY7YMjK8ttaEw5jJls20nSuFhnd/s46cSiYFei5wYk2RBVKvS7PYsWyxbgNRntIMw4Xs2lBdE
	 Nc4staX0ArCtITcg6VWgLjPgzA75znIsmpTRe2mJFUZswrCCiqW/DXw9PYJKmSp6skzD58kWzIon
	 agcdwf1iQklUjfJRKJliIZH21xLrZ6uamHeWJWqcp4Ygi/Cn4R
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Yuwei Chen <2522445001@qq.com>
To: netdev@vger.kernel.org
Cc: horms@kernel.org,
	MD Danish Anwar <danishanwar@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net v2 2/2] net: ti: icssg-prueth: unregister a fixed PHY if
 init fails
Date: Fri, 18 Dec 2026 12:27:40 +0800
X-OQ-MSGID: <20261218042740.1099-3-2522445001@qq.com>
X-Mailer: git-send-email 2.53.0.windows.2
In-Reply-To: <20261218042740.1099-1-2522445001@qq.com>
References: <20261218042740.1099-1-2522445001@qq.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

of_phy_register_fixed_link() can succeed and a later step of=0D
prueth_netdev_init() can still fail. The error path freed the netdev=0D
but left the fixed PHY registered.=0D
=0D
Unregister it before dropping the node reference. This patch applies=0D
on top of the previous one.=0D
=0D
Found while reading the init error path. The issue was not triggered=0D
at runtime. The change was not tested on real hardware.=0D
=0D
Fixes: 128d5874c082 ("net: ti: icssg-prueth: Add ICSSG ethernet driver")=0D
Fixes: e654b85a693e ("net: ti: icssg-prueth: Add ICSSG Ethernet driver for =
AM65x SR1.0 platforms")=0D
Cc: stable@vger.kernel.org=0D
Signed-off-by: Yuwei Chen <2522445001@qq.com>=0D
---=0D
 drivers/net/ethernet/ti/icssg/icssg_prueth.c     | 2 ++=0D
 drivers/net/ethernet/ti/icssg/icssg_prueth_sr1.c | 2 ++=0D
 2 files changed, 4 insertions(+)=0D
=0D
diff --git a/drivers/net/ethernet/ti/icssg/icssg_prueth.c b/drivers/net/eth=
ernet/ti/icssg/icssg_prueth.c=0D
index f483535ba130..a1b2c3d4e5f6 100644=0D
--- a/drivers/net/ethernet/ti/icssg/icssg_prueth.c=0D
+++ b/drivers/net/ethernet/ti/icssg/icssg_prueth.c=0D
@@ -1794,6 +1794,8 @@ static int prueth_netdev_init(struct prueth *prueth,=
=0D
 	return 0;=0D
 =0D
 free:=0D
+	if (of_phy_is_fixed_link(emac->phy_node))=0D
+		of_phy_deregister_fixed_link(emac->phy_node);=0D
 	of_node_put(emac->phy_node);=0D
 	pruss_release_mem_region(prueth->pruss, &emac->dram);=0D
 free_ndev:=0D
diff --git a/drivers/net/ethernet/ti/icssg/icssg_prueth_sr1.c b/drivers/net=
/ethernet/ti/icssg/icssg_prueth_sr1.c=0D
index 1ea69cdfa36e..b2c3d4e5f607 100644=0D
--- a/drivers/net/ethernet/ti/icssg/icssg_prueth_sr1.c=0D
+++ b/drivers/net/ethernet/ti/icssg/icssg_prueth_sr1.c=0D
@@ -880,6 +880,8 @@ static int prueth_netdev_init(struct prueth *prueth,=0D
 	return 0;=0D
 =0D
 free:=0D
+	if (of_phy_is_fixed_link(emac->phy_node))=0D
+		of_phy_deregister_fixed_link(emac->phy_node);=0D
 	of_node_put(emac->phy_node);=0D
 	pruss_release_mem_region(prueth->pruss, &emac->dram);=0D
 free_ndev:=0D
-- =0D
2.53.0.windows.2=0D

