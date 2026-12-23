Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798008855;
	b=kYFcWwNac1b/9h6hfXbsg+bqt5/ZnP0+kFIJRl7eWeIfVpLZy9UB2At2+m9r/bHpUGzj
	 rYy6Mc+qDjxfblashIMqX3IPd0UoVvg5wP6GrSn3idWbGprZQ6YB/nLJ7sOLjb9xQo5dF
	 7dgwBMV5by5xdkd0hQDeKuSYXfvvhsHvvvGdm/Kix15uEzOpPxfQAmR9U1GHQw4zNbngD
	 s7qYAJfJoxLvhPmmMjK4WcuIbegrW7Bxg/GkFHySlkz4xYiKsoP64pdxnpw32Vh1thgat
	 NSMKavevrq8/qimgNmtzDTkcoEfiw+dZeiEfbC8Qmk+rguorRSqB2OHbzAYdP0tCb5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798008855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID:In-Reply-To:References;
	bh=dusMRpmVZVo8kMN38ypJYoL1sMbVQFb3QwD6XwVbjPQ=;
	b=I8NYhDYhOwkXtS2ZXFNDTOBxMmS0CVwNJuf0GFNYSVAGodkI/Nzg6l/8JIan+8Z1wKCG
	 36T5PXRbgUEK7/yzrYMnbJQOya0Z2ZqkUntSC9Ck9oGmuU9oTBlvrNHY4NBTUzA8hq2vt
	 CdLpCxZVngCxDEHGOd1N355lfTiYaFvjyKMpY1vzEk/MDc8bX+ExfwIKIlP8sKqY6GaZR
	 7FKOnwSEIJcOM2P1Bbu5hdq5QPqYM62FIj5wgA6Iayo0+LPOPrMMX+aHFQDXRoqgzQLEz
	 m8JmsWlHYytnt8QNgyW7Cz/VcTY0NK5stYRvNRF2SpY51+CbtLpycfuMaquJPA9gVpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SRIkFeiP;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E76606A333
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 06:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9E76606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SRIkFeiP
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38adbe81e8dso1904918eec.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 22:54:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798008854; x=1798613654; darn=vger.kernel.org;
        h=references:in-reply-to:message-id:date:cc:to:from:subject:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dusMRpmVZVo8kMN38ypJYoL1sMbVQFb3QwD6XwVbjPQ=;
        b=SRIkFeiPNd+BeVQFVRYri9LUcsq69InLH0rw1uATrq7dq9CpGJ5PpEbx+apSTfpkF1
         555AuwM2DchsXrXGG9cOPxq1MOnBeZxFslo7pbh5beoNumYWcYz+H4QZVD2c+aF4wCno
         xigmq4vXIMWWXeMrD0QGc0Zc+Lyg0eRfgfZoiF8Igz7azjKiZ01rAtNhPcaiwEM9K49a
         ENabJJbOAAXbsaq4obLJ1l6zXYUGs7D+Zwbzgb/EVGaoreC7A1ykSi9E6SYh0/mmpc56
         BRNcjfCmcGvVUvt/sGFhRY6H0QP5TRsnwZzCWmvvKGB9oCJCowq6/cm9Il1bmra/F0Wm
         gpEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798008854; x=1798613654;
        h=references:in-reply-to:message-id:date:cc:to:from:subject:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dusMRpmVZVo8kMN38ypJYoL1sMbVQFb3QwD6XwVbjPQ=;
        b=zCdniVje5yr0kWuEdgv4OdmpUgFxGL5pp+L+dr2VtE9/7vj+WDRIQBr/eZiuOJoAn2
         WkS47UfPU8g55vwHxc++c4W4oonha15F1th+SaG2Ye77LWss7plYlFzuZ7dnuqeA4rzG
         v58dulucx11GI1l6ZRsm3l9QpaG0RybB/ULMhw4vuXfu48czLYLTbeQeY5fdL6cVK+75
         u7b9lpytZALZaa7ztLaI60QiLdYsCOf1WbOV83/uHCMbYvsKQcgzDm97QNSy9qrZeezB
         +Vi/WZlV+hfAUzN0i29NhMqd7FM0vxd+5C+AcZondQ6rgmFDwiGWbtKgGIYdruGIbyXX
         jZyA==
X-Forwarded-Encrypted: i=1; AL+hErEORCM5QecVSvlYZ7kmkSNkqjc6YhmF6Y4aLLPOERYfTQf6lIsS4LW9I9ZPjVdhassb5wFh1ys=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbRHuPG8NCc3+rUMY0Ah1bBVnR7/gYuxTnfiV9MHsEFRTDtmXk
	MmC1DZaZTh4dkjgXg8zIm44ocwdJlyUX13FB7LS5D1vLtlytmz/UpkCG
X-Gm-Gg: AZFdTZcWYHx4C0EuHBj/nsk0AO2PpU0J0KDUF8VX9S/IHl09CDv3BoCOcJ2ecqfLfTD
	eOEAIRrBxQC2v2jOmdX94SXPrMJEmQDJpGwTt3cwbr3sBU8SX7qVZ5AawwFsrV297iprO8pL/WN
	u+VZkpr20KE6ljK0bA90GhcnRWonsYe9Ei6lSPQm8jBDf255ATgmrIK9yr4UiZZsdRtI8nAgAL1
	t0Vqz8CalpC1S5DXve/2GXHhBlDwJtOWI0IiHOzsvsHIpMlD2OWCG9K3zxdfbjqTWnVKYXMUMnx
	40GrwDLTZjLp94prYKs9EvPVB3/amHvvgEHKiVE4a1fbSyANn+oNe6HwDlOyRaAxbaduIVszn4G
	DnMkDIF7Z54l2TEhbMUcCU4GgJ5Cv2C8Scc/dXe8C1v7aXIYwbOEkEOlkoc5Uw1hr3BFQN2+C51
	+XgZdJ6ldPvhaP2gaKPRrfqxeckO6q30889gkDuWv/AFH+JaFX+R86amb3Fjf1S9QdDXrAMLNHt
	2IfjoHjaNhZQ8sJM7wbJWr+7dl+WLsGqIC6q/KK2sAunN/+mswGnhl0yX1yqS0jGHHSKrU/bExS
	MaDoo3koNuxDQCfXw6+U49LQjgXw2wGhs3sVUs+B14yip7tVJIkDsxMhDqXymg==
X-Received: by 2002:a05:7301:9f04:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38b180cde9amr6641154eec.1.1798008853893;
        Tue, 22 Dec 2026 22:54:13 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm43233436c88.8.2026.12.22.22.54.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:54:13 -0800 (PST)
Subject: [PATCH net v2 1/2] net: mscc: ocelot: set the entry type in
 ocelot_mact_read()
From: Alex Guo <alexguo1023@gmail.com>
To: Vladimir Oltean <vladimir.oltean@nxp.com>, UNGLinuxDriver@microchip.com,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 06:53:34 +0000
Message-ID: <179800881489.3073250.9549582078165736940@gmail.com>
In-Reply-To: <179800881488.3073250.1300029679272127517@gmail.com>
References: <179800881488.3073250.1300029679272127517@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list

ocelot_fdb_dump() derives the is_static argument of the dump callback
from entry.type, but ocelot_mact_read() only fills in the MAC address and
the VLAN of the entry. entry is an on-stack variable that is not
initialized, so whether "bridge fdb show" reports an entry as static
depends on leftover stack contents.

Fill in the type from the ENTRYTYPE field of ANA_TABLES_MACACCESS, which
ocelot_mact_read() has already read.

Fixes: 531ee1a6a325 ("net: mscc: ocelot: break out fdb operations into abstract implementations")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - New patch, split out of v1 (Vladimir Oltean).
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code.
    Compile-tested only (x86_64 allmodconfig).

 drivers/net/ethernet/mscc/ocelot.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/mscc/ocelot.c b/drivers/net/ethernet/mscc/ocelot.c
index 9dfddad1aaea..c6d5d1883d87 100644
--- a/drivers/net/ethernet/mscc/ocelot.c
+++ b/drivers/net/ethernet/mscc/ocelot.c
@@ -1563,6 +1563,7 @@ static int ocelot_mact_read(struct ocelot *ocelot, int port, int row, int col,
 
 	entry->vid = (mach >> 16) & 0xfff;
 	ether_addr_copy(entry->mac, mac);
+	entry->type = ANA_TABLES_MACACCESS_ENTRYTYPE_X(val);
 
 	return 0;
 }
-- 
2.43.0

