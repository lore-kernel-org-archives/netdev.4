Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798359060;
	b=C9ZwBiZlk6T8P5DD2fcQ8361IQ0fd24On7Qt9sY5sMMaaTRUbqGwRmJwjuhv4GfDSXWX
	 thI0+McmePBnJfLcpWL+fHaoS1E8tQGrm1xePTokpc3W2lO4sq6TwtFqOryAwUTUkUGPv
	 Ow+B0ht3EEVzy2ExJhkKjxXKLigX4PJJ9oVHRoi/jULdwI8G8rOFON5TyGJSfvTm63XEM
	 FoY/IYf7tSgTvbvrmMeOPHQhzXRMDyJUUaeMo1lJh8vdZlOciz5FqSAgwuJUih1YQaM16
	 oIf10RnmAQFe22Mlx2QAeQRXg1pU0XbAzT0I+5vRhkfqHvkltco51plCmkdU1/YbbvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798359060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=W+NlfpUcqF8d/AQTyhjrhhNh3kyYC5W2kWPYN4ZGgc8=;
	b=S26aS2Xdz26S+0tyrPJkb0/Uxpjdb6aieZ8j+/a/JLjpfIT1CYcz66aU87HmpbAE6j75
	 hkBqffzWnmDKB7zpYVJ29gik8oh7xZV8NZg8y3Iz15VRcW7D6gL4JgnENxSwnwcadiMmb
	 43p7g15qukx6CJeFk5xg/N4jCzTXIml708JVD6JRikox6ULatAP/QF+V9ojUOp4C8MPsw
	 Imt6W7mrmYR2lCkj6yOsHTZ33G4QYS28DJieVylakuAiEwiiwf50GPVJ7m93KtphcSan8
	 8OKQ3IxVg9UQhl2M8p4HGWqXruyGPwXPhWFo9sUz5XIX8jKzfpgADRT4GDFAW/MAt5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lzGPAYl5;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DEDA606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 08:11:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DEDA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lzGPAYl5
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so2917485b3a.0
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 00:11:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798359060; x=1798963860; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W+NlfpUcqF8d/AQTyhjrhhNh3kyYC5W2kWPYN4ZGgc8=;
        b=lzGPAYl5i58d6kEj0VdQh9juGVcEh2l+S53Zwh0AECfJr11FfzG1IUdFpHZwrKORls
         hk/LYZaNDSHL38vgja2Gw6EPdmDXjWmGA9UXNBxnsOWJCABa38uIOcYVmQ406me9iBP3
         G0rVdvmv01DAjk7Vd67nEw1CTOnWmBSgkqD9oKaoYi1/IyWw4Go+ny7e9OgXD0/TeNQN
         VUQA7Vz/QLm+2vNEEBGXrSsetJiLFpsEnSnKoMwbygHUVOtjceaJJuphrPvkGO4CmljZ
         S3uPLJxXUJaanblbTXrKzyDswIiAokcHU/tVGSiptM5JixJHm320idY5rEalkkwYTC0r
         eFVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798359060; x=1798963860;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W+NlfpUcqF8d/AQTyhjrhhNh3kyYC5W2kWPYN4ZGgc8=;
        b=T0cr6cdRJ+Q1Cy7lwhTLUoXUrhTuHlyhGm8ACDtdvQawExYXnY3PrF/r2LBOvaz/j0
         LH2yyIYNjkUIfcBpKkaxqdbOOOHlqks/jumzl37aULuh7RuE/fE4mSUUfQ3IjLhaAKtQ
         Uf3KMRmDaJaLDowDvtV4LxEOse23KyVn+gXQkYKojAumIjvipHyhZYfuZddmpLznPo1p
         bqkb2PMXGUh4weVlqkEg49dlMOQliKDeKmO5a+nPJNunRnH/ekSSvL2B+Zz7XsF5T+c1
         GNa+OMCVp7ybJMZXfdej8KE0B9UyPoSghDGH653ORz6Fbo0yf3tQJ0BrohnA0uJulpYT
         ESLg==
X-Forwarded-Encrypted: i=1; AL+hErF0ZrZ+vmLtLjIbI5vep3jxg9i6gayrTaF8iOHlj4DSBsGvzqVv6G0Z4ZUoBAlVMu26M3uKWow=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2ruPRmCbCTUYyGtVssC5SJjZmt6AuSSBmAUtCwTtJ0rO6+yMZ
	P3xQVkVfsQLQ7uuYSoa8CAL7amANVfI3K3dXeqNad0PBK6flMeYqVKlq
X-Gm-Gg: AZFdTZdiss6g+ATCwy3Br2S9B8zGkR5fO8Gb2a0EeUwJsYzEeCSHJITWUvRzAkaYC+C
	yEyWqZAam0lsqdmKjG2PypXpQrbbJ95NGpBFcWamxpV5rVhJJsE8uwfYHBV5LjVTznZkI4se2hX
	dYUxki22Y/mG41aTYkN3AKyIYtmPqKExj8E131LNa0ZMMpHNBQtew6HEo9sUARo4iWwluzh6rJ2
	w6L10JP1z1IFA7ffz8xrHplTKc9p6388n15dP26gvPhh31R8gxnIsabTtkA0PNnJ2lQ9K3zQdCQ
	0S2i2jL8Od2W50oH3VaLBox6eGVvS+HJNci6H3zwKKwYOAMz3gGLvpUnRwZZLsLkj0bvLxraXua
	G1NW/GhQTFUnZ7yocP8A2YJflRaO6+sa0MrpmFZjOrxwYDZExfpGUn319AUxGpQQTpdnBGurgld
	RWJGZCrh7QqxoU2/8Nmre/mst4VHAGmCcp1WiLQa+dvvX2l0zNZjuIOqhAmIMyZDbVYaM5QmURM
	OEOytsnG/g+RDdniwcbNhCHuvk8fywYDyEI8FNdQLoSe4KIj6lC0+XK+7/jxb6JAQ+2SBZ1MHqC
	O4UUmoSLZHKHYPLsk1J+LejEi1vMnCxSC+MSyqBsiOef9+pnVAjH/1Nob3LpouesJTf2f4W2Ore
	pqifEF18=
X-Received: by 2002:a05:6a00:2e07:b0:8e9:6a4f:6974 with SMTP id d2e1a72fcca58-8f274dcae96mr12749031b3a.20.1798359059624;
        Sun, 27 Dec 2026 00:10:59 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626801bsm17752242b3a.31.2026.12.27.00.10.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:10:59 -0800 (PST)
Subject: [PATCH net v2] i40e: use 5000baseT in the 5G entry of i40e_speed_lut
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sun, 27 Dec 2026 08:10:52 +0000
Message-ID: <179835905255.1311005.16515500901737978747@gmail.com>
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

