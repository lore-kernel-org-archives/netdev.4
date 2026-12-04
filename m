Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352173;
	b=3tF0srJlRRiSmwREqmnLYrSn1Oynbbfyn9+Vlod2dAEVRr/t4SzHrtDBLK6fSm/LTtr+
	 1gGhhDgrgltinwVd+f3XRCx3O0mHsZ6vVQTvqgrEehQjhRb7TrrPMHnbr/IaYPrBFXpVV
	 jfGwOqEb9smBahDdl4eKmpOhyUQb76PE2foJh0i9IbbeDHZz1igdMPw8NvPBi2+RyEGEa
	 66s9Bakr1Xz5TSHsUIAXtn3E122xJ2A+I/Marx/EwTUMoP+zs4XksbtxQCUH8hDKP0LMq
	 uc3Xd0hXGY3ZBQwmOY9axPsL1+arZ1qCDXgXAnZ9PGUSHe4B9gFcwxrsVP2A/OPHGXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qpp/UK7kQCQZyaxp0eJNdaXyyP6Ltw6vyYS1nFjSPLo=;
	b=lKoSChToJc6mtDHZd9ZNaduZ6/y1XEXDyhiNcRv1mik3VknOs4KGy9qyL5mkKov90uC9
	 R8clUg4tyrS82CZYVBg4uDgtSpz5dUmzldXKwjTUxPqwsCsuvJm63TBVyYorAvG26MmsO
	 C7y0QExwNNaZo462+6UTR3+nwk9I/rnMKXxnCDKiLJ6hw5GjfxhbL2n9BK1VdtzGz6+g6
	 qvcI43L4gTFy9e5Pc8NODh/pBPYHCKflKmRZsxVCVy40RYcfRcqnG7XWa5iNYG4hnhM4B
	 5bS6qmLUZGXlQP9F7BIsVtRRuViHwQAN5CWOYXCvkfckklsivzMC118OMWhdKCkl7jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DqwD0Rzu;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8EE5606A32C
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 02:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8EE5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DqwD0Rzu
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b439e37813so329053a91.3
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 18:42:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796352172; x=1796956972; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qpp/UK7kQCQZyaxp0eJNdaXyyP6Ltw6vyYS1nFjSPLo=;
        b=DqwD0RzucLcS9CInm8V0aOw64r4sGNaS5NUGGU0jOw2JGwaYAbK+hgkGdk+l/y7m22
         izjqgsi4xYU2Qk8ctOBRV5oDzdCaZxLViZq4UnIifOvleby6ImY7wep8s7KqvWQ+sDAw
         35j61lO9Lr3CFFsxeYK8nEVz4tUozkqp+vjXrwuRBNPhZOCGugd49LCjgsBy42azFFUu
         tUBrVsSAMAnuhYrfmfshPJEkV4+CuV3Qj5VP/R8cxHyXFXwb5MUTORjLuPCU1JwBs/2Y
         sSjntkGofArDrZn12Bh3VxT1SaelYPHCO2I7gg98DinnA7TtvfRW5ObN9Z9N6UVdEYoC
         d2Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796352172; x=1796956972;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qpp/UK7kQCQZyaxp0eJNdaXyyP6Ltw6vyYS1nFjSPLo=;
        b=ymJ0UY+iuzDGeyzld0IiXgxLmvE7cLmbPV4suerEDf/dduzKaYQmp64+hRO9h+ymq3
         g0lvNmpwgCMSHcUU9k2E4T31Cve2vN/ODT4hwaqL+jcgscDKsFc9hiq+hEcpMLriP3RL
         MgPGAfznGWQBliFT5t2v8SaEATAzMy9yMzvPEKZ0bgeF+sMEa0ZofS2K/qqglewiGUhK
         0Ep0qQKoh+ZBAgLrsrgLQgSLtWTPgJPKgJIaX1pT+5/V3mZBH4odAxbzNJ+m7wGuwbDt
         DmJh6HBbHXPkaA2dR9z40giIHCG2SN9ZqV4VXcKF90Ls/QCZgr1Hay2sN15hLgjI0QiE
         xjJQ==
X-Forwarded-Encrypted: i=1; AL+hErHjRjXxgMFMB89hGHKr3Ycmddo5+P6bp2CnGVG2UgbPbqzC/VS01JTXBMO0cxCha+jMfcz0+wI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+BPCleezlI/VbAPN+dYjdVWJH8sGF3it8vl9cD9+/MXluIhKw
	A+liGK0NwPbalqUq2miSik4xfDxTrfisk3zqmHUom/HzOag3qrJwvntH
X-Gm-Gg: AZFdTZetrP6+ZhtygHwPXyiGGCO8IbV9knw3Mh37+1Za3tqt7v6bZ+/DVY62kVvA0WC
	dp95wI3F9v8OqwVt6GjVdt3gmLXuShLtJC+18L5ztvV48IhkOXBTtvGrE9MoCxWPIYO7LMCpk4L
	EvCeUxtflDeP3JTFPJksCJ1lBFPZsleV4IPSmTVyY6lhPv+5IHf98UnBe940D387Lb64R2RpfSi
	h/R208GtBzyIbreiyGz1L7xNhU7SBVSWR7lnCKUKciLpYEAPgV4stg3giy4P1ULtzDThPgQ4iHs
	K5vPpLkZMVCljYixSYMV7Pav+0e28xkR7xTdXF/SLvr0wnUXlBuIOJ74Zgyf9KqNDQKm+CUgMQ3
	qjVEbj8XfBT071G8AtTG83sirwxOXcTHTAG/UqoWz7+JLsWZ+yQdwPXJwd8S+7dEilxzCt6P3zu
	nB+alW090b8+5/wIufe9cvEyGVmpx+zv74gJ8XZJJojZBN9vmIRRCkWP4bFIXBionOzQfV72jxG
	k3uQBZIBrywoMReZ9u41wFm8PZEgjFT28CkixDlSrz5Wh06Cb8tRMpaziiMOr0YgpH7PziY6kzl
	BPbCRhUJlL/UtUv/tREdBJpfR/y5DY5re1fog8tjWhbWfhwCwtb76T0MiGn5jQEyoJXQjg==
X-Received: by 2002:a17:90b:4acf:b0:3b3:ba43:54c0 with SMTP id 98e67ed59e1d1-3b5e060049cmr445582a91.15.1796352172006;
        Thu, 03 Dec 2026 18:42:52 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5de04dbbasm1238463a91.6.2026.12.03.18.42.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:42:51 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>,
	Matt Johnston <matt@codeconstruct.com.au>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] mctp i2c: initialise read bytes when no netdev is selected
Date: Fri,  4 Dec 2026 10:42:10 +0800
Message-ID: <20261204024210.3013397-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Commit 2a14e91b6d76 ("mctp i2c: initialise event handler read bytes")
made reads of an mctp-i2c address return 0xff, but only once a netdev
has been selected. Before that, mctp_i2c_slave_cb() returns early and
leaves *val unset, so the bus driver sends whatever it holds (an
uninitialised stack byte on i2c-aspeed and i2c-npcm7xx).

The slave is registered before any netdev is added. Two in-tree aspeed
device trees set mctp-controller only on mux child busses; there the
netdevs appear only once the mux has probed, and not at all if that
fails.

Set *val to 0xff for read events on that path too.

Fixes: f5b8abf9fc3d ("mctp i2c: MCTP I2C binding driver")
Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
---
I came across this while reading the January read fix. I may be
missing a reason for the no-netdev path to stay as it is; if so, I am
happy to drop this.

Tested: a local KUnit test (UML, KASAN) that calls mctp_i2c_slave_cb()
with no netdev selected and *val preset to 0xa5: without this patch both
read events leave 0xa5, with it both return 0xff; write events are
unchanged. I can send the test if it is useful. Also built for ARM
(aspeed_g5_defconfig + MCTP_TRANSPORT_I2C, W=1 for drivers/net/mctp) and
booted on QEMU ast2600-evb with an mctp-i2c-controller node and no
mctp-controller bus: the device binds to mctp-i2c and no netdev appears,
which is the state this patch covers. Not tested on hardware.

This change was prepared with the help of an AI coding assistant
(Claude); I reviewed it and stand behind it.

 drivers/net/mctp/mctp-i2c.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/mctp/mctp-i2c.c b/drivers/net/mctp/mctp-i2c.c
index b02476d33..26e8ea7ff 100644
--- a/drivers/net/mctp/mctp-i2c.c
+++ b/drivers/net/mctp/mctp-i2c.c
@@ -238,8 +238,12 @@ static int mctp_i2c_slave_cb(struct i2c_client *client,
 		dev_hold(midev->ndev);
 	spin_unlock_irqrestore(&mcli->sel_lock, flags);
 
-	if (!midev)
+	if (!midev) {
+		if (event == I2C_SLAVE_READ_REQUESTED ||
+		    event == I2C_SLAVE_READ_PROCESSED)
+			*val = 0xff;
 		return 0;
+	}
 
 	switch (event) {
 	case I2C_SLAVE_READ_REQUESTED:
-- 
2.53.0

