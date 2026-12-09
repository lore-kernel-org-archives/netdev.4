Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824991;
	b=nESMzrqU5NWVrINSghX4qnzTi4SbBFT0bqSIAwXLB1hBnfNl8JbYlBwvJCm1x0CP6EkG
	 iJx/N2GYkEyTJES4gBXzcsJNyGsiZqHKw7QpZV2NXRQoY1NwezeIRvtgTK0SE0mjDEeZe
	 Adi7m27x2EwoeFhFdVDSTIx06iVdQ1pmjUb7Q0b1NlLuWvXkHEcLQaz4e11jLmfmptTYc
	 45S2D05iRJm9DeBeXWeKMMq4+PRS8rHq9YWB2VCs6djgQJ9hlag2bQIwQzuXT5lATILIM
	 n4b2mTPQsgmu0tLlXGSUd97jbSOBd1KIny8RkbLotyKQ4KPirpKkScec97OI0jBN2pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=2AarsYVFICkUbXajHrrufWQrnLcO8BtGc5fsl0PM+FE=;
	b=H9PaHCSMKp9fsJgV7UXW60QuywFUv2x6xgroBy93vvOge4YwgEqRqyYAKOx3PKcdPrqJ
	 rHEUsYz6xthm5OHGyp3Qli5KTZkxZyKxRS9jHMyb3tDL5vXq8zyhlRcu4NIyrcI+Rg3ZD
	 DOFSoYLu/gpkn/KCPYPcXo3MQ/NVisDb0GKWDVPxchyCVvoY6MZ/vnkG8yjMCXotbW6qq
	 kfsY9AzaEhTfrvSVIv0plBLI2mw5I8+JnqsreLAU0Eoz9l/hhJ7/bME4A/ktfKeRiXBTs
	 ddjxrwM4wx/QIXd+8QKj5cz3+yd4S1bejPyOPAXpj+J36kaYfi3tCpl9OP3rQWVoNlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c2j60Emg;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A40D5606A32F
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 14:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A40D5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c2j60Emg
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b3a42a4bcdso517586a91.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 06:03:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796824990; x=1797429790; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2AarsYVFICkUbXajHrrufWQrnLcO8BtGc5fsl0PM+FE=;
        b=c2j60EmgFuIoKgSKWDkPwqLr1I39o5EMvcBXYWq90HFqWQQ0NaGRzjsQ8vWBgk7N9T
         4NLlW6SpJWR4+xzboOO3sD1AJfKOWS95ZqPvHdAt5yJa20vODmaxAvM1K+EhHfJTE8PZ
         vsmMrl7Lizv5JchX9CcmqaJd9KVXdRAz5KyxVnaRlu88OoMf/3nK40xufGEzW7ngUc6Z
         lGTPfEFvl7cu67WyKPdB4PY9+cnrJM9tZa3cYPZ4e15deRXBk4dMJIkAMUS7qfJCYIId
         adbHGdAwlpD9e35tbI4edjVIlMoTFGbICnQNNbHUIU30uW7eHPrFl6Sqs9HEPQjhXcjm
         NlZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796824990; x=1797429790;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2AarsYVFICkUbXajHrrufWQrnLcO8BtGc5fsl0PM+FE=;
        b=lfKxBsf81TK3H3o7IljComQoe289T3116bfNItbUhxSZPyd9i/sxq7uGRb+2Y6Iv+j
         RTskm1eqwC2b5/yFvRZ+kjqi1aB8YvK2u9jXASovhgOrF2lEAz2iD6zmK9VrQJ49Wl/n
         DdEVdcN8NTGWOeb8MJiYiuX1tdZ6itm7IaaJRlqsmxnQaZ/Cb4WanySFrD5pGIxfzR5p
         FDIFAVwivRrIOTKXV/KY/MKtj28vAMxX/T3WGlOT2KSziSzCHIFwdHZOqLPn9/WBj0iG
         WHn67t99u4IRRYEO5MJlpM3jTiGTY6ffdMLT8YzZ6ixrdoS06HIBNMN4x4lcey0mcZmo
         n1Bg==
X-Forwarded-Encrypted: i=1; AL+hErExnBALDGfpny4UyQM1+SrCd9WZg3Qc9UYG7XgrK+jd2WHWw2Fo2hooFRxlgsewabkVxpO2LEg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEawqnR+FydVeXSrabgWMrjrfyJ3Z7QZUsv00REd6KL1IAVmX5v
	nwEmUS2BNjItK4PDldTPgkw9GDfTwOCQQaXblHOMPFmH+0/bSWs26u1M
X-Gm-Gg: AZFdTZeQie++JGBanwo3d4yPCSui2/SstOGVXlR3OLICIakSxbNXKTO0HaqMkEeOE4G
	ZVBkDFE8/X7PTYEKF99UjKJ3PsoDenqWIr4BzK8Z+l8rnII5jFQHU1mYb6WCzu6Fn18BcLFiWUw
	R6b1z4sgnb+kwaH43U+8bPeATKmtJ5Mrj4FjLNCz6knJ3gaoh2bQfSnPaXqhJG8dm5y5M78fjSh
	axn+DxXMyf1mTJRZMR3GM/RxWhCu/1lhp61Leq0l3wGrrBSqOsp8LA7NikCzomINqAjDM087Bvs
	LrUrNbyn7QbzX4S0RMZqDMZnLsJzDSRNJKeTJkt3t+Vf3Y6xmcUhSmZ7pK+dvNY7qX+XJXFX8mC
	xaC5Ml/IpJ5kvqMpWbuFfM5+brpn18PNz3IQzefGsGnxjHuoI81e193g7LsU65OYISnzVGY3bgd
	WWgZiMGXaLatqehBgKQngpErfEBTJv3q4NHUR5ICe3FPFGiAZXBsMwmTtvc81tULXCzeI7hW0wR
	HU16fb7YNcyWVUAz6zQhnafhAu4iAnKSvglRp8jmv94YEn8A67vGh1aa4PPKaxgdJ8ZsetUsHp6
	OKFryOxD5tVhl2dPEJ3a/o+1E2CnOML+J301H5NIQA==
X-Received: by 2002:a17:90b:3891:b0:3b3:b632:7f2b with SMTP id 98e67ed59e1d1-3b86f526485mr2798433a91.51.1796824989726;
        Wed, 09 Dec 2026 06:03:09 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884ccde03sm2267741a91.15.2026.12.09.06.03.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:03:09 -0800 (PST)
Subject: [PATCH iwl-net] ice: fix 200G ethtool speed to AQ link speed mapping
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 14:03:02 +0000
Message-ID: <179682498295.1750510.6111917676203606469@gmail.com>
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
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

Evidence that the bug can trigger:
- ethtool SLINKSETTINGS -> ice_set_link_ksettings()
  (drivers/net/ethernet/intel/ice/ice_ethtool.c:2600)
  -> ice_ksettings_find_adv_link_speed() (ice_ethtool.c:2487-2498)
  -> ice_speed_to_aq_link() (ice_ethtool.c:2436-2479), no SPEED_200000 case.
- ice_adv_lnk_speed_maps[] has ETHTOOL_FORCED_SPEED_MAP(ice_adv_lnk_speed,
  200000) (ice_ethtool.c:421), so advertising any 200000base* mode hits the
  default branch and ORs ICE_AQ_LINK_SPEED_UNKNOWN (BIT(15)) into
  adv_link_speed; ice_set_phy_type_from_speed() then finds no 200G PHY type
  and the request fails with -EOPNOTSUPP (ice_ethtool.c:2741-2745).
- ICE_AQ_LINK_SPEED_200GB exists (ice_adminq_cmd.h:1269) and is handled by
  the reverse translations (ice_ethtool.c, ice_main.c, ice_common.c).

Similar fixes:
- 2a6d8f2de222 ("ice: fix 200G PHY types to link speed mapping"): same
  omission from 24407a01e57c in the other translation direction.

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

