Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825239;
	b=xMU56nOxVMOvw74lx9URwohP2RY64df5BbsICOHc2xVFVcBxHlAThO/uAxza3+uVJwsv
	 mFJkxX4WGNgdXxuKQkGrY7rFSLttIeHrEIcBO5YECKj8lYVyzst6M+T/Oaf8+qF2F6sNr
	 ttCpnFKjASLKv0tTdpDX4iCwseVLrOU2X2b8Om7wyI8dzdxBuxLJc+eAFO6d9DEAfTVIq
	 1fFwEyjwnxlRppF/lH5MOYzfjJ1YvVhvcdfqsg0RDUafjQsJw5e549CeTc+UREbap6GtS
	 93J0soEfRRrJgb50AOCVyTx+BhBToHSUGuRFGENper1WdtLXC97R7kpqqRaKtAtBeOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=KvQiR3QTPDCUS2kc4UQBTlk4H0HSp4H6a4aa6kD2rLk=;
	b=W1zBBGHDSVpWx9iy4L9n0KvNag5LQsy9gpKwl85eHC5/xc19n8w2ra+wNbXeMD0VcVeW
	 t3PLGX+woFLUcoYOxYUFFpiQE2hblJ2drbOnyhhNEXlJM6kVIJfc5Hx7cCYvq0tCUgnd5
	 uV9wNIHwM7npDqbYL4vjkbxHoQCMBeCNw4dTj4keUnV3wfCoYithp3dLKrBh/qpDTxRpI
	 SQjCon3nlLKmRTS0neNmtoNBwmhhXsDobVF+nW8SF/bu/ASpIdL5Li4DsQr7RS8vb3YDD
	 fK6Ji0DHwOqhKyr5HMPW5jkfzr8R9x6sd3OOETILiRXZ5aPTMeKgThX2fBIwhld+a8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vuXzdUW2;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB534606A33E
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 14:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB534606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vuXzdUW2
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f1a4443407so4656715ad.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 06:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796825238; x=1797430038; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KvQiR3QTPDCUS2kc4UQBTlk4H0HSp4H6a4aa6kD2rLk=;
        b=vuXzdUW2vqGZV8m2v3fzp/IJ4B7Oy+aaYI2XqlLSQQzcHaxoSeUL3wHyWVMwWacr//
         ULs5beeYlH2wQZngbs1crDxXhU4Bw3kvqnlPJLTr0yfJu/9yw+nMBmrU03xJsW4R8n4p
         jhe5I4nwiaVNxOudhWItUaG4dSEAc8h+PuViJ8wV0sEKv3BAm+WSKXgeurpPRTdhI4vb
         94drTcGArH3U1L2nAQN/HDnxuMo6TYfZgkQhJtlVaGLJnenBka1YBZP+tcpVTQjEC93p
         j58riHE/nwmZnPEl72tVAxfrmUrgJ86u4C/zUMaMDkXMksC5TYECHK0kMVmAOGvRkUOO
         3vKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825238; x=1797430038;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KvQiR3QTPDCUS2kc4UQBTlk4H0HSp4H6a4aa6kD2rLk=;
        b=lbhqX4xuVWuLATA+6gnNqG1UC/VkbbQfLveqjSgbwPcMQihhBqz55IFVdpniZ8zErN
         NOd9tL1fsLTA0zGRupZnc09yuKREc/Rxdy1/8iKLgb2gn6rFS6R+BVTwKxluDiWo003b
         P8PICZf9R0T7n0FEOudDgf9ehey4XzbWQCdtvOv+vG6O6X3GOrfWZzYhP9di4fTYEDXr
         D4xUSbvnOYa/y/1TU8qcOQLnSMQBnzcyLqDa3ND0by4TiOrI5mtDGLJa4ujv7LHgVwa9
         jR4YN/L34xbiMfgAK6MsmmcV2cI2ZtGgu0Yy1JIwZfQdbb8vUqcTeV+sHuImEmmLYhZj
         vYsw==
X-Forwarded-Encrypted: i=1; AL+hErHGavhGv5s0nMgVf6OKhzr/cwQiNbs67IIZdLyBbw6UlQMjhdGUEbpZq5Zh6485TBKraHUg26Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+EME1s5X/Sgc2wpkH6j4ZYlmwonuUgKTDU3ra4N5+nSSI9mc1
	bDtFjQkK9ks4iBcojpuSEdK1JKOkoe09G5edriTioMdKyUBK5jSJCFT1Zr9/0w==
X-Gm-Gg: AZFdTZdMK/2+H405yaaqujK3yQYKMVRJx+N6RwKlB+uGq16Pcf8TUGjhYeg6Xt2K13f
	hzw+Fv/ZG6BX1T6kjdv5XEqvX7WNn9DSQ6NPDknglrNjHN+IljQai70URbtjYsERwYQd5hqzLWA
	yqQCrv69nLMrdyTDXDfSNnCa/m3ovqo7P8oDjg2lMj2eWdVvXrjY1/JhxbaGgX2y4H9cW4vGZRi
	kjps6jfUoaZO4+wWkEN+tfcPIcD/+VOlvBBPmE4tCc/nC8J6BkrVC7wH6oUoYJJbcZ4hZD12+YO
	Pn/OJGafVyYsSH2CbtKe/S6bKw/sxwZTO2I9dOHDOQCxrNz9g4ZCku/CxJgThmufcxBF+mdJlVr
	i4vs803L+WtuBryD0lZunEwUV56cx2BYeFVAmxsBEEN431IIxolV5jZCikx0me85FdEZukt9yTH
	H+5OMyTxAGqRKHqK5dsmKCy0FBRwsjz+A2IAcWk9yAT+IP4YD/Uxtfdxmcm43fhXSGUVuZ7oCa0
	LLysSmrbNm8KDrOeTNyVnfu3hi5HwungaQ2jP+wORmz7G69V55zjJa+piiTko087WpNDNEHVkAg
	6wy44Jke9s3VO0MpUgp2jtuK/XQpW2lzNIqRMlx5
X-Received: by 2002:a17:903:144b:b0:2e9:5ed2:c394 with SMTP id d9443c01a7336-2f42c596233mr26775405ad.44.1796825237700;
        Wed, 09 Dec 2026 06:07:17 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5a44sm17240645ad.20.2026.12.09.06.07.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:07:16 -0800 (PST)
Subject: [PATCH iwl-net] ixgbe: report active DA cables as direct attach in
 ethtool
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Don Skidmore <donald.c.skidmore@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 14:07:11 +0000
Message-ID: <179682523132.1752600.56310336593378823@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list

ixgbe_get_link_ksettings() translates hw->phy.sfp_type into an ethtool
port type. The passive direct attach types (da_cu, da_cu_core0/1) are
reported as PORT_DA, but ixgbe_sfp_type_da_act_lmt_core0/1 are not
listed and reach the default branch, which reports PORT_OTHER.

ixgbe_identify_sfp_module_generic() and
ixgbe_identify_qsfp_module_generic() set these types whenever an active
limiting direct attach cable is plugged in, so "ethtool <dev>" shows
"Port: Other" instead of "Port: Direct Attach Copper" for such cables.
The link itself works.

Add the two active DA types next to the passive ones, as the 10G-BX
types were added to the same switch in commit 483dd5f36f89 ("ixgbe: Add
10G-BX support").

Fixes: ea0a04dfc1c6 ("ixgbe: add support for active DA cables")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

Evidence that the bug can trigger:
- ethtool ETHTOOL_MSG_LINKMODES_GET -> ixgbe_get_link_ksettings()
  (drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c), phy.type switch
  :323-335 (SFP+/QSFP+ types) -> inner sfp_type switch -> default branch
  :378-385 sets PORT_OTHER.
- hw->phy.sfp_type = ixgbe_sfp_type_da_act_lmt_core0/1 is set from the
  module EEPROM for active limiting DA cables in
  ixgbe_identify_sfp_module_generic() (ixgbe_phy.c:1625-1636) and
  ixgbe_identify_qsfp_module_generic() (ixgbe_phy.c:1940-1947).
- Effect is informational only: wrong port type in ethtool output; the
  FIBRE supported/advertising bits were already set and are unchanged.

Similar fixes:
- 483dd5f36f89 ("ixgbe: Add 10G-BX support"): added the new 10g_bx sfp
  types to this same switch.
- 2a6d8f2de222 ("ice: fix 200G PHY types to link speed mapping"): same
  shape, new enum members missing from a translation switch.
- In the same driver, ixgbe_supported_sfp_modules_X550em() and the
  82599 SFP init code already handle da_act_lmt_core0/1.

 drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
index c98c440ccb20..3454a27fdee1 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
@@ -336,6 +336,8 @@ static int ixgbe_get_link_ksettings(struct net_device *netdev,
 		case ixgbe_sfp_type_da_cu:
 		case ixgbe_sfp_type_da_cu_core0:
 		case ixgbe_sfp_type_da_cu_core1:
+		case ixgbe_sfp_type_da_act_lmt_core0:
+		case ixgbe_sfp_type_da_act_lmt_core1:
 			ethtool_link_ksettings_add_link_mode(cmd, supported,
 							     FIBRE);
 			ethtool_link_ksettings_add_link_mode(cmd, advertising,
-- 
2.43.0

