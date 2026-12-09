Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825054;
	b=RGKwA9DOxWB6V7qXfzwr7W9/+AXbyhKWYC2C3g5jHgoKf0bWQgumqB+YsCDKJASiztLs
	 1e4KQESTpgoTVORRSTZ+Y7ddj5YW+YER+8AaiuIsMz0vJ93D+cDh07qbYhlpIsILI6MWp
	 V2NS90qJalZnWJ8EF555O9n+m2561jGsJdIcMZdi0EXwI0AdIHyyx7q/aGtYqZefLHJow
	 yCcSiCzLpxEetQwWpzlA16aPNRxIfMJD9jMIQYkshAzUJXI3gOLdtulnmxaFpbjNfwT24
	 YJhKdMia4kwVXqrDOI6Z6+cyJpGemqAFjnT1RPlHsoQBLhL9puXbIhW6hdos/vP6FpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=ebny8HQzSsvTjB3vbnz6anqQULvVcqLxQzVPcDfNE6g=;
	b=fBL0FMqv6EKoZU0zA1J2TYwmUgkJbArPwAANyz+wn9//qNYkqZEPl2Xc2RsikghunI4M
	 bcWtrYCOT7tRMLWXBvPjP/iobhHwMhlVduen3izBTLd/7Sm1molK6lVZyReEcUaBuvsIZ
	 d6cjawaYtusPR6HvvBJFoNKYid1+r2SbzQCDpCEl66C6iigmFDrzDkZvi4KaXR2rJ2JF0
	 hjcDIAbFMqi/sx3OTXwkE/yW8uCPSuHvvuwWsB5qnRuhMsDzdpFCNpAHu27kxwLHtzc1Z
	 9NqGn0/lyNf6mbZOWtkYbaFc3hlYdsRdSlxRyDgPPjiOey3iN3aNLv6bscNoke/PtGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=whvEhhE5;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C1D606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 14:04:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46C1D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=whvEhhE5
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so535847a91.2
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 06:04:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796825054; x=1797429854; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ebny8HQzSsvTjB3vbnz6anqQULvVcqLxQzVPcDfNE6g=;
        b=whvEhhE5EejcA+Rj8OqRkMIeJB/+XVq+WhqmO9Y7I6r3uf1D3sLab/E4lXbIaDTBom
         LZ18IvziLPooOcPZOjs9VMFskVSVvb5Za9kaYAn9ciYCplce8TKavUzDD6+zYiHNjKlT
         rzH2pcbqpt+NIyChEuwwJ3lSeTapsc35dNFZ4knz4qO2hdhgTQvQaaF/SdkWEAxqiMhu
         4Puwbq3H5Knko4UyGSqMBjEDiq/Sbp4lg0lejwMSQFd7KSLrmjdmzCYnoQsuMS3iW8ah
         02WQjTq6Pc+9d4zTPxJDETrDApb0PArzGZZM34kh38LbpDF3rzuV9Vu3goB3BbQg1F1p
         v92Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825054; x=1797429854;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ebny8HQzSsvTjB3vbnz6anqQULvVcqLxQzVPcDfNE6g=;
        b=eytkfg/EI37qu+e3ix0Txlh5LJ/0AlRLLsC3xC7VLbataRXQxkCzDx3Y48B5a0jr8c
         0yu8W+K/dNKB80w7iz9ymaDAIncG3kttR+NDZPf1T5QPM9rKWK5Ey2nn2cRCuTXZ15j0
         x0D9YrQv17DDzZDFyq44oLQb7zJNUgT+7t34+Qqyplg8ueVhxFHdUGhhUWA4G9lOXWtH
         pP4jMf/Eb+2vLBqedIexn8nkj60j5Rj4EvqFEaDebB3DA+OXPHuXGyeJRX+ujwoRyhcG
         JDTLghzSvqGFz0zMV66TQv38POT6BB9mZRxyhfIIlpj2F2fLRCpY0E3HD7/t9t6ryTCW
         QINQ==
X-Forwarded-Encrypted: i=1; AL+hErG6NCYeLgZVLae/tctXECGgbozXFZXfrWYlKHhquIcYsSEQhST7MO9a5o3rm4f0zIIZhR8Agrw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvuC5p+erO+EST/oLvTbm0miubYpuJk/VMbqBvC34LzlPCOZxm
	yjrpDi4IJJw/ZWivgfc5ADbGmXPYLoevrc766oNHZFFDr1vQvGF1Nxgw
X-Gm-Gg: AZFdTZca0xl239Tj++tJW3ZMgEOl0mN8d9k4NqLI2aIHe/YPGPVEKi5N4DY9xAzrR9f
	Uftr+6HqTCAw3uDPaqE2E1yka+uppNaLwtejDl0ZlBZ9BVr88JrV6TpoIVmix6kvhEWN3ziU594
	nyTPCciBl1enFuj8PxUxQO9iXcE7TjYvZw38dlfrLyJX5Bk7iupszTOuqRkJhqdw2mfLflE4yCJ
	2opgPOYOgQYXNN0/3u+WXzWhcf82z6DyjEJHOj20WT7DFfMqOSTbv7I/+DXAV6A1iGf//3Je1HJ
	5kIVp7E2qyE24mRycy33y8yFW+xqCDGv0FnAUL8B5isYvixNRAnQhNfmZQJkZqt32yAZ4NnUsIN
	HjcS2rG7fFfcDbUFif5fWDVdKu2QE2pEc45WK3tJ72Vr4FzqPadqY58X7jtv3/i2YXkzEikvLpg
	oSzDQo/EmVTBs4khp4Ifp16lJ/AzK+m5xdbe4o3MnW/6JpCrQ/KK7xKzylM7u5a1IK2lmbGuG+w
	Pbisatn+f6i/fXqKVAhNkp/EG2RRvI1bLF36MgalKLuGFJnlPUF6wut92HB2qaByaSJKmfoqbua
	xTr431n6Op4L33ImTh9Oez7Zpo7doDgx7u2Hc37UBD4KpvJlKV0/oMVQ7YkaoQ==
X-Received: by 2002:a17:90b:2d88:b0:3b4:1926:9eb5 with SMTP id 98e67ed59e1d1-3b86f596c95mr2779875a91.10.1796825053528;
        Wed, 09 Dec 2026 06:04:13 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b87342e483sm1964690a91.3.2026.12.09.06.04.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:04:12 -0800 (PST)
Subject: [PATCH iwl-net] i40e: report media type BASET for 1000BASE_T_OPTICAL
 PHYs
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Jesse Brandeburg <jbrandeb@kernel.org>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 14:04:05 +0000
Message-ID: <179682504540.1751088.2207882516178221625@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list

i40e_get_media_type() maps PHY types to a media type but has no case for
I40E_PHY_TYPE_1000BASE_T_OPTICAL, so it falls to the default and returns
I40E_MEDIA_TYPE_UNKNOWN. The ethtool code handles this PHY type as
1000baseT (i40e_get_link_ksettings() and the PHY capability reporting),
but with an unknown media type the port is reported as PORT_OTHER without
the TP mode, and i40e_set_link_ksettings() refuses changes with
-EOPNOTSUPP while the link is up.

Treat I40E_PHY_TYPE_1000BASE_T_OPTICAL like I40E_PHY_TYPE_1000BASE_T and
report I40E_MEDIA_TYPE_BASET.

Fixes: be405eb0e47f ("i40e: get media type during link info")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

Evidence that the bug can trigger:
i40e_get_link_ksettings() -> i40e_get_settings_link_up(): phy_type 0x1D 
is handled as 1000baseT (i40e_ethtool.c:887), but hw->phy.media_type 
comes from i40e_get_media_type() (i40e_common.c:625), which returns 
UNKNOWN for it, so the port is PORT_OTHER (i40e_ethtool.c:1116-1119). 
Needs firmware reporting the 1000BASE_T_OPTICAL PHY type.

Similar fixes:
- 48becae60f7e i40e: Recognize 1000Base_T_Optical phy type when link 
is up (added the ethtool half for this PHY type; the media type half was missed)
- I40E_PHY_TYPE_SFI, also missing from the switch, is intentionally 
left alone: like XFI/SGMII it is an electrical interface type that 
the code leaves unknown.

 drivers/net/ethernet/intel/i40e/i40e_common.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_common.c b/drivers/net/ethernet/intel/i40e/i40e_common.c
index 026b35e5a000..4182f1ece870 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_common.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_common.c
@@ -592,6 +592,7 @@ static enum i40e_media_type i40e_get_media_type(struct i40e_hw *hw)
 		break;
 	case I40E_PHY_TYPE_100BASE_TX:
 	case I40E_PHY_TYPE_1000BASE_T:
+	case I40E_PHY_TYPE_1000BASE_T_OPTICAL:
 	case I40E_PHY_TYPE_2_5GBASE_T_LINK_STATUS:
 	case I40E_PHY_TYPE_5GBASE_T_LINK_STATUS:
 	case I40E_PHY_TYPE_10GBASE_T:
-- 
2.43.0

