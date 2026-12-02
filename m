Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796177762;
	b=VVbXBPg99ExAQNa5X3zDn/gTTvyb7gx2XJlSoZ8H3C9LchBN1OoFAcgNqqrrvNXYKgbT
	 xKecHriA60vx46iwsBNKvMtArK+7ZhYJgmI07wm1z+1uvZzg0W18S79leeqyncdl/33ja
	 wDbZn9tT/gWalYF172v0oqcg+5LhwLnVbvJmp46mdwWNu65n+6nIhMjnIsBQktJX7K//I
	 lGkbPnpNn3+eNjHrOYh4fTucLY0+Cd+01b5l9aqYLrPES4BaqJ2dlauywoSeGwXAPRxjF
	 vz7Xu+piSDOQMB4ow2VflC8a1rz3LwBwq073Ml4H38kVzYqtPZZVmjtsJT09g7jv7nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796177762;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+859t5YRuZuT2XD77fAChClP0JiPVc6KwwM6pVbRCiw=;
	b=JFMThRJdjubt5qZgJvFRRJiV4120DlWVm1gqjlZHwcdIHLGAdD+HVMB4ShSxWXnv1vBW
	 mh4MfGCr1X6yMYPNP1zXy8kgKGbCcM8r0hMWmGs73RXngZezWI7E4o15fJ0fgFamAsbQd
	 quGqGSFDPtT450iIokBPWKa7qb2sd7EjEX/EdL3Tt92nvSX7EPSMpi0oMWbECxxAXHSdU
	 JJnNgRJ+Z44V8yfQOHbYjzY2bJR7koxEs95KC7VVrgq+wTNGq9J/CW12TbX34Ty/uX7il
	 Jytno8li5qMafHo1pqzd3Rhq6i6MtXUFjgGqmcxFCwLTpFwGeeOAHhY/iJqehOPA8EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=hME1Yudj;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10FFE606A322
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 02:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10FFE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=hME1Yudj
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 3F35E3F6FE
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 02:15:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796177753;
	bh=+859t5YRuZuT2XD77fAChClP0JiPVc6KwwM6pVbRCiw=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
	b=hME1YudjT5lT6PKYEAnpO4qlW5qaFOp5EfobqQqHKDc8eJtuWcnzReLucU8z4Lizo
	 AjYnadTULv49cpy0Y7efhKcvrLMdIsJD8mtLjtK0H1D02GbLPkBs5uRC0hfcAomd+5
	 1c6s6JoDg1kqMO3e33NuL17HANd9p1gEBIp7kjdyzFeQ0OElI0gmVCfTauhufC4QDZ
	 s5AQHWBHc2+Ljj/2m87DWeRA3FHXqQmMVZLjDHlwfPugQ3ldvwQ+WUiR82CNcfkg5i
	 ShXfjqJu+UmuaBuB0Lrex8IQQYU+fP5/zz3QsETvUDiIUVH0HvTuLMxQeF7L2dIvik
	 UyeYyqxFt42X4bm+qOkz+bSHNW1HGe7uST4BKYMUuzIEAqjU5QrXCWhD9e0bVEZwMI
	 a2qZKYvnvnKwuDOt5V41hk4TBW1bG7fL0TKbe5LmU4cu6IFfevdZSok8N1tO8UnWWZ
	 Kx5qnMSa2RdEyTwLUG8of/aVRysKfj3YwowBUog7fGXTu/wnOe7jldjG99630xxTxM
	 BEMsEb5TqOcCpCly0EGb5CiCXI+zyvriO7h770MqiSMSkNvHOxLvl/nH3dPz6i3hwT
	 KvVSEDRsePcVTWYokxbuYdsg0k093lWhlxj71Nu2AjzKEq8o1jP+3mqVQyf6S9Pisn
	 1xUsusyzraI8t1feI5cgrZys=
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdab8a72e2dso258305a12.0
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 18:15:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796177752; x=1796782552;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+859t5YRuZuT2XD77fAChClP0JiPVc6KwwM6pVbRCiw=;
        b=YgVvR3V34p4EoOb/ZYwDS4Rmwy8FA+MZsgJ30YgADsxvVheH1kd4iJyBBY8XLsyUf8
         JQycnMl+ZiFfEW5x9fXgFqIBknvOOOQbUlAaEWQZefUf3E877XqE++EeuEZ6AaJCzzFG
         4x5DH/2OD4SfhY0DoiKtXIyo/yV3pk8173HTPIkB0F8SsbM7Md9N8Ku80leis5rLNOCn
         xGPsT8HCggHtsG2QZumZ+FLeJeaGUGS6mNqxRdc7UvdOqJqvlWNtygZVmb1YeS75dfAH
         2SWEqDIBGkJYAtrvQj/gx0vRJy4bXJB4MAeyDy1x3pZQu9eaFaOyed6XIeifnzpn+SDp
         KaUg==
X-Forwarded-Encrypted: i=1; AL+hErEnKKqBAWKWMOtKKGXKZJ1hDXiOdP0QeAXRNvLPDgIQYD/N6uTU9kmn61uyrVcvlZ+xTc84kw4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/NoyG2lF6ZCCeZuj/HUYeQmwCi9hOGRwT+7fLm/33Kk7WUGXKH
	ey3cr+eMuLvKYJtdE5uKz8N6r+0mFrDD9kiQnQ8XTREgbA17e6P3Z5h7lw/KJo0aIXUeWxb92c9
	p9YUJSPxerf6ZWE8GM8vcpbtVMwrvm0onZ2DBCO94pBJAPLdESlpsSWZdaM6jTPDA+6HpGPn+wQ
	==
X-Gm-Gg: AZFdTZd2Ntgx7MIjvVDSGsGMT+7hfle0Ec/ElLn4dcJrXYL5LcjuQ/tCyBSXN6wi/w8
	RmvkEbSj/T9uJkBoAcCfv7wwekLnICcDaveKTSHn9pWkWWXqQrWk6Lg1K42RTca23jX7lo4wnQg
	+9I7KyR9yywzwh5yE1gkqd4uB08vQ47/EiDRWJdAukzeVCoxDIubO1k0ZzKY8ioAuoZFMuWnNBQ
	pxhMPS2z+DbzopgQqbwoUUk3iGpe+Z54U24o/+1ed5tP5gyGzBRwqJ4ZRU0G5TQHA7LtVN/YxfJ
	B6BgGSPWm06tj2ThTYkmhOoHYPLuiynPQw9orTdGGUSb53BigrKaxVRBdxPqvomRCcvn9qfUM+C
	F3+GS34WPS/OQjLQjsSaqj0kfx9NogCP2ZysrK28HDiquBhdFe9F2oSEtVM9bUNlX78/GQ3A0vZ
	0Nvh2JuZFHWcHl01aENcKZdV+UaoZRhtzpKAAVO/pXh1INK7hzB+vpBhiRb0zjEFsJ9fg8s9W1D
	lGVn4ANaVNUEk3TyjpezSSDQw2E9nSygcz/CiPhjPxJMI4pmPmER3OgokkCjF0n/MAaQBv/R/mr
	K0OCkYlKEaX243kJ
X-Received: by 2002:a17:90b:4a48:b0:3b0:9984:18c6 with SMTP id 98e67ed59e1d1-3b41c907e3bmr60085967a91.3.1796177751671;
        Tue, 01 Dec 2026 18:15:51 -0800 (PST)
X-Received: by 2002:a17:90b:4a48:b0:3b0:9984:18c6 with SMTP id 98e67ed59e1d1-3b41c907e3bmr60085924a91.3.1796177751222;
        Tue, 01 Dec 2026 18:15:51 -0800 (PST)
Received: from localhost.localdomain (2001-b011-2008-63d2-c5f0-dba7-fa38-79b6.dynamic-ip6.hinet.net. [2001:b011:2008:63d2:c5f0:dba7:fa38:79b6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d63728sm66935681a91.8.2026.12.01.18.15.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 18:15:50 -0800 (PST)
From: ChunAn Wu <an.wu@canonical.com>
To: anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org
Subject: [PATCH] e1000e: add Dell Pro 14 systems to disable K1 list
Date: Wed,  2 Dec 2026 10:15:42 +0800
Message-Id: <20261202021543.119996-1-an.wu@canonical.com>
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

On Dell Pro 5 14 P514270 (Nova Lake, I219-LM [8086:57b9]) the link
comes up normally when the cable is connected before boot, but when the
cable is plugged in after the system has booted, link-up is first
reported as "1000 Mbps Half Duplex", the link drops immediately and
comes back as "1000 Mbps Full Duplex", and the port does not get an IP
address by DHCP.

Signed-off-by: ChunAn Wu <an.wu@canonical.com>
---
 drivers/net/ethernet/intel/e1000e/netdev.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
index 6f85dab5c55c..7d50cbe5f249 100644
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -67,6 +67,27 @@ static const struct dmi_system_id disable_k1_list[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 16 Plus PB16250"),
 		},
 	},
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
 	{
 		.ident = "Lenovo ThinkPad P14s Gen 5",
 		.matches = {
-- 
2.34.1

