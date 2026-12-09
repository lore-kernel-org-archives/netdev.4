Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825185;
	b=ooXy0xEpwD4MIiCqrmOWg87FQ2HcvXMZFTdQ5dGgy+lY6V8x5QHYv+g1fe0ymhFPHrZP
	 tLiKP06YKdT+xuzjNqTz+O0Xo03X2RiHmq1UogenkjtSRwRGxCjriI/zB2SOflKQnkR+c
	 lubLN5AXRrSklrgUewRVAxozIgRPWYYPpGQ/QZ/tYU/aW5CBW7YVnwQBAAEdyVcdER301
	 sru5Efiwmzia+fqi6wpcivfJwhZxXtP9H+3H7UbhVkT8uC7nI6CEeiFzixel//g8xZIkq
	 nnaw1vUEResfYj89tCvWweizbiDNPIExAcP/XfeYdp0JrGg0M7MBvZ8QJBPWP96JSdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=ewKkcRW3HlAb+KHix2DgC1JFv3gzH/tqphapVq9pIa8=;
	b=W9o5uLXVUZXRmQdu8hjwObMpEmvgZUd7FXULNPDpA0YpBNdCwuDAUbAfDTfH3IGOHVgX
	 dHxX9ms6CN3i1Wx/nDhmtRJChVnZO9eQ0+71s32gxMb2ee5dybRPGgzQ9dPZPYLTAjOqp
	 UFeRJi3wpouJjwEC4+GDG+E3NpgSW/anmq+wj4cJEXSki3FJfTKPSYCw91moJheHMQWsZ
	 UoQ1XZTlELNAWSEN/u5at+qBmPvRhEUTjOGesR40s2SOBw+rEGsadtmK5UApUCWpELhaS
	 y2PEaETZSnYO/eqzr7aAiwesZsBxAvdbxbEPsgGAheyY+5Iz6sebvYsg0t6gJ47L2BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osTa7ad5;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFC44606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 14:06:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFC44606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osTa7ad5
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e07f81c279so650009b3a.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 06:06:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796825184; x=1797429984; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ewKkcRW3HlAb+KHix2DgC1JFv3gzH/tqphapVq9pIa8=;
        b=osTa7ad54fhyChqCaeU9o+33+Ajq/uM2TcOIWBhOFAKNThtiUqf2MTb2Kd5nVe7j5B
         ErLmnJG8tIhjmYqpJxEYGl14O5KRtvTxmYIu9EFw0BIqG8BtM8JaY1D8pSr+RArQ5iMv
         xacRZWeghVu9Ixdccs799qSxXsp/MxhhEMAGq4VnP/ZpVq/mPEQQvplG1DVE+9ZvXAAM
         amB8mJQzPFohWS2BnvU5el1xEs3tbd7utOqyJyrwIe6vkvnhxzIvBO+ECts0CRll1e1E
         DNT86rTSciPoa1HnUVQKeJT/kiVtZkDSNMVuq6wi4sDLSOHjz3EllActZhOnDQM0wdd+
         z7uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825184; x=1797429984;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ewKkcRW3HlAb+KHix2DgC1JFv3gzH/tqphapVq9pIa8=;
        b=kOQ7pqhkInVfopS8B2lI7nE3gXALtaOl4RNnCAy8a8EdNyoMHT6KSY8bp0JqvhvAZq
         9LIbeCVH7YXUF3YtWgxbRJoyeT5t6VHY1znZLwRT9VLA+KP8ZYxwzx7JXJXKu9yl8Ae2
         blULEsenPJVahxnrlGLwdxD6ZFzMiFCPjRCR4UPq3pUVYUZxa8AI0/CPasg9g9z8JunU
         IKH3DX4QqYFqWHEcZ0teAFyHCSmT0PW016lOdIPB8pf8yXwrsXBpy8a7X3jtnsyuoiVG
         v+4Ge/0tkwv/u8AhP9w0UxGxALvAdx3Rt0qoDqOuYTi46h4qMrPhr600oOx2bGw7uH//
         3Btg==
X-Forwarded-Encrypted: i=1; AL+hErEBxLy0d/CxHDi+xT6Jz5eTsr0GV+yThqqLjgB5DhlU8qCXmzeHfejhXa1R2wdPojKY/q/9PA8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4fx008yO/rsdEBXqsb4VaNMU1swRML03ExcECQBoDrPcm9Wnj
	+BdvGXQnCLQJvIJEFfj6QjtA4zdllmJ/5MTncTYBg4o6r2nm8KMzZW2lbkbslA==
X-Gm-Gg: AZFdTZcLiK1hhec9vE35loHoL24GZoP4KVkyO/y6F5mYWPQGU4QkwjY/jTBfsrZb7c3
	MWU1IkoSwsU12wDgJiTS5qZnt7Q8zokVz/z+u2twQYmyQ6lnE7PGSZT/51CElbMctqEZ33ACJLS
	H985SzWZHeK8S37KcnuMXGusAl7icG1akkslvuV4VogJ4J0oD4lR0FFKDXwBgPnGSyJ+oy8k14n
	72kWA1PxWbJDBbIQC9O5VdHtAmiM6cHrgHw3bdAAz6ZJzzxCkcd+PKOus7XucsypVKMCNhDW609
	ITwntGFVPM/7Q/NIlmNg93Bsd32pvSxrzn1GjBtCxZj1O7tonOuCV2OqUC5SfSbFMlsB4DnJvYp
	E8GsuO0MM4OupJtUkpYkNY9c4aG7vSSCR90eUgFgp/mx/M0Gj7poCcGjBDYBXLXIP8ujJyGtrjy
	yP7aunNCpmLA4RIqZJ0lpKpDFBFOzD9yz3seSjVyeem2zLnzoCW4O3WuEmfKDdVqK1AzjTyZXno
	Ogtn1Frvb2QGYCAUVFt7qrcuRUirBdZG9wk1YyDZl2nhVJ5Dsx/D7ZULBHPwn9eIC0TQgqfxqPy
	laRqQ1+HKu74HpfoTNcCeZBwKNqh3xqwmiUJL4J6
X-Received: by 2002:a05:6a00:3c93:b0:882:7bed:3b3b with SMTP id d2e1a72fcca58-8e5000a2af4mr2914621b3a.36.1796825183848;
        Wed, 09 Dec 2026 06:06:23 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fcb5d2bdsm1728106b3a.54.2026.12.09.06.06.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:06:22 -0800 (PST)
Subject: [PATCH iwl-net] i40e: use 5000baseT in the 5G entry of i40e_speed_lut
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Mateusz Palczewski <mateusz.palczewski@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 14:06:16 +0000
Message-ID: <179682517631.1752025.8370989447810280025@gmail.com>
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
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

Evidence that the bug can trigger:
i40e_set_link_ksettings() -> i40e_speed_to_link_speed(5000, ks): the SPEED_5000 row 
tests 2500baseT_Full in ks->link_modes.supported (i40e_ethtool.c:1188). Real NBASE-T 
parts support both, so the wrong result is only seen on ports that advertise 5000baseT 
without 2500baseT or vice versa.

Similar fixes:
- No close historical fix found; i40e_ethtool.c itself uses 5000baseT_Full for the 
5G bits elsewhere (lines 863, 876, 1386).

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

