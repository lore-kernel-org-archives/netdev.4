Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009058;
	b=A8ARFZLb/mrIcltRXet6eV7QrQZEto0MDr3CIC3Mh8AAD7w0h4QydsNuW2yImdyVEwd8
	 GbNVg3+3eQtz3/eDHnU88gu7MtngwUGbOUGGH1nx4Ao0s9jL3EisAMjOQ4NmFeuKBzaXo
	 ch/Husnswb73yIPqvCUEu1x1EY0NzuOjPA1i24aHhahE91/4BZ9OFk5ZXAynO5KJfwgN0
	 Tm1nNOrYdlScy1DGWQCgtg6Zn2kzHiySF4BFquxWyUfoMCpmNdXb3+Qr8jESeVXfX9x/7
	 C3mCFWdHH7cn0pebhoglR2GjWGqXnyOA8O238HmpFhrlSGdDWWLwoamgvvOh0+CIU4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=W+NlfpUcqF8d/AQTyhjrhhNh3kyYC5W2kWPYN4ZGgc8=;
	b=ehrgdij8Tx+r7GSbO6ScBCfW05/izU0CCOFCU11bSUBxHcTWxqMJkSPSt4imVIKwLddy
	 M5ghafjcsm02vguMAu0tYmhJbK7qookdh3tokVysTrJrf5zQcz4VnJ4AYfZ3z0UuOfNjV
	 e+i5TiV4oir/bBeLR6bS67HrGUA59XzOOVNLty7KdtoJNMkh7dJtGVhRnvGzzdcXgPDN2
	 q3X9STLu1IYpx9oUdCyDPoXVdJC3jIt118hWVXGGeozYf6XMw34R6G56gsiq63L+ICPls
	 lOaA0NrMzXYJ0weV8gjUi8oqeLJiAxBLq+Q7/xvhIL1L32xKX5MlWtihBrb4ikYRaMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pDXep6Dm;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A2F606A333
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 06:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24A2F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pDXep6Dm
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3bbdb234b1fso343513a91.3
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 22:57:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798009056; x=1798613856; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W+NlfpUcqF8d/AQTyhjrhhNh3kyYC5W2kWPYN4ZGgc8=;
        b=pDXep6DmbHKeNmZsi6/+GVouUQyfepbXAf8FjSY3avOd6YLO2omF4Nf/ak2n3DujUe
         M4gOGv7g5DQ2e9bW3ITDYKmpLY76sgYBsmAlP7gtpv3QgYZMccc/WERxCja6w3FfzM12
         nUMcDlSR6YyXPjguGejblMy8cmUtf0FEzHsPZnCYy8+maKRnVrywuwA8UQ/VQK29v1Qi
         FZXoVay+LX/Q4m2K+sBNhR4atfcpDvYppkLz9+Jy+3ZveQ9iNcRVdkTTMvQxQ+9rEI20
         TxcZsy8rctVO1DvXOw4mNxuY+ZQyzYnDibLC4loWVguG35Ah1oI/KMtBYEAXd6GAjo75
         8PXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009056; x=1798613856;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W+NlfpUcqF8d/AQTyhjrhhNh3kyYC5W2kWPYN4ZGgc8=;
        b=iNsGJoa7YynW6YVSf9UvXrpoqzJgZj+qm4HJKrWL5Bso/BD5b0FuPEh3Qr6tDICCAc
         dFo1Rp4ligDrMOF/QZqrLalzUv5a5qnNQikzbv8IV0l+i0lPlmv6APFFx67Di14KoDlz
         haTicuQ1/zWNma7IhZ4YZ1269Lh92+tP1PzqKdBM8nc4QQb5McHLUoE0W0TtvlO8uAx9
         7ay7NSP7dFfh5K+UXtymaOnGU4vaO0OxlyKWV/g2bFtBuLOuFQdrLpqtzgZXLLljwT1A
         47OSnsXcpheP+05h1dWSiKIdMuFsweCieP636kCMZvK9fGyMqUp6LNPwWNN610Nlts1C
         hZww==
X-Forwarded-Encrypted: i=1; AL+hErFrjMYFRXcS8wuHzAxyVNrmSdR2Fo0mS/oqJ178fvAQKGwM17XpyGsRdR6eHKJGYlLTBBCRnkI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDSTIpeNNlVJPhj/6LDUr0JLBekZpSCWuELiLWNcsZ0s+HM1R2
	0pv9WZBOFbwFgztjza3vNq/04Ezvs41Rt5p84/ifLMDjTiFzPJtGKEmr
X-Gm-Gg: AZFdTZdwcpscwEbQlexp1vpiuqQbI0GiZWddXbU+aKYhrQF4efDQARaRMMpYr+wV6qi
	c+ws+qlqIjIylxfz9DSig6sQshCYTktFN9LjaAb5CKHUZq7ZG6taWQKvCtp8IL43c7UaW1ruwMU
	Ib6GNbU89hC9suuNh5/aa4TVA5wiJiyVfMgHvaW0bwItph0S6GdWuyPDw9hPqO0EGXjfh2xbVct
	HqmXgU7g2XAk+CSXVGxn6s7Su5g/QY+0az3mXLqoDfJKA7D/4MfkkJBqo0ojFJDd04+QEbpXIFu
	KA9cxB+btnTc3RABFWpZBNBUWjvR894zPIAT8qlw/QewgnNON/yiGkHIgMusYm5IAhwDW8tuOAW
	BJOwImnE3Wc3nFPiLTT4oWqeTnffyus5OLwtvfk8UNqv0scKnBC4Yg2+2+t4ksvQRMBtZOVILcO
	bwq1C6OVQj6S1Xqe4UsCa3kELK+bua0ijDJmOoBYOFkGvG1WryeoJwZ752Htn6KKWp2XT58Nr9b
	soptcHDuX1GqTBmvlEyVIqV7xxHlNMKyM+XYLJ5M8XHAT0w21eufwVh2yRAOQOVfJMYy6pAXblU
	1LLxqK7BGmjFnZSPcmrkyNbI2gHZBEAoxuI8J7RJuaDtCHDbnIX+mZc002jIxQ==
X-Received: by 2002:a17:90b:3811:b0:3b3:fe22:273d with SMTP id 98e67ed59e1d1-3bbbb7d25aemr3966453a91.41.1798009056213;
        Tue, 22 Dec 2026 22:57:36 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm16978779a91.17.2026.12.22.22.57.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:57:35 -0800 (PST)
Subject: [PATCH net v2] i40e: use 5000baseT in the 5G entry of i40e_speed_lut
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 06:57:29 +0000
Message-ID: <179800904977.3077066.6525293371320369516@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list

In i40e_speed_to_link_speed(), the SPEED_5000 row of i40e_speed_lut checks
for ETHTOOL_LINK_MODE_2500baseT_Full_BIT, a copy-paste slip from the
SPEED_2500 row. When a user forces 5000 Mb/s with autonegotiation off, a
port that supports 5000baseT_Full but not 2500baseT_Full gets
I40E_LINK_SPEED_UNKNOWN, i40e_set_link_ksettings() logs 'Given speed is
not supported' and returns -EOPNOTSUPP. Conversely, a port that only
supports 2500baseT would wrongly pass the 5G check.

Check for 5000baseT_Full in the 5G row.

Fixes: 7f72d923149c ("i40e: Add support for ethtool -s <interface> speed <speed in Mb>")
Reviewed-by: Tony Nguyen <anthony.l.nguyen@intel.com>
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - No code change. Resend targeting net instead of iwl-net, as requested
      by Tony Nguyen, and collect the Reviewed-by tag.
    - v1: https://lore.kernel.org/r/179682517631.1752025.8370989447810280025@gmail.com
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code.
    It has not been reproduced at runtime. Compile-tested only (x86_64
    allmodconfig); not tested on real hardware.

 drivers/net/ethernet/intel/i40e/i40e_ethtool.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_ethtool.c b/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
index 6a992df06fa1..5a4d3dea3f2c 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
@@ -1185,7 +1185,7 @@ i40e_speed_to_link_speed(__u32 speed, const struct ethtool_link_ksettings *ks)
 		{SPEED_20000, I40E_LINK_SPEED_20GB,
 		 {I40E_LBIT(20000baseKR2)} },
 		{SPEED_2500, I40E_LINK_SPEED_2_5GB, {I40E_LBIT(2500baseT)} },
-		{SPEED_5000, I40E_LINK_SPEED_5GB, {I40E_LBIT(2500baseT)} }
+		{SPEED_5000, I40E_LINK_SPEED_5GB, {I40E_LBIT(5000baseT)} }
 #undef I40E_LBIT
 };
 
-- 
2.43.0

