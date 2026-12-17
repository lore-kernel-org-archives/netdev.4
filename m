Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509369;
	b=tGyxEDz2lwe2bC7BpjkV+rIt/eccvUeXPvWiaBz0E920xbDAu5t1xuc+eqjW+l2FsmPi
	 Aep/Y+FsyC1uiZNcPN2MEj/EOSckMRqaUTEibB8VDowTJ/TKAFBOYf9PvQs7FybOdLL/W
	 l7xvoNPhc6HSsRn01HK/UjUdNcKkMDxhnSfyRhRYQzjmhKP1maoYg/XClQRmwRb2SSHLj
	 QsgrBkdTICUphWZK0x2Updm0ba1mNJnCPFItAH6yAf8WRPZTun4EqtwBxHiV1szGZTp7O
	 SawgxOnYosi7lb+36vuvvR5pzqObHLDY78vH/+zOs7PXDyAVQGS1KjnR2De+El5o2Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=h8kdAWeg+1A0kKF1DhySC1uSHpD41lWn8BKRJ4StEL4=;
	b=BIwvDDynI+q4EA63JbiXhd5znwblmDDOE/teyOc6aeaLp6ojB2LYQE8Jog4tjrwhPb13
	 CF2pHRSA8e5FIcyAvPgAAk01ej/fl09XYLYrc4TIFx92+2zM/WgbjqdAQURn2kc+DJQSD
	 qeXCXIhrKHym8aCqXiwS6P5jRrHsXGMOZhRlDE2bhMCc0OhiDZUzXuekKEPJMEwNmIgWz
	 2x+6jJWTGy3YJ8pKTdm6OLuT3DFxDxsZSo/xHYMrPkfQW2pf/Domt8xWWWGzLWoQhC/ry
	 P15FlFlgJ85T3t7ISEUm+2LxkUrTxx3fifacYdVb6hEBs4Zzinh3LXYZmrpxK4aGwrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wkdqDH67;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF711606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 12:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF711606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wkdqDH67
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-923f5ac8741so6541826d6.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 04:09:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797509368; x=1798114168; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h8kdAWeg+1A0kKF1DhySC1uSHpD41lWn8BKRJ4StEL4=;
        b=wkdqDH67IjK4w/vQWQI+ir9PvPLTW8g0EyDnAQp9jGtiD4uiaNC+/99/WcdhwWQRSw
         uVWs/26gIdPVozL90pKrLt5M+VRF6uHaAeLNx1gpKFFM0PfAuhtfCaYiWAWObhvD1aiY
         8aD70ClGMSlEAwiX21n9HRVe6hwniRXOn97afkPd2Yrs+YsT3YUfmXCxr7w0QuBYoBUB
         i5WeqFo1tGdXw9kFk6ePuLX6NU8SIlpCJmfoXv64qnImdHZJMiKnNalziJ5925Y423Dq
         91tM/CxQ63xh5+okfy7Y4DVnD9CpiCXICo9yvdGKQEV33gGeJuRIFaX0sP2T00pbiYpu
         A9Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797509368; x=1798114168;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h8kdAWeg+1A0kKF1DhySC1uSHpD41lWn8BKRJ4StEL4=;
        b=veh+5zVTmyVTrzGK6YgBJdVIgERVe5dt+HGvpgKXmHlBNCP/3+peHCM1xsZNfoaNvz
         t/yRI/rhpMd2LvVjptv9t5FkLbuDJLnacBXgiLkiLNNMchIrK55xuuSjlPIgQTiwdEZg
         MyY5w9e9EFC7WmSgyUfvwgO0qHe4dUOMmi1Kj8bC/co5ZS5cYC2WWaoPM6Y8gZcvdI+n
         NxjQ9yVa51/zpb5s/yyezOgQlaiM01wn8iySC59KOowOBBCxn7O8Ww9MuWY3kwFlwDfD
         SHvB+sENTLkw4PxS3brfTXEKCVHsL63hbrzO2YKXxyxkzAZc3axBzrPOUumo3QObjKFP
         ONmw==
X-Gm-Message-State: AB4q+uHq9I/OXEPlfvdK2KgKLKgILCEqXPCdKh1P5A9XNcwiK43MJU7x
	r544TcmvGH27YGEx4LvSUllaR1bvTl7Tew8rikCPlsjgAyMGwaAcgJmYANcAX3Je
X-Gm-Gg: AZFdTZfp42WBbYhsAglX0p8OGk2DnKj4YZ/gPBpeI5oqm8HxJ6lwc0emXgmHOhw78uV
	mG6Wh9IPyC1jvWox8CQ8D8/jMKlZAqrqMI000wN2W5C0q6IrRkk6f1DlNRAmaZcmb0wN3B9dCtC
	2S5jlXovcNadF/wqqaHbQWuieJaMzbW+REKZt8KVrUS6v5hjCM3rGUqHEwRkaFEi2gaIeVyb2un
	LWnOQz24blkwQLwfZnY5BPNczbf4UZULiiN6yW7kE6vXmwL/Ma4M/YRdjbEEwxePhF8LKeUl8JM
	+ZWGhMRuO2BoTmvdcDKd9JktIZT8gTtl7MxHLDCles0RWDcUyoxphOLyd3xLv9IJFZErYnZky9F
	cTeUbvJTD7AsR7QAyPNRUvo2F0h5A2fMC0W1OEebR5NaUhWH7haMr0sP8atuGkyj9QkvxeZebd7
	4DOk3POSFKtOkdr+bH2J1ERC+9ec43n0Dh3aNg6eid+Pql+YweCdhjYKMkV+GbbjgHhcUorfU2I
	GE1+vqYT7wS3fDci4KDUpT7jvIlHGkoGicG7+JDz/YsW19gmjERthXeKzXicqbSmoKm95kkXbrK
	m7/3Eh/K74fck1hLNp1alkxbORpfpbvKRpwecxhAr28ywwiVtSssJ7XrF52WehQOfqTCg8xxqzT
	IM9DD+L4N56HYb5MSHmqgtHSACmV3zvydnEtBRl2A8RP1FtLvjSU5LWdqkbSRIzFFkplrirOCVN
	UF49zjxrhvYvBe4d9z/giAeq3qQNIhaiI=
X-Received: by 2002:a05:6214:53c5:b0:924:1e9c:513d with SMTP id 6a1803df08f44-924533d91e3mr29082106d6.30.1797509367634;
        Thu, 17 Dec 2026 04:09:27 -0800 (PST)
Received: from runnervmdxvd2.5csalcq3rfeedcu34rrhri0gah.bx.internal.cloudapp.net ([20.42.9.225])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358707b9sm42433756d6.44.2026.12.17.04.09.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:09:27 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: netdev@vger.kernel.org
Cc: marcin.s.wojtas@gmail.com,
	linux@armlinux.org.uk,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Subject: [PATCH] net: mvpp2: fix fwnode leak in ACPI fixed-link check
Date: Thu, 17 Dec 2026 12:09:26 +0000
Message-ID: <20261217120926.2743-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.43.0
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

fwnode_get_named_child_node() returns a reference that must be
released with fwnode_handle_put().
mvpp2_use_acpi_compat_mode() uses it only to test whether an
ACPI port has a fixed-link child node.

An ACPI port with that node therefore leaks one fwnode reference every
time it is probed.

Store the lookup result, drop the reference after recording whether the
node exists, and use that boolean in the compatibility check.

Fixes: dfce1bab8fdc ("net: mvpp2: enable using phylink with ACPI")
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
Disclosure: I found this bug. Codex modified the code, and I reviewed
the change.

 drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c b/drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c
index 35adcee9aa..919de31b01 100644
--- a/drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c
+++ b/drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c
@@ -6826,12 +6826,19 @@ static void mvpp2_acpi_start(struct mvpp2_port *port)
  */
 static bool mvpp2_use_acpi_compat_mode(struct fwnode_handle *port_fwnode)
 {
+	struct fwnode_handle *fixed_link;
+	bool has_fixed_link;
+
 	if (!is_acpi_node(port_fwnode))
 		return false;
 
+	fixed_link = fwnode_get_named_child_node(port_fwnode, "fixed-link");
+	has_fixed_link = !!fixed_link;
+	fwnode_handle_put(fixed_link);
+
 	return (!fwnode_property_present(port_fwnode, "phy-handle") &&
 		!fwnode_property_present(port_fwnode, "managed") &&
-		!fwnode_get_named_child_node(port_fwnode, "fixed-link"));
+		!has_fixed_link);
 }
 
 /* Ports initialization */
-- 
2.54.0 (Apple Git-157)

