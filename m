Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658052;
	b=ZTc40qCBHCj17jxq4imWqqeOxMN/vOejP/OggZSc1zKiAQjmTzTdSd+NUBOglflpgjpC
	 tRfhhfywxHwNrNZJjCRpTETVm9LOs0D8TGFljSDbUvkiF2Mi28Kp3fXUwK0hup6Jyifs2
	 i20jK+fLWAICLJe2zU1I+WpQvQDztSoDb0N8jgENBvEQGFq8eWMkruSQNxx0whIl3nvPe
	 Z8vo3tRK6JemvvXWOgJcu1KpfiMUq775DIuHpIm/bk7/PenSudbeqQMYwGYvDoqixGxYy
	 I4xfy4AcGwzEDGQB87UIN46c8SS3mK/2uvoMRZC1gxF+M5McWizUFiMG4eFOOtU5ofQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=L/p+o3H7sv063pzpspRl8lAGqan637rVxxHIW2/M9fU=;
	b=xfQEoEMvN5/efbgHMHQhfPw8qltdzlmQE4J8SbP7x688lquzAY4i8ewt6f57uTXOLTwK
	 tvgTmbmxIMjFHWaTDMsAmEax+dAvd6m+QoiaWUjcG1Q9TG6M+DzgvDcCHHOa44DRp9dRN
	 3AOEpByQsB8zTqKzPnJV5vOH6tJnpxjPAHMF1JpQLtqYQGZSB1TUB7kRJEaRpWAKwhthK
	 1u474iJm1Kqke7BI0JJpZxJN/u2JBgHlEXmE1HzgDi6kdQbs+ln6rU8eS7bDsZEvfI8HM
	 /FYkt7uA5wC5bhqYjh6bPTu0C7+Hb7s3zzOPugBg4ff6NWMuaEZ9AoMrtAHqWI+bkIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E6eCRv6X;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE18D606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 15:40:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE18D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E6eCRv6X
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0481b35c9so23855775ad.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 07:40:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796658051; x=1797262851; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L/p+o3H7sv063pzpspRl8lAGqan637rVxxHIW2/M9fU=;
        b=E6eCRv6Xt3Isi6hxm3Q2QoyaaQrNyePxCb8+HM1aJtuizCkWs6umIxHFLlTvrXjrvy
         VR2LjeuGHdNBkKuG97KuBanmiIdgcPyrMu6NrYQXBY4gtE12K1KdZh/xhYRPiT9cjJyG
         QeXZHdFtrINHQ+bob2fmR2Snb1rC88kmO4LXLpg9GoZwmISvTX//SgB/biqcp2voYfNs
         ZIXZ3Z3rn113NvVUZlgH5bjDD2dTxeqmXzvcrybLhQLkiO7MxLiroSnsoKBL1YyzECQX
         ZrbWTYdfGx/boJOwgwUb7MDMVVDH23lFbG3EXYiHLtZnsH090tYBi2em66IVkkujjTZV
         TeDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658051; x=1797262851;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L/p+o3H7sv063pzpspRl8lAGqan637rVxxHIW2/M9fU=;
        b=i6NGDun6YWu+D3u9de09j36m/3sUR0RsupSeedubOn7TLuMiGwNco1NY5GTth5hmIQ
         l7UcF97rSlyuzebv6nosE0AoGrkXG1rld7RaVRXuMSvDC3kfjzmKGVJTYt+qapRa74Zz
         qAaX6k1EyryaNDo2MqNCw/PSrwIqP2wzO2uP1K1JK/bMnykZVSyvFZ6b9U/AoeRCNcg2
         UItTNy2iEL9UqSwikbD5iweMWcquqNX3ddpbmHqQhsrZlrukqKBvAGyKasG9a8zuAK8H
         i+JVxTYfoMmC5UnOXBKn0SrvVdHA3UyUsBsKAWQPJkpxj0S+CzoCsVGaGBb3rGOjoI1x
         sjXg==
X-Forwarded-Encrypted: i=1; AL+hErHSAFmxgJHEPex1sLUmAA80/CQAOZw0SW5HcJ1R56Mr6sPlwbw9mJf0MGWtwcde2kb+NgohQVM=@vger.kernel.org
X-Gm-Message-State: AB4q+uErGm21c9o7wQVf2aEvjI9MLz1nlRR+eIrznOfQcHjYG+b09Ptl
	+4nNEmMINJxsIP+a6lPlM5wk7+dlSj40nWtmaQkBTTenhp91pKs2HZ3/
X-Gm-Gg: AZFdTZdSqDPklCJ+nRFKLzeiyiBoyYabY3V9obU5mPvBnI3Zq6G693kemR+RTYvkrl1
	3A0bEbPBtiiamd3Qf8OEM2SVCKXmH4xJqsoU0v00iQtnbevUewSqJZyd6aIjeli9iskdBgf2f7W
	nhV3U5Z5doBOaplLk80YzOY9Dikhr9RG0bDKV8N8aNRWMZAbBMTno/brxrq5gbpoHXRXs+8rPoW
	uwupZ8ZaS6N+ZlnkdQbvC36jOXE1mk9uaO59BMiy9QO2SjYCM+OjFLlKCD8D2HOyV1rR5quMoNA
	s/yNAkvCBY/4a+VzTTmXS7Eqwv59U7hwxf/LsbSMe/vN+fdlBqsvZ/sKw3MnyuSK037PEHJ3A38
	wGvu1TCJkhDcTovQnLQVECrAZZCB+JFqA1qp5EwVBxTpGmd34iJNiMzYHMSqteUviEpAAQoX0hA
	ua996XQ6nyqhjKDoPSkNDwew9ZxSpst3kqI4PHnV6v6/0cYwqUqvvbUe4v/nX63V7uaE0QN5mt2
	NZf23SegcUu9tt2RqZfJszm45D4uc2rZDFHSLO9AIP6Z1i41uj33ANcqmyJ9yaOoABfukylS4cS
	fY3puPFn0D1+75WjD6yUbKKpVA6QOV7j1RTXFfeD
X-Received: by 2002:a17:903:18a:b0:2f1:7196:7ef2 with SMTP id d9443c01a7336-2f1ba1a879dmr100630695ad.67.1796658050948;
        Mon, 07 Dec 2026 07:40:50 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78faa33sm52850985ad.13.2026.12.07.07.40.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:40:50 -0800 (PST)
Subject: [PATCH iwl-net] ice: map 200G PHY types to a media type
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 15:40:44 +0000
Message-ID: <179665804477.1184304.5098156870738807181@gmail.com>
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

Fixes: 24407a01e57c ("ice: Add 200G speed/phy type use")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
    
    Similar fixes:
    - 2a6d8f2de222 ("ice: fix 200G PHY types to link speed mapping"): the
      same 200G types were missing from the link speed translation added by
      the same commit.
    - c1eb3b6b6868 ("ice: Report AOC PHY Types as Fiber"): AOC PHY types were
      missing from this same switch and reported as unknown.
    
 drivers/net/ethernet/intel/ice/ice_common.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_common.c b/drivers/net/ethernet/intel/ice/ice_common.c
index 90e01eb49ea2..ce51f74f2535 100644
--- a/drivers/net/ethernet/intel/ice/ice_common.c
+++ b/drivers/net/ethernet/intel/ice/ice_common.c
@@ -605,14 +605,23 @@ static enum ice_media_type ice_get_media_type(struct ice_port_info *pi)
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

