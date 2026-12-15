Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797306245;
	b=V0klQl5YAkSbcKgHJiXoROEHenW3ggsxO9yuKMWaQr82xouaLcH2h6PUaNNnp549mw/p
	 ashHtD2+Fkc7+lTH4OobmyFTW35w6ugDTTeDKRbuS4ChPzgmwXcTqjZRsIjgVPKknYHz0
	 nk0sQuxaryuGxuxAUje29AYPvZ1L1AQoavDEw3xW4B/ydPGaXf01z/2ti6SeaqI4o8Kkj
	 TnRinD/Cr7J9poERHSZpypgyLQlPq+4Pryt9qf4HFdrDMMTS/kXSDPJh3ywb0Ko4EMZqD
	 Zkt7EhzNgXKb9nJJuj4erpCXCeKkrlroF83SvmXYbZQR95HytvAhHAd1WtDrQcLhN0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=qfNILrF9+ubIuCOQoYR22/TGwku7O+C1ctIwEI2VAjI=;
	b=xU9yw/yZkA9B6vkQgaxbFD0VYwH2QqGrd6RMU5Io1GY9xvkaHbp6HmlLRxl4KLLsHW9C
	 WWUWCQQU5tb5KM2j7t3JIJrJbjfMCNzfgVE82pcED2cx05NNUHtxaMg5gJgWzhUBdKRJF
	 7Zq0GRU1r2ZhYxl0okzJwQYZE7w62z1uXD8eFLvcTnB2gN0JQkjGD3NeRaW+5PhGC4qDj
	 JaYhwW8KemQjahAiBHypi40XpBGDxp9wGwwIM8Tiv/AGCLKYPs+8sq8Kvh/fI4O5v5LUL
	 7J9jSrGdOWTwiL4Nr00AK4hyPYgh6iP+5zlDbdArhAVwkUi77gZxei7wRf9GfwNfgcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DRYrAIP5;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7395D606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 03:44:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7395D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DRYrAIP5
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e9fb9ca464so154643b3a.3
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 19:44:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797306245; x=1797911045; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qfNILrF9+ubIuCOQoYR22/TGwku7O+C1ctIwEI2VAjI=;
        b=DRYrAIP5kkN96DWBA3p0nv7lWZhc49vP8lV+P1FWcKDkBrB2i1khwmOQEQYyxWAFWD
         GmFwbNj8/zCNp4a5G69RoXaPws7yHqY92w+tgEZMzY/vpnk0BNFeKtBIY8c5g25zkhl7
         Lm1iHotdoJe7aJuThiqeyGa/LIKxdlni/AAFKcBNYnX8sN0srsFhX8pgLmuqEJttxGPn
         aR5+ibDhRrr9LroddGKt3Ij+mUS3+e5pNF92jOICtU+qQFDP5+UP5Bw1i/Jel7j4D9qp
         zC28YAeJ7Pj3fihQSL31Ewgzze3d1kgN8eK2aCs31PQPwQfEOC6uZOlbXVLdb1dME0pp
         fsOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797306245; x=1797911045;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qfNILrF9+ubIuCOQoYR22/TGwku7O+C1ctIwEI2VAjI=;
        b=2ffcZfosO40xhMOTR8CnPelaiA5VOOGAdkJa0fc6FLFPtHNBm1FiTyargeWiAkpZfe
         o7Dy3eV/JdolcdX30GX0RUiyd+ERsPUxkLtFHd90j5Iq41hR4/DlSHXnhRHtaemHTr/e
         32moTAX4gPmNOPrz7H4wMvLeXq10b1Wxya4poJf8PC7KZ4G3DkKZ+VPmyJzlb7e9BOXf
         Bx/ZVpPoBGFdMY0LW6ZF8xSxaj3Qqv8j27zTFeE/NY82BpTl1UoA7dlyQZe0x5sYB2dE
         YbDnw9lyJvy72Ga3CoHbwMmiZiBy420o3jKapC1p22wHp4R+Qt974dwOeriNDpHIjVaw
         cXmA==
X-Forwarded-Encrypted: i=1; AL+hErHnorFJtk6pKGa2VmdVC2krbg4VjYrSmcTkZuboCa6Dlxfp9qxcqc2osAjsQuI+kBTn0HROXLU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLnRnKiRyzSZ8MZPPLzIBxiRjHG7h7TAla1KdbhAPKiBSk0GZO
	mJ2S6uuoNtmDDHnb6V+doldys3f1O8kimrIgeXMBHlznuVXx+t8RC8+Y6Ur+BA==
X-Gm-Gg: AZFdTZdj9YBLCIgPg27zdJ+u2r5uH+ZKT0u4p0Imdvbf8hSwpmaQhLJ11xlVugCpvQd
	JenqH97rH+hCTK+aE3mHhWuVDzriS/3bVjGoRjA7MIrYRcVg54kdC9iCVikt6zEOV1CZ0jpWO2F
	1X6dEUbYQh7NcbeV1uQlGRXj4Zfr1CNH2Z4zusrkDRzz2pPYV6p+pHqxwKbJMYflqD/3bYlG/xj
	sNSkMFYNzdqB6oNDJcrVDU8O/gwohieUM1x2KAxHqj6RKhbMbJyGrykGki4EAWbwxumnTw1Sdmv
	SK6HffY2g2iyiq338FPM5eY04S8Bh34ZGu3YAVoS6C0nZnMRkw/nhrYR9HzxZIySkWdaDeAzx1Y
	9G4x3NzWcRpRbfFA2a56ozoplIecC2QI1x8dFqy9SATzQ2I++hqNaQUUnqrXjLNNkflJJZHi4Kj
	p+GRSlhO16VFdex7KiUXpq3956w9Z7gw6BORI4ys+Rx6bonA+lTOQ3WEMBu48b4uBWkzjQ1wTTh
	A3BV9CZJE43G+MtXkuTSlyiDdmZV+l1RR2EXnskY+R2047SbYhAQCtXNCuNftvUb//r+SS5pLf5
	mXul/ARA8q7yMUu1QjFwNBQovzG19ZwUKMpRleUGGYyUXeQQo4s0wjSelG91OQ==
X-Received: by 2002:a17:90b:384e:b0:3b5:35eb:5ea4 with SMTP id 98e67ed59e1d1-3b8ea025ba0mr7019250a91.55.1797306244619;
        Mon, 14 Dec 2026 19:44:04 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3ba213sm12852547a91.2.2026.12.14.19.44.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 19:44:04 -0800 (PST)
Subject: [PATCH net v2] bng_en: add the 800G CR8 and SR8 PHY types to
 bnge_phy_types
From: Alex Guo <alexguo1023@gmail.com>
To: Vikas Gupta <vikas.gupta@broadcom.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Bhargava Marreddy <bhargava.marreddy@broadcom.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Tue, 15 Dec 2026 03:43:59 +0000
Message-ID: <179730623930.3231201.14266343274211646282@gmail.com>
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

The 800G row of bnge_link_modes[] has CR8, SR8 and KR8 entries. On an
800G CR8 or SR8 port the media is unknown, so bnge_get_link_mode()
returns BNGE_LINK_MODE_UNKNOWN, link ksettings fall back to the default
speeds, and the preference for the installed media in
bnge_set_ethtool_speeds() never matches.

Map 800G_BASECR8 to BNGE_MEDIA_CR and 800G_BASESR8 to BNGE_MEDIA_SR.

Leave 800G LR8, ER8, FR8 and DR8 unmapped. The 800G row has no
LR_ER_FR entry, and ethtool has no 800G LR8, ER8 or FR8 link mode, so
mapping them to BNGE_MEDIA_LR_ER_FR would not help. It would also hide
the 800G modes that the unknown-media path reports for them today.

Fixes: 169f6e8dd149 ("bng_en: add ethtool link settings, get_link, and nway_reset")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - Map only 800G_BASECR8 and 800G_BASESR8. v1 also mapped LR8, ER8, FR8
      and DR8 to BNGE_MEDIA_LR_ER_FR, but the 800G row of bnge_link_modes[]
      has no LR_ER_FR entry, so those ports still got
      BNGE_LINK_MODE_UNKNOWN and lost the 800G modes that the unknown-media
      path reports today (Sashiko review). Leave them unmapped.
    - Reword the subject and commit message to match.
    - v1: https://lore.kernel.org/r/179707933665.2595447.7615587290635743770@gmail.com
    
    Evidence that the bug can trigger:
    bnge_get_link_ksettings() -> bnge_get_link_mode() -> bnge_get_media() (bnge_link.c:514-516): link_info->phy_type 0x38 (CR8) or 0x39 (SR8) is not in bnge_phy_types[], so BNGE_MEDIA_UNKNOWN is returned and bnge_link_modes[800GB][PAM4_112][UNKNOWN] is 0. Needs an 800G PHY reported by firmware. (400G DR4/FR4 are not defined in the bnge firmware interface header, unlike bnxt, so they are not added.)
    
    Similar fixes:
    - 2a6d8f2de222 ice: fix 200G PHY types to link speed mapping (missing PHY types in a translation table; the seed's shape)
    - 4a3a940059e9 ice: fix ICE_AQ_LINK_SPEED_M for 200G (same family of missing-200G-entries fixes)
    - The sister driver bnxt_en has the same gap in bnxt_phy_types[]; not touched here.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/net/ethernet/broadcom/bnge/bnge_link.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_link.c b/drivers/net/ethernet/broadcom/bnge/bnge_link.c
index 3b0dfcf27376..dca72ba6575a 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_link.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_link.c
@@ -50,6 +50,8 @@ static const enum bnge_media_type bnge_phy_types[] = {
 	[PORT_PHY_QCFG_RESP_PHY_TYPE_400G_BASESR4] = BNGE_MEDIA_SR,
 	[PORT_PHY_QCFG_RESP_PHY_TYPE_400G_BASELR4] = BNGE_MEDIA_LR_ER_FR,
 	[PORT_PHY_QCFG_RESP_PHY_TYPE_400G_BASEER4] = BNGE_MEDIA_LR_ER_FR,
+	[PORT_PHY_QCFG_RESP_PHY_TYPE_800G_BASECR8] = BNGE_MEDIA_CR,
+	[PORT_PHY_QCFG_RESP_PHY_TYPE_800G_BASESR8] = BNGE_MEDIA_SR,
 };
 
 static u32 bnge_fw_to_ethtool_speed(u16 fw_link_speed)
-- 
2.43.0

