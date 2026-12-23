Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798008852;
	b=n1VzEq9f0yLUkJdQtJUwSEHIRrZvQCPHuTuI8iLhgiTUezbDseLKnCdegjRewSefnrG3
	 ZKlMosgjPtRrli78hEi7tFRtJitYM8FkmNFEtF5i0Lq5XOE76t28QfbHaaA3zJVHMa7fu
	 pLShBrziMbRNUB6ySVoxi/qZuoNm9ZTnGWwSxp/j6M9dkpl+QTlxueIb6pXn5P5YHXyRY
	 rwgMiAb6mO8C+FS2xc7TdDINwuXXIJ3kG/B+jjtTf+H+Is2Qt0FBpuZMpgevAvmAUMCOw
	 0YhGir8NgDkNCW2/mz50ONJwX8gfIoPSnsSxzoF5+Wqn9zrEygxKUsmiC3+TavHGD2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798008852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=Y6yBHm3u2pguNELlbqRWwK+DPWJsviFjAZ8x7/5QuhM=;
	b=UMT+gfL5bVWIEL5GPgrgNnGmRSG7TbObIEhjRBuYJ4K9lHoOV+v3esonSvPtMbxYf3fb
	 heW9xBWCat2YcZ7+I4pMnczR9H5XYd+kpK8M9VpzzeRlHvG+ZnpW2OVCC9+njvs3RbLPI
	 IyZ9CoGZeWCUdzJ6NuY+DNtj5u8TMFPFuO70/NLSsW8igSPK04GetboNkq9z9yB+7hrX8
	 bVCicICghnTTv/DdxFWe9OuAIMWacPPDYtIPD1+nYl9TSj6IoO1X5rUW3E097OwSTZSSy
	 815Z/63OC4JkYcCd4PF9OYKTRhiKB16Sex7BYlZNlG1BZ3m2ZAY0lvkBnnl72W69raQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="aUi/cWkB";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D013606A333
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 06:54:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D013606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aUi/cWkB
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38ab58f2d41so3575870eec.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 22:54:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798008851; x=1798613651; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y6yBHm3u2pguNELlbqRWwK+DPWJsviFjAZ8x7/5QuhM=;
        b=aUi/cWkB/m8OG0qt4iDlXC8SeIaffMHbOY0EL6HdwdhUiHBQlPEtLSpJi2R3HQ9xzr
         8flTIFhXUth/g/bkq4kJEjA3jnlAEJ8K77aBJR20LtyIzLx5efxjz+SZHtJn4un7wxXx
         x9Bdg/HlpR96sAb8g99v9EkV+E7kKg00AzN9FrBNUy9RiJqlQAbd1UaMRbUxerCSKI7Q
         hiQdmGAZFLIgvKvdpAFUgHaq8LWp76CbPeLEFGS2UYxOswGzX9gk087QAlnDzSP06jQ1
         3AEbvd2oPV+15lASAjLgIsc+Wq0b7AWWAtBbe6EdA2aRM+/74ZM0PCknU1k+Go0ofzin
         K29g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798008851; x=1798613651;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y6yBHm3u2pguNELlbqRWwK+DPWJsviFjAZ8x7/5QuhM=;
        b=nDTNL7wmj/GFZ3N+bbPS4S9Xp1VGxQnO614Pl9HRD5HdJmBfhQoH4kNQj5fsd/B/3A
         2yiiVJHwiPKwRqm4cN6tB2vyQq7GA1WC0XAgJmfRMMFk+nBGVRwNgv/VZMra3eluTx/b
         tu7ZgSwLLAR1Sf5YT85O9Hl0fn72rIF5i9Tr2TTSAhFmaj3YleslLRQoLBprQKXCCwNI
         dY3kSQrkrfI/QQ9aZpN4rJZ66NQzcTNxxbB9xyzy3MH/XDmv2Vq0jCXJgpAOHITdXnvH
         7KStyWogzE/ooIFyf0qZwoRts5/pLMHXw1agwVPm7GAk5vntFMEw2o+Y1TTJXlw36xLd
         Pgfg==
X-Forwarded-Encrypted: i=1; AL+hErFoiShgu8gV6O96t59gQ3DVlswQ3uDYGpAMPQtcl95Y4QD+neiNaNv1JSlgGmhn/J/cUj517lY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEGFGPRP8Y5n829YI1zCfyLEFp+uByHp44JrldLycWFdVgelTZ
	uMXXUKmKbZ8B6CKgp01+3UFrfh8y52Q5PtWc3ij/36n3tR6kWz3xfER2
X-Gm-Gg: AZFdTZcCELcYmC7bpxl/SYYIJMEXoGMPEZM5+vRtyKLX0Rbb1UbWIKrXNV5koiZ7P+b
	XpJqJwv7Iz1F2sPSMjaTVHlafXJ76j9klkgRo9XpM8zQ6pvzf1vBlWozuM6CoE3H9lI27C0Hiw6
	kDiGg9c+ZzJbiHdf4dIPpv14HU4GbaNiLetz3oALWU0UlRVK6MQyIJX6Rp+9hFHlvcVoKnXL7fv
	TAU/FKLlILVG1VgjzEWiesAE0WwJ5HkACdjWyKUp/LEUEmwg8iKZIi5uvDBjIOx906jlV7xCLOZ
	TSJe0hsGl6wU7Qj1it/11pBxKCR1aY/9cMnFSiG07xAybVZLWYJCn6VzHEqbqEQ72TBeIMKrOq0
	mMQPjXhRu0NgcndSzQ3bm9EEkQsWgryY+keyL04VkroGrX20dw4JD1nSnh6ecIs8YMDLEN3KB53
	HNjkbF4WvyGlt3Tgyl0BL98SGgfIti1yWco6SVVchirjYkxQgtZQ2Tg/2OJLwhS+69X34jTebtC
	4qbedcLTs5W56/VPQx7w2I5/Awajb63zbwicHzblDNjuexrN8mtVklwWwjz5PMRzQDzQKBokPO2
	asop83FeBKIH1xJRZ+FqWgRLa3ABVlzlld9f1UJIPBapDot/aCkkqF3dWp+gLw==
X-Received: by 2002:a05:7301:2f85:b0:38a:abc3:9e67 with SMTP id 5a478bee46e88-38b27967bf8mr6435674eec.27.1798008851093;
        Tue, 22 Dec 2026 22:54:11 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm43233436c88.8.2026.12.22.22.54.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:54:10 -0800 (PST)
Subject:
 [PATCH net v2 0/2] net: mscc: ocelot: fix entry types in "bridge fdb show"
From: Alex Guo <alexguo1023@gmail.com>
To: Vladimir Oltean <vladimir.oltean@nxp.com>, UNGLinuxDriver@microchip.com,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 06:53:34 +0000
Message-ID: <179800881488.3073250.1300029679272127517@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list

ocelot_fdb_dump() reads the type of a MAC table entry that is never filled
in, and reports the IP multicast entries of the MDB as FDB entries of
port 0. Patch 1 fills in the entry type, and patch 2 uses it to skip the
IP multicast entries.

Vladimir Oltean reproduced the second bug and tested v1 on an LS1028A-RDB.
This version has only been compile-tested.

Changes in v2:
- Split into two patches (Vladimir Oltean).
- Skip the entries in ocelot_fdb_dump() instead of returning an error
  from ocelot_mact_read() (Vladimir Oltean).
- Use the output from a real board in the commit message (Vladimir
  Oltean).
- v1: https://lore.kernel.org/r/179707928761.2594662.8419723664523340250@gmail.com

Alex Guo (2):
  net: mscc: ocelot: set the entry type in ocelot_mact_read()
  net: mscc: ocelot: hide IP multicast entries from "bridge fdb show"

 drivers/net/ethernet/mscc/ocelot.c | 9 +++++++++
 1 file changed, 9 insertions(+)

-- 
2.43.0

