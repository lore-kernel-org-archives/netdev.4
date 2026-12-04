Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416329;
	b=l4fbHmTaoVAvEdDNNnHMJAlc6g3cGYvtLBVTG7NQrKZJpXpYOjPUJ/FtEYuZKFtRqX7a
	 Ny0lRrzrB8R7/S5eg+702oGxLwt5WPaKm3nWYuwhQeIp23bEjVaJqPMl+GVaWjYpF2IQV
	 C+sjFfijM3WE+snH94Tsr78R/QoAg17dheowujK80dBznPOKDFv+5N50JiBWLy4fIA55G
	 0+1Cpz/erueOchyvjsMJ1uuwSlgYSx+2pygalUv99RuA4q1zwKOtBz26fuBbF+7Qp+wv+
	 XvxVVISh2JrJfY5gy+rLM07UJedl6FICuOnQc1+qZhA9JI4iPT3njP9BMwZvTMQZeow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416329;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=21zhWvD2Z8tRPcdxdPZMiuNvr5HEq7gmHq7cbRwVZc0=;
	b=RmQcmQ/kp6LApq9Y33QnDGxa0cBpQbuvYppcPA24kGf+vaF1eaZF+AH3FQ8NF38iCvvN
	 rSqsPhTrcp+/79fAMol37WvXZutThv/y2TO8vB+qcHjNptlUDLLmEguDmFvrWwkt6POYB
	 wPp/+Tr85TouYxRZomMkT737Q5h9WiyQBHj2p/diTlg77/fYaKkrIl+h468BffkYaF+vt
	 8Ib/sElopxcq4y7tLNuCMiae5FbsQxoIbbJdp1lwfgNfmKkUFwCBpE30RO7yhNoM7dGlR
	 h4V/IaXBSq0PVLoOqj5qTKG2/Sh/sDuAAlzMJWinG8yDEDHwThkL+rsfdwiZh7ZUFuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=c127.dev;
	spf=pass smtp.mailfrom=c127.dev;
	dkim=pass header.d=c127.dev header.i=@c127.dev header.a=rsa-sha256 header.s=purelymail1 header.b=hlirZadI;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=O0Lo75JI;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80773606A32D
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 20:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80773606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=c127.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=c127.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=c127.dev header.i=@c127.dev header.a=rsa-sha256 header.s=purelymail1 header.b=hlirZadI;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=O0Lo75JI
DKIM-Signature: a=rsa-sha256; b=hlirZadIhUpbEh+KeII4W8/wQ6dAu1q5I585B5MZWeY2P3WxAcUbzA9bAF2+YFg5eFD2mPSgWK2HVCOfDfF2vmMBfoe3rTdp5lO9V+U0NWUGJ+HSezMGVLbKPj29T8kZQhpIY2z2IN6eg2E/fkM5jw5COEBlCoV3HVM0m7DWQUmOZgQ1iLLN3Vure5g9Xi5is5ymZ9dBun4sAi4L4tuTs5pGMiAsY+QlXaKbAsxxJupeo1nca/T/j2KEd9IJtHfhttmpArdPm221z8OrDHLgPqvPJAis+Ik1ncytD6ciwUmQngrPXlk/VapwY+cGLAmu77qezXUhWJm2G4EdcFtgzw==; s=purelymail1; d=c127.dev; v=1; bh=ATM380pF2T3f6LHFrpY6+8DcLrRDTK+iu9W+ZwNuHSQ=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=O0Lo75JIwR9Sf0A2Q9ecekLXmy4IWNkd7Ixy6E3RWJhwFZs4gLhdao4vmc9bShrcr491MOVMR/aYd+ImcGiw/Z74QboMJuu5ugTzqhRdDR7RYErCza+a01BXU+OXnDkmCdaz7Tu4Kta6lefmV5aQ4aez+kEgq5MOLidI9dwMmqEymnNxiTgs87oQT46gprnuCupx8FEVgmcv7Lg1AMfI/EO68qvXKbNgSaf2iEVeJ+Ih9/5G7gBDIDrEZwgKyfJdmUD6l+m/GSKTI7g9sDHeozWctbURhT0lNuYsSydJyr7ix85fT6hqEMqwkqxQEkE51fQyAGouBq42aJtLzAcDTA==; s=purelymail1; d=purelymail.com; v=1; bh=ATM380pF2T3f6LHFrpY6+8DcLrRDTK+iu9W+ZwNuHSQ=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1017243:43747:null:purelymail
X-Pm-Original-To: netdev@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1639315925;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Fri, 04 Dec 2026 20:31:46 +0000 (UTC)
From: Johan Alvarado <contact@c127.dev>
To: Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Yao Zi <me@ziyao.cc>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Johan Alvarado <contact@c127.dev>,
	Pengfei Zhang <zhangfeionline@gmail.com>
Subject: [PATCH net-next 3/3] net: stmmac: motorcomm: mask the MSI vector during NAPI
Date: Fri,  4 Dec 2026 15:31:30 -0500
Message-ID: <20261204203130.287919-4-contact@c127.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204203130.287919-1-contact@c127.dev>
References: <20261204203130.287919-1-contact@c127.dev>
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
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8

On the YT6801, an RI or TI set while the DMA channel interrupt is
masked for NAPI raises no MSI on unmask. During a 64-byte UDP TX flood,
bpftrace shows over 1300 gaps longer than 2 ms between
stmmac_napi_poll_tx() calls per 10 s run.

The glue INT_MODERATION register, set to 200 us by motorcomm_init(),
adds up to 200 us of RX latency on top of RIWT (ethtool -C rx-usecs).
With rx-usecs 33, the median ping RTT is 0.32-0.36 ms with
INT_MODERATION at 0 and 0.53-0.54 ms at 200.

Set STMMAC_FLAG_NAPI_MASK_MSI_VEC under MSI-X and INT_MODERATION to 0.
The vector mask alone keeps ping RTT at 0.80-0.87 ms, and moderation 0
alone drops 64-byte UDP TX to 50.2-50.8 kpps.

Orange Pi 5 Pro (RK3588S, YT6801 on PCIe 2.0 x1), 7.3.6 backport,
default coalescing (rx-usecs 328, tx-usecs 5000, tx-frames 25), iperf3
to a peer one routed hop away, 10 s per test, 5 interleaved runs,
min-max. TX poll gaps are gaps over 2 ms traced with bpftrace.

                              before        after
  ping RTT (ms)               0.82-0.86     0.60-0.66
  TCP RX (Mb/s)               917-923       931-935
  TCP TX (Mb/s)               826-866       839-867
  UDP 64B TX (kpps)           67.3-68.1     76.9-78.7
  TX poll gaps per run        1381-1587     14-298
  UDP 64B RX loss (%)         0.65-1.60     0.01-0.06
  CPU, TCP RX (%)             10.1-12.4     11.6-13.9
  RX interrupts/s, TCP RX     1751-1776     2999-3007
  TX interrupts/s, UDP TX     884-928       7684-8492

RIWT alone now times RX interrupts, which accounts for the extra CPU.

motorcomm_resume() calls motorcomm_init(), so the setting survives
resume. Link down/up during a UDP flood left no unbalanced enable_irq()
warning.

With a single MSI only the moderation change applies:

                              before        after
  ping RTT (ms)               0.62-0.74     0.63-0.66
  UDP 64B RX loss (%)         0.68-2.20     0.01-0.03
  CPU, TCP RX (%)             9.2-13.2      13.6-14.1

TCP throughput did not change.

Signed-off-by: Johan Alvarado <contact@c127.dev>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c b/driver=
s/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c
index 42f0b11a7b60..627cf4000dea 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c
@@ -174,8 +174,9 @@ static void motorcomm_init(struct dwmac_motorcomm_priv =
*priv)
 {
 =09writel(0x0, priv->base + MGMT_INT_CTRL0);
=20
-=09writel(FIELD_PREP(INT_MODERATION_RX, 200) |
-=09       FIELD_PREP(INT_MODERATION_TX, 200),
+=09/* Interrupt coalescing is left to the stmmac core */
+=09writel(FIELD_PREP(INT_MODERATION_RX, 0) |
+=09       FIELD_PREP(INT_MODERATION_TX, 0),
 =09       priv->base + INT_MODERATION);
=20
 =09/*
@@ -272,7 +273,8 @@ static int motorcomm_setup_irq(struct pci_dev *pdev,
 =09=09res->tx_irq[0]=09=3D pci_irq_vector(pdev, 4);
 =09=09res->irq=09=3D pci_irq_vector(pdev, 5);
=20
-=09=09plat->flags |=3D STMMAC_FLAG_MULTI_MSI_EN;
+=09=09plat->flags |=3D STMMAC_FLAG_MULTI_MSI_EN |
+=09=09=09       STMMAC_FLAG_NAPI_MASK_MSI_VEC;
 =09} else {
 =09=09dev_info(&pdev->dev, "failed to allocate MSI-X vector: %d\n",
 =09=09=09 ret);
--=20
2.56.1

