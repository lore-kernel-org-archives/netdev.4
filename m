Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079343;
	b=20qV6V9yvPQwVW6Bl3qVtpTMJ9i/zkw94GhUYA5v3s358mJbSXki/Vag546RyrH+QHJz
	 7ahwRIMMIOXvjzCbGaRry2WNHy/DzeBMp6iqag4rzkmmRGok8vhoHWDjXkg+QhxA6IMc9
	 +jZ2xP43KM18V0HXOGQ5P/F0iLvTtqvIHZWE+QJ9IdW/sR/k8MWBr/bjpCN0iKBJs2C+s
	 8J0CA0Qt585OWyzeScyHX5hJ6YlenMwvsf75+4oruBCKQC9eUbcGCTpAPIm92Re4FDhpR
	 lrInttMQmlSpT5WqXhccXDJ5yc3iK0uBDH92D4OZ56d8kImUvvxBqBcPglTNgyby/ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=3FAV36d1kAVvoicvaPDIWJro3+Hs0lHCgM+gCAIcnLE=;
	b=PRlbVRzLmKwbe2JY7Wm93e8fes5blvi+hd9/Utnfz2JhfR5GUvg1AaOMKUxa1S3ARYDy
	 z8Wf3IdbR1TO2KK0tUimUcjSzynD9PPmXyW/XmVpHUoK+r1AvnOYuJ94uMPRbBmB8O7Ax
	 IQFk1dtIlEKIk158NCknz6bzrwh2/oLO+Z2FW2U2hWQnhhJsQwkSrJqwrPSGasmlkqhbf
	 M8dzJC9I8XhFcio6JPj7xRjnyGLkzBZwUBS6x3o25xbmDAJLSS5pfuwRVY5pLWX+MPlsK
	 nC6JZXv8RBX3pUkCiXz6mgPKANtV3myNxSTT4yeYigOxG4LIZmIlYRHNttlvz2TTKMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zXb3wFHb;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA244606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 12:42:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA244606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zXb3wFHb
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce16b3e3f93so949520a12.2
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 04:42:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079342; x=1797684142; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3FAV36d1kAVvoicvaPDIWJro3+Hs0lHCgM+gCAIcnLE=;
        b=zXb3wFHb/M5cwHMluWHHvOGosXzQLNeI0MW6XN3J0/m71H2DwmtcznTFDhGvJyF3B5
         wcPkSyCzTzFTFtz4Gm8RK572inEx12/BhgzHc+zb1ysELIA8d8ZMlZLwue9d1kMRg3Xg
         Zf++NYxOT7j4fIS4l9/CyrsSk3/D2Wzmq1dMMol9cjyXx/VfSHJLnM6hX9d8Jtvunenf
         NcVk42qHoohp16L3BWUtpPckut0Xh1RnPFbsuhFE6jof0jJ7aCQnAvePY4FvBW4FU13y
         kXO420sqVf1WGIkfh+t3s+/imVNkTGA7jBRon/DeM6hah+yfBkXWk0V2xWv5Kqa64kKT
         NaVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079342; x=1797684142;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3FAV36d1kAVvoicvaPDIWJro3+Hs0lHCgM+gCAIcnLE=;
        b=YyQV6A35NyuKwpqvRSXS3+MjX4Bx7A7/+SS2olFC3k99KC4IUhYtgbopIH5Bqy9GSR
         ceLnkG47r3MEUckS0RsReHFcoDwWsKiKfvhorPb0pRk0i88bqL0spfgSqYomzlcij4yj
         FxrQ3UXtEs2WMMwM/hqHd4+H4/yNVYFQRBWZDQ9OBnVCAS8eBTRk+JvooxbB3oAVRa7t
         XTX/o//V7TBBNM5+QeouFIK/7+khks0olmW0O7ck5NE/6IvPHsDvytpglOJGMc/vWD2u
         QKrONOLJHzH6rbKogZ93RXGB+f0ieklKOz5fSGWQtugqabnjMhwkqvwZwWT1JCVIJ4DW
         0vGg==
X-Forwarded-Encrypted: i=1; AL+hErG2+okE+T1GVQF4e6jC0gz32qzMXGPxbTfGs38LuzRihS6J7Isz5KBeGeF2iT8jduqH0BqNYgQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwdvManXMTr720OLd3T7ggF4govsBOCNxIwuO8mgNAYD/iMuEc
	XgyQaDTosc9OxA3f7yFz33RgoiOIdfNiWJ9HadHNvZd3SeHy/vctFQ1G
X-Gm-Gg: AZFdTZfi2dr1hVE23QytGtGyh16ZDHaBN3xgyXpEoeRplBtD43lu2V+EKOeVfA0Y7xQ
	6a0kCq8pluBDXkvX8L15VCiDS8kBd9Lz0J/3yxofFSFJGcGm5EDSZzhUa7JRa79M7YFxPj8ujih
	6F/tGI1BIG+N0SUO5vIhLXG2LxXjYVg1KCZ4+qqXyu5T4Mm77gaLMiMpWgCypcHUfW35j8ktxO2
	HPj36eN+/yk9fpNKY0/Q+iAG3Twc9TY44ta7dI9b6/tSnCKUhDObTEV9STxi7/vBkURdDZGoLBe
	svjCAssG20+NYUbaPW1092tLWLXyu/um5VMBInF7pJt3fVtZeAlM6kvEzArKoOpNQ50U7sWGQV0
	HWfal5EWxCfhFuR65+UDMDzgxXaNVTjTOMDFw35dwkseohx/jvw4k6Cyc+l32ow7Ns5jUV/hMwZ
	L7JvBW5EaWiApFaJ4x1XctIGLpWU6d/cKgW1K3FIvT3RKDt4ty3mzy/EOFqw1XGeFQS3G7+p757
	m9S3m7mJAqdWW/YwCtjY5mlotGd7cr2aRz+nme54gm31cM34ZO9L4YQq88dGKOEw7GkFtEMCjvL
	2bN4ATVteb89PWfu9G/F0Pj464+N0ovDQPXDufNw
X-Received: by 2002:a17:90b:56cc:b0:3a4:6e84:e7f6 with SMTP id 98e67ed59e1d1-3b8e9d2bfeamr490139a91.5.1797079342206;
        Sat, 12 Dec 2026 04:42:22 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b926ca34sm4948567a91.1.2026.12.12.04.42.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:42:21 -0800 (PST)
Subject: [PATCH net] bng_en: add the 800G PHY types to bnge_phy_types
From: Alex Guo <alexguo1023@gmail.com>
To: Vikas Gupta <vikas.gupta@broadcom.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Bhargava Marreddy <bhargava.marreddy@broadcom.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sat, 12 Dec 2026 12:42:16 +0000
Message-ID: <179707933665.2595447.7615587290635743770@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list

bnge_phy_types[] translates the PHY type reported by firmware into a media
type, but it ends at 400G_BASEER4 (0x37). The bnge firmware interface
defines PHY types up to 800G_BASEDR8 (0x3d), so for the 800G types
(0x38-0x3d) the index is past the array and bnge_get_media() returns
BNGE_MEDIA_UNKNOWN.

The driver does support 800G speeds and has 800G entries in
bnge_link_modes[]. On an 800G port the media is unknown, so
bnge_get_link_mode() returns BNGE_LINK_MODE_UNKNOWN, link ksettings fall
back to the default speeds, and the preference for the installed media in
bnge_set_ethtool_speeds() never matches.

Add the 800G PHY types, using the same CR/SR/LR_ER_FR classification as
the existing 100G to 400G entries.

Fixes: 169f6e8dd149 ("bng_en: add ethtool link settings, get_link, and nway_reset")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
    bnge_get_link_ksettings() -> bnge_get_link_mode() -> bnge_get_media() (bnge_link.c:514-516): link_info->phy_type 0x38.0x3d is not in bnge_phy_types[], so BNGE_MEDIA_UNKNOWN is returned and bnge_link_modes[800GB][PAM4_112][UNKNOWN] is 0. Needs an 800G PHY reported by firmware. (400G DR4/FR4 are not defined in the bnge firmware interface header, unlike bnxt, so they are not added.)
    
    Similar fixes:
    - 2a6d8f2de222 ice: fix 200G PHY types to link speed mapping (missing PHY types in a translation table; the seed's shape)
    - 4a3a940059e9 ice: fix ICE_AQ_LINK_SPEED_M for 200G (same family of missing-200G-entries fixes)
    - The sister driver bnxt_en has the same gap in bnxt_phy_types[]; not touched here.

    Build: Compile-tested with x86_64 allmodconfig: drivers/net/ethernet/broadcom/bnge/bnge_link.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/net/ethernet/broadcom/bnge/bnge_link.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_link.c b/drivers/net/ethernet/broadcom/bnge/bnge_link.c
index 3b0dfcf27376..0d56e8290eac 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_link.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_link.c
@@ -50,6 +50,12 @@ static const enum bnge_media_type bnge_phy_types[] = {
 	[PORT_PHY_QCFG_RESP_PHY_TYPE_400G_BASESR4] = BNGE_MEDIA_SR,
 	[PORT_PHY_QCFG_RESP_PHY_TYPE_400G_BASELR4] = BNGE_MEDIA_LR_ER_FR,
 	[PORT_PHY_QCFG_RESP_PHY_TYPE_400G_BASEER4] = BNGE_MEDIA_LR_ER_FR,
+	[PORT_PHY_QCFG_RESP_PHY_TYPE_800G_BASECR8] = BNGE_MEDIA_CR,
+	[PORT_PHY_QCFG_RESP_PHY_TYPE_800G_BASESR8] = BNGE_MEDIA_SR,
+	[PORT_PHY_QCFG_RESP_PHY_TYPE_800G_BASELR8] = BNGE_MEDIA_LR_ER_FR,
+	[PORT_PHY_QCFG_RESP_PHY_TYPE_800G_BASEER8] = BNGE_MEDIA_LR_ER_FR,
+	[PORT_PHY_QCFG_RESP_PHY_TYPE_800G_BASEFR8] = BNGE_MEDIA_LR_ER_FR,
+	[PORT_PHY_QCFG_RESP_PHY_TYPE_800G_BASEDR8] = BNGE_MEDIA_LR_ER_FR,
 };
 
 static u32 bnge_fw_to_ethtool_speed(u16 fw_link_speed)
-- 
2.43.0

