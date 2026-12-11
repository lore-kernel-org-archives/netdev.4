Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796964825;
	b=Vf5ZiI83h/JEiKQnYZ9npDmAuJED2tPrRe3egDbbmdxIJ2sEi/pGa5XMWZ5sBV7L88bb
	 L6CHgyaRfC2O38GiYo22bHG97pZmncC2TpJQRHGJGuYuCsWAx/XADp2c3Ill1y1zB0yKj
	 oDww4MPKx6cgU1iebTroHUnzS0qR/cM5uR41X6rXgM+ciHWanAbuVv0stFoDTvJRdAMDy
	 rgJ5rFZJVMSwCFZOWKDrccnei72ffvl2sTz1ttX2be//F2oOlU3Tf+Ou3ffQAQ/m/TZuq
	 0VTEv1lCbUFkFXCPX3s2Dm9x5bTTcxUahP+IDou9k81jl4+1BZlX6Z7KeId/WvqwBhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796964825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=pSGVGy0YhEcntr82i6cteR+TgYEQ9jVIuqkZ9avqUao=;
	b=NpvFsz7dNkF73ESln7NHeoJWn8M536V6QoUWlwG0EqrkwPNb5nWmcZKDaOLj3aRsPq/3
	 2UiqJ+DccLRPFyX44D9coEYKEdOBT/vlqq4OFiXA+gbB5Mn9W3TdsmFL6J5sZmJNu/VZJ
	 1Pf64TGVI9R4kalZeRDZoaT3QSqrphdm2h0NiAcQus4i96hjMzrJWkxLeUx1bHZ5EPjPj
	 PvOhMtGqJxFELimoMJdAd1JgtNjOyQZkPNz3VdsCK6q7YbutdK7bjBhzlrygo8k80urdh
	 jlv2gWUK9+loDuBdHd8EbLSY0MG215rVdAmTrRDqRr3u2pDI9JGQnHMi718nnLotY0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=up6zJK5k;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E340606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:53:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E340606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=up6zJK5k
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so158268b3a.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 20:53:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796964825; x=1797569625; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pSGVGy0YhEcntr82i6cteR+TgYEQ9jVIuqkZ9avqUao=;
        b=up6zJK5kSwgqfjBGKQp6PD931/oZ391IC3jvsk1/i77pRjV3MLh0sjgYnoJc9lfy0Z
         TmYcfxXOjcDL1GpAbjZXB4J9rMAFbG/fCGtaycD7jL8C0ZjwsKAfBe/L2Q40e/h3ga/u
         USOj6mqZTh8Nrk8oNPEm/lD75fMGqcJWjOC4AXYnPoVblnoA0WtD9CxlcPkZOybPHi7j
         8IM0+ho/p21HJMZYfnGB9XFGwLseTKB9kebep+owFw+UMz8JZNL+7MFEE+acRPkV6O7f
         Lmq0h5ZaZGYDI/Sxr+NoBVJAFUbZFrSubRyITtKRDTI5R4zvOlKc7vz45O6LfsuxZvQ0
         8GpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796964825; x=1797569625;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pSGVGy0YhEcntr82i6cteR+TgYEQ9jVIuqkZ9avqUao=;
        b=DgePpD0XbAyVG9g/z71XcPL2YIiklDl/KP4D5wsUK5ZHUE6wZqSE/rNpS/BdszK1G8
         jtl+wLe1tE2VsOO/MyWQcfRZITG2EMuOR2X+YNhEZhq6RBBeSkpVuSSb0FzARfCPVP4L
         HWs9WyUIZd7GR8jv1nfK1d4Zg3+QqYFSTt8ktWJtqnoxMfjN48nw4NaJVdHUtp8DSscf
         BLVmQYP4GmSwXZMm7BT1Gw+oa5lHlsXwf8RNXBvhn8MuOLXrZ+05BfDOjAY744lh75Pi
         si2uchKi36cBgdXdvBB2Fwv/r4zGHkOzFPI1uruCMaw158zGijnuwsImBkFzhMIClTsS
         NiTg==
X-Forwarded-Encrypted: i=1; AL+hErENb54HXg9s7O5tnxDW9XE/atjPROUsGYRXqfkLY0S4m54y3bnVFPI+qgNXfuQB8x6oOv3jGh8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFD88xaCIK0Vf6pJWarNjflzQ1fWy4MLubPewVxMlHNAF99BfDh
	QQDopMSqwSLwitsAUXCqViKcD+iGOayQL9BHgre1MmPc+gaLedoBhNkM
X-Gm-Gg: AZFdTZfblk3KhGUAVOXJGZiourV46KyhiKyFbb/O1ribDTQoFCNHTk2+XNXX3IWkdK2
	wRUgrLOShjnpHyIhns4y22pDqVYU7HhGCqqdoroUnjk6uzJdE9Yxwk7mea9nI9VAMHlnXr+Y7ho
	bo5zdn1k+XD5ekvTNDmL2u50F8JAF6l2lh8qXIkYZ1c6UjNcOv5gm41kU4AHE0zX0kjUbJ425zW
	66M71EaY2BLqszmsbW8fR64M6nWInWz6k04rOeou4OiC18+XEvYBZFHBDA8gPs00fE9/Mv3HR4w
	BrjUU1S/wiDXaYVGizjHuT2xUNoFkxkj3ptS6xDaAVRRE/ARjeQ/71+B2jkmvMs3cEUj8ezh3Dw
	Ac8Tp0WaLzILJVRrsdvJpMTeyr5Kc6UU6luGnsCVfaeVDcW4TvSGSZVNZ2gQVSVjDeLyz9B49Bn
	BCVttUXE7KCUgDQOZkniTPz/Wy1cMzeT8kjpFWOk8BwprwlsSsgT733DO5WAlsQd9qGhKscmCa+
	YIK6PaymMOt1zwwL2FUOV6t28jaGlOasw1Bu7JJcZJxoyhSKX5SofdGYpV/MH9p6EeKMEof6SiS
	b6RbMe1YbkcF7Nx4CgqMVWfhMR5OwdCE4zI4dKyy
X-Received: by 2002:a05:6a00:2996:b0:8b5:c1f1:e94b with SMTP id d2e1a72fcca58-8e7c5c3319amr1599812b3a.49.1796964824617;
        Thu, 10 Dec 2026 20:53:44 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f283f578sm682980b3a.47.2026.12.10.20.53.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:53:43 -0800 (PST)
Subject: [PATCH iwl-net v2] ixgbe: report active DA cables as direct attach in
 ethtool
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Fri, 11 Dec 2026 04:53:37 +0000
Message-ID: <179696481769.2233426.18330920650145429874@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list

ixgbe_get_link_ksettings() first switches on hw->phy.type and, for SFP+
and QSFP+ PHY types, then on hw->phy.sfp_type to pick the ethtool port
type. Active limiting direct attach cables are missed at both levels:

- ixgbe_identify_sfp_module_generic() sets hw->phy.type to
  ixgbe_phy_sfp_ftl_active (Finisar) or ixgbe_phy_sfp_active_unknown
  (other vendors) for active SFP+ DA cables. Neither is in the outer
  switch, so these cables hit its default branch.
- ixgbe_identify_sfp_module_generic() and
  ixgbe_identify_qsfp_module_generic() set hw->phy.sfp_type to
  ixgbe_sfp_type_da_act_lmt_core0/1 for these cables. Neither is in the
  inner switch, so QSFP+ and Intel/Avago branded active DA cables hit
  its default branch.

Both default branches report PORT_OTHER, so "ethtool <dev>" shows
"Port: Other" instead of "Port: Direct Attach Copper" for active DA
cables. The link itself works.

Add the two active SFP+ PHY types to the outer switch next to their
passive counterparts, and the two active DA sfp types next to the
passive ones in the inner switch, as the 10G-BX types were added to the
same switch in commit 483dd5f36f89 ("ixgbe: Add 10G-BX support").

Fixes: ea0a04dfc1c6 ("ixgbe: add support for active DA cables")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - Also add ixgbe_phy_sfp_ftl_active and ixgbe_phy_sfp_active_unknown to
      the outer phy.type switch; without them active SFP+ DA cables from
      Finisar and unknown vendors never reach the sfp_type cases added in v1
      (Sashiko review).
    - Drop Don Skidmore from Cc; the address bounces.
    - v1: https://lore.kernel.org/r/179682523132.1752600.56310336593378823@gmail.com
    
    Similar fixes:
    - 483dd5f36f89 ("ixgbe: Add 10G-BX support"): added the new 10g_bx sfp
      types to this same switch.
    - 2a6d8f2de222 ("ice: fix 200G PHY types to link speed mapping"): same
      shape, new enum members missing from a translation switch.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
index c98c440ccb20..64766328d72b 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
@@ -323,7 +323,9 @@ static int ixgbe_get_link_ksettings(struct net_device *netdev,
 	case ixgbe_phy_nl:
 	case ixgbe_phy_sfp_passive_tyco:
 	case ixgbe_phy_sfp_passive_unknown:
+	case ixgbe_phy_sfp_active_unknown:
 	case ixgbe_phy_sfp_ftl:
+	case ixgbe_phy_sfp_ftl_active:
 	case ixgbe_phy_sfp_avago:
 	case ixgbe_phy_sfp_intel:
 	case ixgbe_phy_sfp_unknown:
@@ -336,6 +338,8 @@ static int ixgbe_get_link_ksettings(struct net_device *netdev,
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

