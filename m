Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009014;
	b=F6/gLeSz2QHzWrme0xiXV9RFJmYsyWUwoe1jJ7RH4LhT4z97v/3VKQZnSHt18mMvwf+M
	 KaG5lqGCbavUYmNO4SgFe1LVQSNe/EZj45Ql+8j76kJRW/yd3xxXlsMsTGvv9nvX6iB2U
	 1lYZWjcTV3osr8xT+zUlANT2SYRMfW6ZjQsK/DVWE9CxvygS91Ata9gIDWqwSzOjimCcl
	 r7OYd/R+4GwS71qyNtuE6sMg2Arlcl1HvIl0ai9Wr6p2S48hYjmq6T+wtMIXW9lMr5bap
	 z1P1TIIP5mYSGRINKFEMEzN6mW+bKPK1cHcDEKnRUWjCMjGXXksxEou4tNo8ysFTmYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=r1SmUk196eUO7uGktg99FSKZvSSPvasLLbdI19H4l3I=;
	b=1pEP3K5wVyuiun+px6hbapOEnKl6guDSl/f1YBF7YeeRY4/DlJeCQaqqYk1Wgb2Lt4WT
	 /l3cEBUduL7GJ9WjluJxVatQwA8gav5jpzZ9fbLZ7cnggazoE6BshyepVJo6/6NRzFs8s
	 PvcZYszUoYXOmluRC4RTTJXluLblEuzVkYIswJtagUczO/0s2MUX2xSz823yRStHhGVus
	 kNj/Vx8lsRiHWyJorgIYz+aS+uxiCLpeMxmhy4Iu9/nN5JZ0f4thmizseCRRhZnBYDUAB
	 wNb/U9O90CKE9fT+EyKGtu0MFUtVtgENU/A9K5PE36tzsrEcDS98fBaPo5wA/9x/bqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bwnbKXE+;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D64C606A333
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 06:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D64C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bwnbKXE+
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f7763c26e0so6115505ad.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 22:56:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798009014; x=1798613814; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r1SmUk196eUO7uGktg99FSKZvSSPvasLLbdI19H4l3I=;
        b=bwnbKXE+13BNFtFN3bGZHFCuRI7n92i/VyHR8M/gaSaHB29PARUT86jdfGVUIOm8Ut
         c3BJ8qoeEfrM64TuCx1ZIApIt9RQJ6fLn+3cT6Ozcgw7Mh2PFUm8VVmSv3QVkrK1lzkk
         FVTzDisoVlIP+UteGeU0ZfgA+Fqf3aFhie1RvT/UutgjZ4u1pG+HhIZcF0d2LPOpVreL
         ed4U45rkhFqJNIsYwZB0WMFig67dYS0O15ZCfwDjjUu1FYX+XZP72qdVIqYlokFt1Kuw
         OW/1bZFyEx/M0jPQhaGDSVEdRtywrHsZf4HX+mBEmqUkTGXx8Z5gJJ+sZSXpkP7BLBRw
         rwrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009014; x=1798613814;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r1SmUk196eUO7uGktg99FSKZvSSPvasLLbdI19H4l3I=;
        b=CW7CcI711psh9e9iAcURqFlqt9/WSn5/ijqGL/zjU9Wy5iAt4p/MKQrwP02xmfkJJa
         Eu+A7CwlNRP9N+P//DA2GtmbhzVgp56u38czUIZrlrzuRCoZMXnuOu6P+mmQ1iteeBY6
         v7L3LoNixnfNBfOhbmGR1HTFWxVy4/rsdSGrizSNvzJ+6jOe+1TYtgeCnOMpA01c72uY
         S0XNgwXo+QeBHOQfoft5bXnjgNmEyySzNaSVCk2z75T75PAKPUOkfrYB5l2C2/KXMuAU
         WmoL9tTOYd/36KQHsDF9v5gDuuAcnb/v7YfyQb2APA9s2cPpwNbdB2FX4/yQe0w3vkNn
         qe3Q==
X-Forwarded-Encrypted: i=1; AL+hErET0M3spcyGCILblfh9fv+sKgdqwFYxSR3MhoGHom2UXnba58lpG/6Nyj0PyU9jgLkXj+I1KBo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFn7DZvmlWMM9+snypdznYHPpSOrFy4SvCgrwtAIiceCkekEqoK
	5ImRoTstswCSgf49Cd07vK7YP7bodNtB5bfKppZb3b1AGiSDg2xI1ppI
X-Gm-Gg: AZFdTZchQbwC2nf+wcd7w17rldUTHEiSvohnO3cVEC3sNEwaH8uG1sYkoX9MQ+unOpX
	hUNM27i31gl4gq4kCMhJbqB6+xWgm/iO2EU7hC124MUmRakSGEOT18nbKtFTadowRrR9IHG/RjZ
	ltNdtv9/rYetyEXoPSFuZHx+DAWb9Gtqg4R7xPMi92ySxAvz1x3cYcbn/fxVcvX9D67hGppnM8i
	gIBwHaWJ3/ORxVYHfs4ZpN73aufk0HhPcfDM8u1FwxMuNWb97LohWq2ctZ81gUmYDpgCCJTe/9J
	D2OJEugStcbEfT/ApkaeuN3monSBo8maOzOaY8r8tw9XgjkYNIZOr2ALKAxTCF+92GSQ6kULeEB
	mvIEUuSbMJM77VDPib99WdWkvIN2raqRmgkSeHMJ2Slwf+xRdiOOc5MtvuVZoHeJ1xCU3mYTrpN
	yr2kd3mqI1bEKiZvEMMOsNLQafEbp33/Xnu+eXsPXJMzMg5SngxR61G0os+sFiWfSwqRPi1mtgj
	mDNb7lfx3Ir94Xm96Hii8vURWMla8xM3Ln2A8HjoAZYjZ81GSvpiAga4Ht6P6K29RyqDx0MIgo2
	LFHdSGPzaPiGdlTLShfztYRThqSXmVSEnVEFrY4q4vWM/kzsVoubhNjbJ7yGQXtsPRlJokYzncU
	HxT07gPM=
X-Received: by 2002:a17:903:2391:b0:2f7:6c4b:e07b with SMTP id d9443c01a7336-2f77237335dmr43226605ad.52.1798009013854;
        Tue, 22 Dec 2026 22:56:53 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4fdc52sm85924845ad.27.2026.12.22.22.56.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:56:53 -0800 (PST)
Subject: [PATCH net v2] ice: fix 200G ethtool speed to AQ link speed mapping
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 06:56:47 +0000
Message-ID: <179800900787.3076131.17741693885420815262@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list

ice_ksettings_find_adv_link_speed() walks ice_adv_lnk_speed_maps[],
which contains a 200000 entry since 200G support was added, and
translates each advertised speed with ice_speed_to_aq_link(). That
function has no case for SPEED_200000, so 200G is translated to
ICE_AQ_LINK_SPEED_UNKNOWN instead of ICE_AQ_LINK_SPEED_200GB.

When a user advertises a 200000base* link mode with "ethtool -s",
ice_set_link_ksettings() then finds no matching 200G PHY type and
fails with "The selected speed is not supported by the current media",
and the bogus UNKNOWN bit is stored in req_speeds.

Add the missing SPEED_200000 case. This completes the 200G mapping in
the same way as commit 2a6d8f2de222 ("ice: fix 200G PHY types to link
speed mapping") did for the PHY type to link speed direction.

Fixes: 24407a01e57c ("ice: Add 200G speed/phy type use")
Reviewed-by: Tony Nguyen <anthony.l.nguyen@intel.com>
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - No code change. Resend targeting net instead of iwl-net, as requested
      by Tony Nguyen, and collect the Reviewed-by tag.
    - v1: https://lore.kernel.org/r/179682498295.1750510.6111917676203606469@gmail.com
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code.
    It has not been reproduced at runtime. Compile-tested only (x86_64
    allmodconfig); not tested on real hardware.

 drivers/net/ethernet/intel/ice/ice_ethtool.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_ethtool.c b/drivers/net/ethernet/intel/ice/ice_ethtool.c
index dffa213734f1..869477d27b31 100644
--- a/drivers/net/ethernet/intel/ice/ice_ethtool.c
+++ b/drivers/net/ethernet/intel/ice/ice_ethtool.c
@@ -2471,6 +2471,9 @@ static u16 ice_speed_to_aq_link(int speed)
 	case SPEED_100000:
 		aq_speed = ICE_AQ_LINK_SPEED_100GB;
 		break;
+	case SPEED_200000:
+		aq_speed = ICE_AQ_LINK_SPEED_200GB;
+		break;
 	default:
 		aq_speed = ICE_AQ_LINK_SPEED_UNKNOWN;
 		break;
-- 
2.43.0

