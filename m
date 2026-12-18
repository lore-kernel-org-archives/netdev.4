Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584228;
	b=cUXkrFkqnDKyT0tVh5gDr+aK48J0EQ/E7YbHmJ85TX89Ruenjq1T+qzxK6PDwD69Fwp4
	 k5NbshF+w1bb/a+F63br7Z8rVo+Itx5y2rA3mAfqZaIkJRmI/aAgVetgr3H28L9tWggrq
	 Ne6UlsjYCLpocawcKP3YqUnwr+LgBBvWHEt4VcmAHu739BU/fto2gyMbLDMWCAhgJcpSy
	 3Xf6VHyDOVL87BEPGkG7p8OOvoO6vT638LeEpa1Ehw6k6e3v+8ct355mDbQRMW5q2O4iV
	 iJsrfk4VbNrc/FkNdQDkw3eden/r6J8cE+ogtjuCC1fVvwPV1zu19gfpjxTGgpvlleg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lp+ctJGPplEq66dJSduZw17ut1l1a47FAw7apjcACfQ=;
	b=oWj7lMy+KmR4dq5jdib/6WS1uLN3xW5wuRpyzkyq448BxS3Vm9tN315A0b3xiT9omuGM
	 fP0SC/cPujPO2AsRgz7zJo/EUrQYqOLFt1/gAxD5vG5mEJxDniCV+3L1LFO/C38u1vFaT
	 bJrWJXU3Z63eFCYa8t546qLFwOJQfdw9AQD3YZ1RSQTleGQyjUmaJeH/S+5/EBgnX1rO4
	 tv0xb/+vU8A3HjWN5Ie6s7lY0dsSLB2znePo05C85+rWMKkQvpwX6wdCKvcCHdLtp9uwq
	 S4/5EqXK6o2/Duk8kfF7bp50xu/oBZVAujjZh3PSrAv2vkIz28EKxFKdNNvPomr6lGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=nSSlu6hn;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3132860A5BD7
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:57:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3132860A5BD7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=nSSlu6hn
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so833950a12.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 00:57:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584227; x=1798189027; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lp+ctJGPplEq66dJSduZw17ut1l1a47FAw7apjcACfQ=;
        b=nSSlu6hnjOiQ4vNL4s4xMM7j+3945/TjYn/+HrdSLGgHdNclmZe3uM7XTPK4Oto7Un
         pwyebISncqqykRqI0oy82lwfThLQIyDapDEXtzqvrGqciNppEDeRXsbvTIY7CiIJv9ef
         iZpEImPqI7EnjCDIWqPrrktiuCpv8sHm0Kgj3cUfEYNNj1cg8flnbYH0zk/zJpD/gh/O
         gMsCMaqksglqalMvVxdHUugekZXVlbmbXoUftrjaZuAvu4L8cRIq86Gne4ucVcdMbSKu
         ai7v5hn1CPQuA3Y4k+0UKW6KZDpSTvCqJfawEgh+E798P2ujTqk49lrkmjyBJ3Cc6gqO
         GG1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584227; x=1798189027;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lp+ctJGPplEq66dJSduZw17ut1l1a47FAw7apjcACfQ=;
        b=XjwFM2jTRHS7orciAvPSX4Wnx2pXzrhVqqpPftU+rLTJyX33YNHu4GDnDH872r+msA
         YJSTne1i/VyGhfYnHUiajkXait587NCzJjNrGotyd43O/LATsqOUdMfs4oIxqbxrqmwq
         kbu3C0BEUUWOLJSPCrFSWR6qmktCESKjINXBl5Rdg9Xstk+68UydH69zHQuJ1FirMZm3
         13BYI8t1jBB/4MbIjMpuldejRbB2yDscY9MCKTakdaSsOo6qvXXrimZTjZZ4ESSUaK+p
         8tPUuHbRRfXg6H2sZBSmmXwDIgIHdS9FfheuvffpaPtRQ1c2j5O+pdZkpBsPLDwDK8Z5
         QD2Q==
X-Gm-Message-State: AB4q+uEwWWHLFNlrCR1sluKDVkRnj6EIxYqNdUOqp7mWCnmu+k25vnAM
	/RJTH5Hxt8GFO/BsVRg3v0FhmpxKMrf3SpZxlf/YbnKN22S8/T5s0Te0WoOT8PJA2eI=
X-Gm-Gg: AZFdTZcvMiUZog5x3N8QgXuMFmbXP2FZ82Fh2b41dTnd0HUGY6idvSKH7yt/AXtyObw
	1zrndBWpjSA+kaRapccfCdfTQEGuMfiihgWOzmNZ5V4mB12frr2BNGGXWyyT1RtkyztD4zh6V8w
	rZOeNkPrzsgk8AA4h9HCY6aLAFxqqy/un+b3YS2Ll7WbmjaldYkHLxZB2Hp28PO6FeU6JfQnuJ/
	v42/C61YWDi4RaGU7uUi11+uv4H/cFyPDsjpfmfTAzP9L7TODZ+smwRDzNf8lZjhp2QvJ0jI5UP
	aZut54Binv3riKp4SuYJJByFaHzdwXSLaJgXd+YWFavnDnXBWop8KkjH97yHqjcex+LcNQiXl4E
	K3GpWkf/3WyB7fRuThc60f8KKG2va2+UDfCOyezJI8lt+BHHiUA80Ekg7U/fmfFmvKp05f7vV/r
	LlJ5h8Qg7R2ZRcNhvCdpHjPxHi5tXx2EXpEh6lNMn/d/yl6ishmSUMLCTiGrNnbJt1aSo/G1zHt
	MuU013EAl1NR0MRR/gsemqf4F/vz0oaKSJRc6EoyIoBXV8mYJrm/QUoyn4cw5rjaUjmhPnlOfY+
	bbyXQq0c7BoyFwRn09PtdZN0wghLoS8zCti38L45ENB+aZAOE0+BzuXy/Zf+QJ44lH4LAq3uZGX
	FZ1F/EBkvDaftFCPI7VefvGYk+v6feaekpkqpqxTmEY9PFb2317q+KTA+
X-Received: by 2002:a05:6a21:8b04:b0:424:e38e:b872 with SMTP id adf61e73a8af0-42b41ffab6emr1479070637.12.1797584226766;
        Fri, 18 Dec 2026 00:57:06 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm8023304a12.26.2026.12.18.00.57.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:57:06 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 13/13] net: ftgmac100: Restore MAC address after probe clock enable
Date: Fri, 18 Dec 2026 08:56:56 +0000
Message-ID: <20261218085656.3904602-14-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261218085656.3904602-1-william@wkennington.com>
References: <20261218085656.3904602-1-william@wkennington.com>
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

ftgmac100_initial_mac() reads the bootloader-programmed MAC address
from MAC_MADR/MAC_LADR before ftgmac100_setup_clk() enables the Aspeed
MAC clock gate. On Aspeed SoCs, enabling a gated MAC clock releases a
coupled SCU reset that zeroes MAC_MADR/MAC_LADR, so a subsequent kexec
or driver unbind/rebind before ndo_open() reads zeros and falls back to
a random MAC address.

Write priv->netdev->dev_addr back to MAC_MADR/MAC_LADR immediately
after enabling MACCLK in ftgmac100_setup_clk() whenever
addr_assign_type is not NET_ADDR_RANDOM.

Fixes: 4b70c62b9eaf ("net: ftgmac100: Request clock and set speed")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index d2a631808dc4c..3a484baaac4a7 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -1966,6 +1966,10 @@ static int ftgmac100_setup_clk(struct ftgmac100 *priv)
 		return PTR_ERR(clk);
 	priv->clk = clk;
 
+	/* Restore non-random MAC address cleared by clock-coupled SCU reset */
+	if (priv->netdev->addr_assign_type != NET_ADDR_RANDOM)
+		ftgmac100_write_mac_addr(priv, priv->netdev->dev_addr);
+
 	/* Aspeed specifies a 100MHz clock is required for up to
 	 * 1000Mbit link speeds. As NCSI is limited to 100Mbit, 25MHz
 	 * is sufficient
-- 
2.98.0.rc1.299.g237ac43ce3-goog

