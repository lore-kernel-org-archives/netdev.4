Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024667;
	b=R5vP2c3DEw4RENaBK9e0zWzjUTYK92HmnB+6tubb51KhMolqFdp7cC7dFZPw2DJV1Jb2
	 PZYt8zG+Z1Emy1Ki3yRy0ewm3Oc4+bC5eVTgFWSyPQC8Q4Lx8hL0xmWNiWto7XcPolzKX
	 b95hnqdc5HIwqSdwaIj9QVN77WjYYZExVP8lkX/uYfUubV4GBVjgAnLZrxCnAmCIuents
	 gL+ik8pQVC4n8MZdP9wmjhmZTKN0rDnxxL4GNRoH8anoph9+TbRULC7olUrO1VQuRpvhB
	 AcwLhhMncFSXel2DpA5qY+/zzK1zlrzhjZJT9IrgZ46nw/2E/W+u5y8yh9PL560r3UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1hqrQ1lWmmVtDDUB2ccLNlh0Az4Rx0B+4Q0HE4qAUkI=;
	b=gNis8O7xzKXvj5NhQicKepkQp2d1oGYZLIsCHHSXXwjFP8PDHHAXPTh8DQgU8j/u88MB
	 YTqI1aXsSd3Rlgyys55/YYvPAMZDRR7m0yxuAJeSAwPDBrDcTRi/DWSkyUOBzlEJ7gCf6
	 EyBosA43u+U6X68R1o2fGyW5czpvl8yjvdK1brcghMedvUG7yMKAI4JhsZPt8Ib5VO0po
	 shAz2GUQNU+QfxMt9C/vY9WOve7zW/43GrDdIeyyHLZJ2M7tg5z7+tRoPNCCl5nxjWi0j
	 wKNOWYQgn8AvzhtM7x9JT7tViTA6d4S/DM/Giw2Txe0wTIOCU1yZd8kWFVbFFw/uoEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FBgqahhX;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3724606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 07:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3724606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FBgqahhX
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f048476ab9so70015705ad.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 23:44:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796024666; x=1796629466; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1hqrQ1lWmmVtDDUB2ccLNlh0Az4Rx0B+4Q0HE4qAUkI=;
        b=FBgqahhX2RVVmAd8gV3bt4B17QiYs5MQKoDsArV0i1FUlGIwTE15oFW2IZ/59Y0/hA
         qoyrYubTaykoIyzzPWi0IZvK9HDIvxV081QORRiYrQISGQt4uG7bcqEvdoE5fBEmtzRg
         8/WQu7qZtA4uc8k3Ij1m0GEsAKCu/UoQ07WZqxhOqavqJkVSnOmmSd4rYoQO1PZMQGp5
         Tdqoa4EF4pvjC45Aj5y4px8fPARrNxdM9JmzTUJ4IqtiQZEpB/UVVKiBkw5UY5SFc6pp
         kN0tkfQq2U7GZF51a9NO4bbD/rjK9b/TYtUq8pGQTYqff7RJUCegJAcLhDh0a1uZEgFo
         Vv7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796024666; x=1796629466;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1hqrQ1lWmmVtDDUB2ccLNlh0Az4Rx0B+4Q0HE4qAUkI=;
        b=AXJ78b20G593k4o8cAq64Q/vFibb+eBRicbLWvEDO2vawLw0agZWiYa5edc1i1qdyV
         g82HEyFrLm5t0762J561idJR18Rq4eoQb5iaYwtNS4ZzxWPzHDeqPg7mNIEcqDpdsYOo
         kle7XQiqVILcnRWuA/EWl+rFw+NkpNNFCei/TCmnyWBtrnu30dmxiwSYVIqCfoQQ5SKL
         UUUkohmktBClmg2TKcfgvl4hIQYA7STFXXRNMsc+PBOgaycI3ImcK/RvYQ2HThaDrwX9
         ouOOSn0ym8x1al3EBNCZbliDhQZzSGk4uhuYwFrDR0CYc+R3OiJgXL7Eh2YNhfzgLu4K
         NVhg==
X-Forwarded-Encrypted: i=1; AL+hErHLhezIMXw9zu/zksn8iYi9b6D6gQb2e/IafZZ07eTZoPDnYUcQOZsgx0odK1D9wF0lNLOI9Jo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+89SsS7bzyBzGvkIqVsCPKjYlv+AYuWzictjVvjc9U1/h3jICP
	mQDxwR6fy2yAYNAAMqpg5/UEQtuWJtLcugyV+5fjsB47bbV60LoUk76U
X-Gm-Gg: AZFdTZeTuRbBulJ0UBSZOjNUx7Yzs9HLvGHhdkvKztz/Vc1R/op+zd0GVPgHP5ZaFLv
	iMhtPp6dLyj+MNC6tb/m8+rg9rNkSyrnDjLOmyYswFfF1OuVex3Z2vYkS0waOVtGaNhbF2HxMSz
	O/JyW92t0kw6d3Das94+HNX3JalkUcNi04NM6xoJjcrbVHlJUfLl442w7gfakyQF4PYdLEX/Oju
	3ZKv9SvO/EebZKrg+6Z3koeY84sXV4geIbkD0FZCZu4EA/53vgyrZ1K45nUB//2gFHL11N0iEow
	edFbN5BfPQvRk9AeFU5VOSOegL+04LA1/ctcqYb2b+DTPdQAj3AvSEkagNd7H/1LMpykr2OyDI4
	nhTZOKpbMs+9sLWbhuIKLRMyuiPxF8StqVl5Z3W86CsR0YSxRfPEgo7TR07xTT9KolSihKQSPhP
	QvobWQeTtkWF0DnrO4DfRRPB5uzfGKTRFsbYNu9/sYnzkeoZpkyia8DAm3qTvhkWDtgTHdIpCl4
	lX7YHXFQS5cJKQ8Nc1ZKpiyPyUSFT8kgSaGhn5JoLlp+AJZg8Qs3xQVZrhRReAEmy2vOJEoYgbN
	GoVFf4aNdpjYvcsaW6s25obILqlBIi43z5aVPcjvRMps22zpmz5Da4JNh+9rcoakzwAsFV+wO5m
	sx8n01K40vGG/WPu3jMTZv5Q=
X-Received: by 2002:a17:902:e5c5:b0:2f0:345a:25ab with SMTP id d9443c01a7336-2f03f18dbf9mr345381305ad.59.1796024666226;
        Sun, 29 Nov 2026 23:44:26 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad0:1caa::2db:4c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0dc0ebsm156612585ad.33.2026.11.29.23.44.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 23:44:25 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Lorenzo Bianconi <lorenzo@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	netdev@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH net] net: airoha: deinit PPE on offload setup failures
Date: Mon, 30 Nov 2026 15:44:19 +0800
Message-ID: <20261130074419.98169-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

airoha_ppe_offload_setup() calls the NPU PPE init callback before
waiting for the firmware-side configuration and before initializing flow
stats.

When either later step fails, the error path only drops the NPU
reference. That leaves the PPE side initialized even though setup did
not complete, while the normal teardown path calls ppe_deinit().

Run the PPE deinit callback before dropping the NPU reference on those
failures, matching the successful setup teardown sequence.

Fixes: 105ce7ad57e4 ("net: airoha: npu: Add a NPU callback to initialize flow stats")
Fixes: f3206328bb52 ("net: airoha: Wait for NPU PPE configuration to complete in airoha_ppe_offload_setup()")
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
AI assistance disclosure: I found the bug. Codex modified the code.
I reviewed the change.

Build-tested with ARCH=arm64 allmodconfig object builds.
I did not test on hardware.

 drivers/net/ethernet/airoha/airoha_ppe.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/airoha/airoha_ppe.c b/drivers/net/ethernet/airoha/airoha_ppe.c
index f5369c4576..35754f8d2d 100644
--- a/drivers/net/ethernet/airoha/airoha_ppe.c
+++ b/drivers/net/ethernet/airoha/airoha_ppe.c
@@ -1450,14 +1450,14 @@ static int airoha_ppe_offload_setup(struct airoha_eth *eth)
 	/* Wait for NPU PPE configuration to complete */
 	err = airoha_ppe_wait_for_npu_init(eth);
 	if (err)
-		goto error_npu_put;
+		goto error_ppe_deinit;
 
 	ppe_num_stats_entries = airoha_ppe_get_total_num_stats_entries(ppe);
 	if (ppe_num_stats_entries > 0) {
 		err = npu->ops.ppe_init_stats(npu, ppe->foe_stats_dma,
 					      ppe_num_stats_entries);
 		if (err)
-			goto error_npu_put;
+			goto error_ppe_deinit;
 	}
 
 	airoha_ppe_hw_init(ppe);
@@ -1468,6 +1468,8 @@ static int airoha_ppe_offload_setup(struct airoha_eth *eth)
 
 	return 0;
 
+error_ppe_deinit:
+	npu->ops.ppe_deinit(npu);
 error_npu_put:
 	airoha_npu_put(npu);
 

base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
prerequisite-patch-id: e29c14650c775fee7e7fa5755614582933aa0b48
-- 
2.54.0 (Apple Git-157)

