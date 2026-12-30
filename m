Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798615333;
	b=CcqVSIB0KgFSFHU1fptCVrHUUEMxqylYroDWMHLdE8eL7Dscc2GY05+9Q3Nnc0lotU56
	 GzZKP5xH6RL5qDKEE+0YOARDWdkomwTkVD3fhKJhk+/wF/F7yo4VDENVRMGmmmAe/OWwb
	 cXgZiw6YH4QclQiLqfP8whgoq1ikPVkh2mYop6nIQoUcMvKffKRgrL1GGNu088Fq0xI6m
	 hfVt+AMR94FYA5SKw5kByD+zFd2kugubvm4z9ssg9QaootzywF+sy/akrj07wTiN+iF5l
	 K1Vdc3pKGIvO1nBkhZ8jFQ+U+Xh4cgcZhikSt+Z/LfhEgeJ5QxlI4rAt2b8y14zw3YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798615333;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lCdUIHjodjCi6Af3yY0mvQcWEXFiZGMIj5+7S0VZdmQ=;
	b=koVY4OphBFprYYma4ufaynor0/gxYsRPRDgSA3YHd37+a+VZ5eNJpC3mdQoAPz5othz1
	 5UUM2No8aMO5OCr1kqHP9rEAepKTZeM2xJq62U0pEI+hbbwLyDdLxznK3MU7J58khiFNt
	 5nZeolAzUS4fNeBjaT+ZE2xKI9H+MVReRyvEv1cAh0jO6QuHvUN5CbAC2QB9p0nbr0X73
	 hsaew3QXMYjsX8rzW3fdYRcMH02nzHpjVo6bZLw0cbgnxpwktsQ7+XjCsTwe0mui5ywlF
	 k6g9bIiE5euUve/1Ej7R2LaEVz+GvflKaJpkTmGXWGQG8/oP7xZXHyKMhofLN6o/piw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=RmLQGsPq;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5679606A335
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 07:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5679606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=RmLQGsPq
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 1F0223F8AE
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 07:22:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1798615330;
	bh=lCdUIHjodjCi6Af3yY0mvQcWEXFiZGMIj5+7S0VZdmQ=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
	b=RmLQGsPq9YXCXpHGrvHB0RAVjkdDrG4CTS02Aw3N+I6iCInSdB2+tWC6sM3h/BRoE
	 B0KKC07vNSfuSX5FExPzd5gtW9Jk5cAWw+662ttaZxT2hIPVgl6QfSrzvddms6YP2m
	 yXluGbeDH0JREORJ99HFnIcAiBhfJnHjM8+UWOhaeV70oSJYMooZAkSftkRyOINMtK
	 kWcuylAkdZcD2B3dyBYgOJoDJKN7TENL3GOdDydkPPwp70yEPCCVIFQlZsWP/8iBch
	 ypNfB7htOBa6u4TZt7W26akSMXKDJO2bbfNukKY5BImojs6A0gUPc+zGAcvP1SYd9H
	 8L+BDsUzms7SE8Yo3qC1AcgkW+kyOADADyM80SEeZNpV1NRt2bu4zise3WRkkAPkkE
	 TQNBWt0J+0WBunuAxEJj844O+yhKJiiRsSTLBnhnP/ZBo6d6ARLY79tR8EjqOKlnWy
	 1UcWMhI7ikhPXvREMhIFGI8aYjGuIezNiZ9/pZV/9KM34C9rvm86csj1ltXwSoFVn5
	 yjwj/2G654FbE0tVMrLK6u6ZosdJFZkwywJJf4WcplfEdsFMN9UPT5mGgDMHKaMYzb
	 PP6AuZ07ePldRCP7uEZ9ZC+DAlkcJdgQRh1y5Yp2+w2egDRLFAtr+MYDhQ3RXuxIOO
	 FpkaI4t0sQj4H73aM+fKch1c=
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f7160c221dso20442575ad.1
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 23:22:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798615328; x=1799220128;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lCdUIHjodjCi6Af3yY0mvQcWEXFiZGMIj5+7S0VZdmQ=;
        b=jbOElqTViFG9vpE70e6Ra3IIphCxa+QGgjOoBmAwKkYbqZum6xvE0DShUO4SoGT9FS
         Ec1Wfqc1ABT1RzfDhS87Zg4E8o0WjZ8dtWE+QxYJ8eyyzJeWUmfA5g2urhvzWV6pniBA
         FfURHwOrT1E7UfER9y087Yt1ftOkg7NCD2AUd6Od8oW4lcvnIE2pSZzbQIgmNB3WQlnW
         esB2fgWtYC71EIjtyVF/X3mWI6a9PkHXDvY6zMx0vYKohpoWZrMoxiR/4IErt0tBUc5l
         /fvDre5di2bpcpdIJ+ZsVY+teDknWJqMd3Re45v73KLnTiw9Uqea0SyiuRweqGW+pmxF
         3Ofg==
X-Forwarded-Encrypted: i=1; AL+hErFjUvKIXFoXimCIAW07IcBjFM6KVEhKiahdZI6JxoDd3lfrAffQ8yDmBe9/idr/86bo0l1q/J0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+x4rxTFyPve0WI8Sp4wm7Q0BPxE9CgOcM61eJeHUB1rGp/ccr
	GXP1r/Ody0LdiJWlM1lbZLhLZwWD6wb1YDFi7WGus8iJErcWloztWItRk1yJLmxBNWB8Sy8rmtf
	z7hrArKLoRUiX3tHJm3B/RlWbcSOVVzJk85NrvoI5D8A2dNKvLwp8tDObJKHGHQQkcUMh0A+f6w
	==
X-Gm-Gg: AZFdTZevY9baK9s/q41ELw+055zbEyGscXb2qchGKv3gwuuzov924Hd/WukPtU0Z0Kt
	oYSurwG333Qdfn1vi5ZckVSY/xT1maKayFKwJ0qFK1Wzj9hTcOCGW4Tc5tikCUn1eZoJDLNypWe
	cVmuacf7bYN84u64komckkp9tWYIqaMXDYHiADgUua468FZRTB9BuZ1OMrjGm075PUun10fXEU9
	YI+w2YUL1Zp/9ruqglAvYrt1dmxMO/74hIgYKBVmHsPRrj8Dct3WIIVAWgtjp8RKhkQiNewlziA
	BJWoojQTxCRh9lksS0cR2fmp2ejyxS63tygbwMM7nXkoaElsKzDB+h/i2H4K4FLX3kH6xCynsaJ
	LPycQPAFVvn8O8IJWZT+h/DUkSbKny9uOFnnsTJOzgX4cOLRwwOoFBTRfN8vPBqUmCEzWoq5a+C
	IIYUY6hcyodq+ST1DsBQiHn7HU/14kNEhUzeZ2YyrFrvNNzmqk4okKAn/C72feCmVNHXV4ePIGi
	XFAlYMlAkn7tGnoM3caezYBKZSPVUjwfzddEVnJ5GEkmX0P8Q3f87DYMr9phUk6lEa2qfBOrivv
	kab5wL0uX4MkmFH3CiSPJPs9eQ==
X-Received: by 2002:a17:902:f64c:b0:2ef:d8ce:83e6 with SMTP id d9443c01a7336-2f771ac3733mr332302715ad.0.1798615328581;
        Tue, 29 Dec 2026 23:22:08 -0800 (PST)
X-Received: by 2002:a17:902:f64c:b0:2ef:d8ce:83e6 with SMTP id d9443c01a7336-2f771ac3733mr332302525ad.0.1798615328155;
        Tue, 29 Dec 2026 23:22:08 -0800 (PST)
Received: from localhost.localdomain (2001-b011-2008-0239-9eea-6db7-f2f0-74b1.dynamic-ip6.hinet.net. [2001:b011:2008:239:9eea:6db7:f2f0:74b1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a19dcd3sm222029135ad.11.2026.12.29.23.22.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 23:22:07 -0800 (PST)
From: ChunAn Wu <an.wu@canonical.com>
To: Dima Ruinskiy <dima.ruinskiy@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org
Cc: Vitaly Lifshits <vitaly.lifshits@intel.com>,
	Chia-Lin Kao <acelan.kao@canonical.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] e1000e: add more Dell Pro systems to disable K1 list
Date: Wed, 30 Dec 2026 15:21:24 +0800
Message-Id: <20261230072124.2122449-1-an.wu@canonical.com>
X-Mailer: git-send-email 2.34.1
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

Since commit 578294b8b60d ("e1000e: Reconfigure PLL clock gate timeout
and re-enable K1 on Meteor Lake"), the following Dell systems with an
I219-LM do not enter SLP_S0 during s2idle:

  Dell Pro 5 Tower P5T1270
  Dell Pro 5 Slim P5S1270
  Dell Pro 5 Micro P5M1270
  Dell Pro 7 AIO 27 P727270
  Dell Pro 5 AIO 24 P524270
  Dell Pro 5 AIO 27 P527271
  Dell Pro 5 14 P514270
  Dell Pro 7 14 2-in-1 P704270
  Dell Pro Precision 5 14S PW514270

The CPU cannot reach the deepest platform sleep state and the PMC
hardware sleep counters do not increase. Disabling K1 on these systems
restores SLP_S0:

  # ethtool --set-priv-flags <iface> disable-k1 on

Add the systems to disable_k1_list so that K1 is disabled by default.

This is a workaround until a proper fix for the underlying problem,
which appears to be a handshake issue between the driver and CSME on
I219-LM [1], is available.

[1] https://lore.kernel.org/intel-wired-lan/867b03c6-258a-4b0a-a79d-c67f35f60876@intel.com/

Cc: stable@vger.kernel.org
Fixes: 578294b8b60d ("e1000e: Reconfigure PLL clock gate timeout and re-enable K1 on Meteor Lake")
Signed-off-by: ChunAn Wu <an.wu@canonical.com>
---
 drivers/net/ethernet/intel/e1000e/netdev.c | 63 ++++++++++++++++++++++
 1 file changed, 63 insertions(+)

diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
index 6f85dab5c..38abab46c 100644
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -74,6 +74,69 @@ static const struct dmi_system_id disable_k1_list[] = {
 			DMI_MATCH(DMI_PRODUCT_VERSION, "ThinkPad P14s Gen 5"),
 		},
 	},
+	{
+		.ident = "Dell Pro 5 Tower P5T1270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 Tower P5T1270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 5 Slim P5S1270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 Slim P5S1270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 5 Micro P5M1270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 Micro P5M1270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 7 AIO 27 P727270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 7 AIO 27 P727270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 5 AIO 24 P524270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 AIO 24 P524270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 5 AIO 27 P527271",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 AIO 27 P527271"),
+		},
+	},
+	{
+		.ident = "Dell Pro 5 14 P514270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 14 P514270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 7 14 2-in-1 P704270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 7 14 2-in-1 P704270"),
+		},
+	},
+	{
+		.ident = "Dell Pro Precision 5 14S PW514270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro Precision 5 14S PW514270"),
+		},
+	},
 	{}
 };
 

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.34.1

