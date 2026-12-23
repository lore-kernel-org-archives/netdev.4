Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798008978;
	b=eTjEgc6Q5nJIaC/j7H8frkq8FLiTrtOmvYa2501PHdtSp9a1RsYPazglQXz2omoBBo+R
	 cnSI9z4KYc1VpzCjlkd0/qHKL3p0Wd94H74CElPfd43G+OA9YzvuG+GxmNhQlq1egv6NO
	 CuZFiPfofLoXoa2YP3NQsbfZ+8AOUW7Zo5/NbOM4exQ7yZqFGf1GfSZFM0kzMbAX4bCHs
	 t+fkotiDNPaF8OKjn+FARfABmf+K2FjbglVEj9PNO1AdVxcjBEvPzEVyaoDmqXZqsuqHf
	 hweQF7DZzEMUzym8Co3YlcQUQVyxSAFaWiz+l02FfKdUyaxdblGjvwc0wrO3GN56RyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798008978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=TfM3zrQ4TWkoO4T1/KPPvagdGEPi95vgMv3uficSjrM=;
	b=XV6v9WLJbU2VIl6drwt9Yu+OHDUWgJPELW5ckt2KrMJ8Whr74Oc5UnOVDCNZW+9anXCp
	 dvFx0uEy1m+UF76nm1xxDTPN236jdRf0Jo66QjYcwF334npxtgM/BxSEwpkNteNbaEtxl
	 IMJk3aK5RpGYmzNSU23zWo5BP1OPZ/zdpDC2ImgHyEBZtxQlwcH4V5Q5QgG7GqSZ+Ia30
	 CujD3ZpI6TaSRVnuq+4vSUIBjhYR691vpQoShyTWQKZc1qXrzGY1yrYbqk6E8lfoel1gj
	 CTiaeGzLPytoP8qWDYkCHd8hWyiVYdlqYOOQXsYMZIBc9xEGOVzUBLyFlBfLQJcGvqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o2W7e8mt;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A4DD606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 06:56:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A4DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o2W7e8mt
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f7607efdb3so13277905ad.3
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 22:56:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798008978; x=1798613778; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TfM3zrQ4TWkoO4T1/KPPvagdGEPi95vgMv3uficSjrM=;
        b=o2W7e8mtpZueJ1yxjd2wNFLbeFa4GsyVJaaiVUs4RLQrlLD8C1bNB4WXpAE9Hea2ik
         DbrjCHiYW64QdSSh0iyat7zz+nG1r54RM80VK9nuMP8d83iEwD96M0r8AwtKCHXqd4rS
         W7PBEDvil/5GEZGWqqeOnRjRpU5QrLa80BFtFuGQuZo9LFRk/sqTEw4hvszUZ94okJTW
         4B8pSM8T/KCi9+amjxQfwqhrX/U24YaUcJX6Lc1h3ZffLoWEM/siOG6iwfOYk2wLQL99
         HVroFvgD5+uNRWOT2Pwttc7B/37VXXP7DdFuqsiTYl9IZX+P28PqSfvCa1o8Xuam3M+v
         l5XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798008978; x=1798613778;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TfM3zrQ4TWkoO4T1/KPPvagdGEPi95vgMv3uficSjrM=;
        b=xDqWKU3ybkybyNmG/lQbndyAlHRgiSQ9fEQxeUVWj7npDi4VeXwJ62bzqsxxUFzoca
         TX19HrjMY0uO91x6kGDRaZOBtV918cstd+IWZcM5QNFSZy1Amsu/p5zB1sV7vhMPIZHB
         hTatp4nU5bIVNaYhlg55zzryTZfBrN73F0ly2yII4tEXfg3yFr+NQ8xYKfktcw5q7WG+
         h3chpMELlnc590GK3dpksO0HvnvlG2HK1KQv7XN7Ngsq5S4YNC+APt8/ccakJG06E7Xz
         uCM8bPpCW5iQEhiKduMgiwbqEk8+8WPJoh7iNlGUPA2lUOAKkK3RMeWLIJu+VRwey+aY
         Hpgw==
X-Forwarded-Encrypted: i=1; AL+hErHlBSI3AF0coeTOo3dYq0rS1GxCkUqHElSB7LsOKSGovpFVW3eEKwU7/9CvMIU6E5sGz50wDQg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVHrVrOC0xhoY5eBQ6jYTDP15ODLMBJ7g1J7RX0MyzARmTLpwH
	4hZ34C4FIDixiQwIdTRNBhNHYVa4uiCpxm1bpl1VYJ5DPnFNmRkUVrZo
X-Gm-Gg: AZFdTZcYePr26gTzRvSjWercqnMzg4hmi2ZJdlZfQ6fXW9UDOhl9HdRaw4+gwvoN+l8
	Hu/yQSycN3XPHqj+6PB6SUpLGtxvrSIyCzrAaveg/qDdrt07eeHOta1+SJ0xWwGVrYp3GxWH8M8
	ohR16Wt9WnHZo4iGGkhLvEZZwbf40Of90K5O4WmMGoNRO/KLyvSc8MNsQ+6T1I8dxlFvZG8ArFH
	Go4jEU6wrH0VMksVj47Dhryoq0gIMSmt0DChkPW8Glrm1yApffM1T4RNH/fkeiwa3tcTm0Mg7jD
	e8ho8TbLCzWCRz6HHm3TQQ/u0+91kQx6zOooia5wIGmxqfmDARTSOSehxyPlg3MRMraY4ZdYBpf
	yPXUmATbAIRjKvh2hcr6N1RDJ1TdNpcvcMke6D4N0OjLY1xTwrPEHi7NxrSyBbN3T70xaWRogcu
	L/bcdpLtC1gFp9Lh0QiJw777Gp1icc7+Aqj4NFJSARYzdKou7UMS89bsl6ZxBWap1QO/vbetHI9
	3KnQbr9X4thaUp28miDfOtgzi1ClgfAIsXqyqbx7y1l8/tEibR4BnfoeihNMYtC73lmF/IIwctZ
	49SpXreTOdalEMA3oPCYQo9w8GGa29FhUFlzn87SPSWSyQCg+t7pS0x0J7a+sj2FBVo5Ppmc992
	DEJaGOdA=
X-Received: by 2002:a17:903:2312:b0:2f7:27a6:bbb7 with SMTP id d9443c01a7336-2f77210bd27mr41423635ad.5.1798008977679;
        Tue, 22 Dec 2026 22:56:17 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f776db4c6bsm30416035ad.44.2026.12.22.22.56.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:56:17 -0800 (PST)
Subject: [PATCH net v3] ice: handle 200G PHY types in media type and PHY type
 dump
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 06:56:12 +0000
Message-ID: <179800897210.3075337.13439309658448023989@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list

ice_get_media_type() translates the PHY type reported by firmware into
pi->phy.media_type. Commit 24407a01e57c ("ice: Add 200G speed/phy type
use") added the 200G phy_type_high bits (ICE_PHY_TYPE_HIGH_200G_*), but
did not add them to the phy_type_high switch here, so every 200G PHY
type falls through to ICE_MEDIA_UNKNOWN.

On an E830 port with a 200G link, phy_type_low is 0 and phy_type_high
holds one of the 200G bits, so the media type becomes unknown. As a
result ice_get_link_ksettings() reports PORT_OTHER without a media link
mode, and ice_set_link_ksettings() returns -EOPNOTSUPP while the link is
up, so the speed and advertised modes cannot be changed.

Map the 200G PHY types the same way as their 100G counterparts: CR4 as
DA, KR4 as backplane, SR4/FR4/LR4/DR4 and AUI4 AOC/ACC as fiber, and
AUI4 as DA or backplane depending on whether a cage is present. This is
the same omission that commit 2a6d8f2de222 ("ice: fix 200G PHY types to
link speed mapping") fixed for the link speed translation.

The same commit also did not extend ice_link_mode_str_high[], which
still ends at bit 4. ice_dump_phy_type() walks all 64 bits of
phy_type_high and indexes that array with every set bit, so with
ICE_DBG_PHY enabled a 200G PHY type reads past the end of the array.
Add the names of the 200G PHY types (bits 5 to 12).

Fixes: 24407a01e57c ("ice: Add 200G speed/phy type use")
Reviewed-by: Tony Nguyen <anthony.l.nguyen@intel.com>
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v3:
    - No code change. Resend targeting net instead of iwl-net, as requested
      by Tony Nguyen, and collect the Reviewed-by tags.
    - v2: https://lore.kernel.org/r/179670319189.1332326.8872307673988752534@gmail.com
    
    Changes in v2:
    - Also add the 200G PHY types to ice_link_mode_str_high[] (Tony Nguyen).
    - Drop Alice Michael from Cc; the address bounces.
    - v1: https://lore.kernel.org/r/179665804477.1184304.5098156870738807181@gmail.com
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code.
    It has not been reproduced at runtime. Compile-tested only (x86_64
    allmodconfig); not tested on E830 hardware.

 drivers/net/ethernet/intel/ice/ice_common.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_common.c b/drivers/net/ethernet/intel/ice/ice_common.c
index 90e01eb49ea2..f49197a3b7ba 100644
--- a/drivers/net/ethernet/intel/ice/ice_common.c
+++ b/drivers/net/ethernet/intel/ice/ice_common.c
@@ -84,6 +84,14 @@ static const char * const ice_link_mode_str_high[] = {
 	[2] = "100G_CAUI2",
 	[3] = "100G_AUI2_AOC_ACC",
 	[4] = "100G_AUI2",
+	[5] = "200GBASE_CR4_PAM4",
+	[6] = "200GBASE_SR4",
+	[7] = "200GBASE_FR4",
+	[8] = "200GBASE_LR4",
+	[9] = "200GBASE_DR4",
+	[10] = "200GBASE_KR4_PAM4",
+	[11] = "200G_AUI4_AOC_ACC",
+	[12] = "200G_AUI4",
 };
 
 /**
@@ -605,14 +613,23 @@ static enum ice_media_type ice_get_media_type(struct ice_port_info *pi)
 		switch (hw_link_info->phy_type_high) {
 		case ICE_PHY_TYPE_HIGH_100G_AUI2:
 		case ICE_PHY_TYPE_HIGH_100G_CAUI2:
+		case ICE_PHY_TYPE_HIGH_200G_AUI4:
 			if (ice_is_media_cage_present(pi))
 				return ICE_MEDIA_DA;
 			fallthrough;
 		case ICE_PHY_TYPE_HIGH_100GBASE_KR2_PAM4:
+		case ICE_PHY_TYPE_HIGH_200G_KR4_PAM4:
 			return ICE_MEDIA_BACKPLANE;
 		case ICE_PHY_TYPE_HIGH_100G_CAUI2_AOC_ACC:
 		case ICE_PHY_TYPE_HIGH_100G_AUI2_AOC_ACC:
+		case ICE_PHY_TYPE_HIGH_200G_SR4:
+		case ICE_PHY_TYPE_HIGH_200G_FR4:
+		case ICE_PHY_TYPE_HIGH_200G_LR4:
+		case ICE_PHY_TYPE_HIGH_200G_DR4:
+		case ICE_PHY_TYPE_HIGH_200G_AUI4_AOC_ACC:
 			return ICE_MEDIA_FIBER;
+		case ICE_PHY_TYPE_HIGH_200G_CR4_PAM4:
+			return ICE_MEDIA_DA;
 		}
 	}
 	return ICE_MEDIA_UNKNOWN;
-- 
2.43.0

