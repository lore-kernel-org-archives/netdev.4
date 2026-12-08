Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751044;
	b=GZ0uBMXB0mGi8lLKYvvkoXc4I5MOzVGE/EJekFNYEtSOWVaS/xIl5odQh0x8AuyCV9yD
	 oKkSC8Hh+ahiHky0Lh7dqr5EPsNw4DN4iW2p7mB610LIoWsKJGxxcwkyDxL33IvIn+g5s
	 MH3D7oiwdT/JbOU4RSOUGW88ZSznUfuE61j4izhTnV9z7Q0pWnXfFKuBnQgYun9NhwBHE
	 fjpDaO1U6YvJCps9yU8Sv9mzXlhUBFuAnJAPIr+8D4BEpI8/T3NLp3Vge9b+f4Cn+fogR
	 d8qXWiXgmU2v8na7Pqnod/3KLEa9NUMxs4U1A0gyI9l1Gj3YVCqW1eZqhZi/siY6KJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751044;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=UBuyQf6ZrUE0cGzi3zmP2YlRmtrR3OF74B6Lvwmpoww=;
	b=WaCE0EJaYzc82YOGtumV4d9pwfajCUnSwl3UnFmpTZFp4TQMvm8QoRXunJ8Tlaz3JMEv
	 iKIYTKY0tVC4uEG2REncvJWHTWRoogK7dX8o+kvyMF42AESv2jRKk2VzwxQInBFE3lGDR
	 uvmoWRmYgCZPAMDJIQpGQ8AT2fuJFgvFPGZo86Z9lNwDUVIaUNYqKwIvPGd2tIi1Xuo+F
	 mwuPAzxn2Gy6cR7phh2Dx4bwv916IoDtLyMJT9qCLsTNPJfvoQClloYX5zd5MCekPzXVr
	 Zh7P3wYAjHAn7ascAPZpv1s+KxW3TQfx7pIjiMRznyWsUON5BcQW8lkEPV01i+oWYLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=c127.dev;
	spf=pass smtp.mailfrom=c127.dev;
	dkim=pass header.d=c127.dev header.i=@c127.dev header.a=rsa-sha256 header.s=purelymail1 header.b=KdxlO86j;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=gN2P225P;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 777E6606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 17:30:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 777E6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=c127.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=c127.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=c127.dev header.i=@c127.dev header.a=rsa-sha256 header.s=purelymail1 header.b=KdxlO86j;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=gN2P225P
DKIM-Signature: a=rsa-sha256; b=KdxlO86j230rM1YLEWlkw6Iu+4ofEHqNapIlR01pRPFcqx4kF8f8njEHudUQjibcwtDtfssmUTONhXFz5PA0XpxI1wek9gY4WMy91LTGCC4sYzrwjSzFReecHUrmHAweg9noL4jS0f7Z37nmU//Jt0rSUC2nZ5x2LstbOpb4rxqYTEX6ktmzu9fIbPbOKi2+T0NXZklpbuVuCVS1pOk9Tj5+KbC/sR3MFkK/obiYIS/zrePRRf30hVfDzwU1gqosz/dNlgdRDPYIGkQpESp1EUfHPLhr6WgdclXOfLmgjKYicsnra177T7sk/DffjmXFObrZCJag1IXLR5JX8B4KbA==; s=purelymail1; d=c127.dev; v=1; bh=Vu3EJa5qIaMlEhtpneDL1eqwXaB1uMLkyU4w1vj65t0=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=gN2P225Pc7LA68QJfCmqqZrC1dS3gY/+HJwDCpERL35xqTQBt3+fHmSOz84DZTidoRa8AL7FlbxI0qSDvB671hzvsC+w/fzXGHySPyD5wLfCZQV93oItordgrKKOdW0ekMHauwn2ZVmOl9vM5IQ3Zc6trZhCVr0CiGEiGrt85d7Wdu3aWtBd14eOUcbyvlADW0CYE+3w4RWJQA0jBlqo72RPkUMwtTTp18pvhIKMrj/H7HZhsVWQVkHdZMWbZPuYTtTOSySOV8LmHaWdm2706zfi9Dl7ARzvkNbxkt8Sm4BhPjNXI2JpCy36vKn3oA1CPI59ojpp2bowYo03nBcKoA==; s=purelymail1; d=purelymail.com; v=1; bh=Vu3EJa5qIaMlEhtpneDL1eqwXaB1uMLkyU4w1vj65t0=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1017243:43747:null:purelymail
X-Pm-Original-To: netdev@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -287625002;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Tue, 08 Dec 2026 17:30:20 +0000 (UTC)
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
Subject: [PATCH net-next v2 3/3] net: stmmac: motorcomm: mask the MSI vector during NAPI
Date: Tue,  8 Dec 2026 12:30:11 -0500
Message-ID: <20261208173011.28240-4-contact@c127.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208173011.28240-1-contact@c127.dev>
References: <20261208173011.28240-1-contact@c127.dev>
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

Under MSI-X with CONFIG_HARDIRQS_SW_RESEND, set
STMMAC_FLAG_NAPI_MASK_MSI_VEC and INT_MODERATION to 0. Without the
resend, for example on LoongArch, keep the vector mask off and
INT_MODERATION at 200 us.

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

motorcomm_resume() calls motorcomm_init(). The setting survives resume.
Link down/up during a UDP flood left no unbalanced enable_irq() warning.

With a single MSI only the moderation change applies:

                              before        after
  ping RTT (ms)               0.62-0.74     0.63-0.66
  UDP 64B TX (kpps)           71.9-78.9     76.4-78.9
  UDP 64B RX loss (%)         0.68-2.20     0.01-0.03
  CPU, TCP RX (%)             9.2-13.2      13.6-14.1

TCP throughput did not change.

Signed-off-by: Johan Alvarado <contact@c127.dev>
---
 .../ethernet/stmicro/stmmac/dwmac-motorcomm.c  | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c b/driver=
s/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c
index 41e440ed141e..d2a8b311a886 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c
@@ -63,6 +63,7 @@ struct motorcomm_efuse_patch {
=20
 struct dwmac_motorcomm_priv {
 =09void __iomem *base;
+=09u32 int_moderation;
 };
=20
 static int motorcomm_efuse_read_byte(struct dwmac_motorcomm_priv *priv,
@@ -178,8 +179,8 @@ static void motorcomm_init(struct dwmac_motorcomm_priv =
*priv)
 {
 =09writel(0x0, priv->base + MGMT_INT_CTRL0);
=20
-=09writel(FIELD_PREP(INT_MODERATION_RX, 200) |
-=09       FIELD_PREP(INT_MODERATION_TX, 200),
+=09writel(FIELD_PREP(INT_MODERATION_RX, priv->int_moderation) |
+=09       FIELD_PREP(INT_MODERATION_TX, priv->int_moderation),
 =09       priv->base + INT_MODERATION);
=20
 =09/*
@@ -265,6 +266,7 @@ static void motorcomm_free_irq(void *data)
 }
=20
 static int motorcomm_setup_irq(struct pci_dev *pdev,
+=09=09=09       struct dwmac_motorcomm_priv *priv,
 =09=09=09       struct stmmac_resources *res,
 =09=09=09       struct plat_stmmacenet_data *plat)
 {
@@ -277,6 +279,16 @@ static int motorcomm_setup_irq(struct pci_dev *pdev,
 =09=09res->irq=09=3D pci_irq_vector(pdev, 5);
=20
 =09=09plat->flags |=3D STMMAC_FLAG_MULTI_MSI_EN;
+
+=09=09/*
+=09=09 * The vector mask needs the irq core to resend an MSI raised
+=09=09 * while the vector is disabled. Without it, keep the glue
+=09=09 * moderation: turning it off alone lowers TX throughput.
+=09=09 */
+=09=09if (IS_ENABLED(CONFIG_HARDIRQS_SW_RESEND))
+=09=09=09plat->flags |=3D STMMAC_FLAG_NAPI_MASK_MSI_VEC;
+=09=09else
+=09=09=09priv->int_moderation =3D 200;
 =09} else {
 =09=09dev_info(&pdev->dev, "failed to allocate MSI-X vector: %d\n",
 =09=09=09 ret);
@@ -351,7 +363,7 @@ static int motorcomm_probe(struct pci_dev *pdev, const =
struct pci_device_id *id)
 =09=09=09=09     "failed to read MAC address from eFuse\n");
 =09}
=20
-=09ret =3D motorcomm_setup_irq(pdev, &res, plat);
+=09ret =3D motorcomm_setup_irq(pdev, priv, &res, plat);
 =09if (ret)
 =09=09return dev_err_probe(&pdev->dev, ret, "failed to setup IRQ\n");
=20
--=20
2.56.1

