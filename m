Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456920;
	b=nBW6d6ps5Y1srHLUhs7tv43v/VhNHlPI7IafI6LUSCIt6OgmZSvNjyYnW+SVyofdJvMG
	 mO+7QefnvFcKyFb4prYS8xc1C+T3LxYk6LxGPB54MVymdgD62Kf2ahNuYn/YIjxwaXyIn
	 UZbotlmy4uxgjTYNUdSmk6EoaAGvQTyjvzmq50G8iGLXWcqnfJJP+Qauxjie5zvHXX7JN
	 U//Cr+i7SApfBTfSZuxz4qUk7NzxY5KD64wYIFiE1oU4sYrLds3AzS7y55oe4pmi1FO5s
	 EU44VArd0TTWAbJ9ONsu0ZHcWd2j5KEyRr39kta4AugI7lsJTNL0JGqjOSMMhIe0nOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Wvq7GRVmohLFAiVZoFDDJaRkmqR+/nWwrL0XDQJy95U=;
	b=1aY0mwzmlBAGiSKCWg7tdHlhVDPDpuiIhKhDS+qqgbhrszQ+A1HJhVqj2NwN+CeLSvxt
	 5TNKBsKUSuhp9cR1pUrNLxLdA6Xof8rAZU0yq1G5wzDFsti3a/8rJ9ylHNqqz1sOAoSUS
	 0yJ+MQCLnLHY7d9N7eagksctU/0MCzxbloOQ/4qoJwCoO0bJb06p6wQriINlxZUEXZ+lL
	 n4KlSSLOYAwaOznJZAj5m8DlkHMaOh7rAv1hOpcsLtIP+yK3Ix3mSHkZlQRqyVos7eUlE
	 0gi/a6Tz0RZhI+8MYHbpH706rtJ2bz0LRbHBqM1wWtqllkLgCg43bxVnkKQYBxHXmVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EXfPpR2y;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF0C3606A336
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 21:35:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF0C3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EXfPpR2y
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b877050391so7159a91.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797456917; x=1798061717; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wvq7GRVmohLFAiVZoFDDJaRkmqR+/nWwrL0XDQJy95U=;
        b=EXfPpR2yZvFhh+KbCkukk7zCWmeyyDPR0uxUpsJB80a/V+ifk6Cpo1XYP2PV0Ec6im
         7D01amGdr+/FSHtX3vDZIMc8BZhddlE3DL3qqWir0sH9Mgol145e1PEmaxWajegtBdVc
         A8Y3bmF1qtZWC/0w8Kp4N3GdIpagC7xJOB84/mwuzp7FALfXRX/V4RjVQFupkuW1nve9
         4SYjIcy0d6fIu5c+Jd45e+12qyYhme/ZdaVpH3YiEh9i9eQNupjN0xchkRXL07U9/41/
         s58w1hcgH5R4QKpt8EG7SfovKH1z2PZUi++ol0Qmm6UQ7DuHxW2yGu+ejkhc+luYr4oI
         OOpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797456917; x=1798061717;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wvq7GRVmohLFAiVZoFDDJaRkmqR+/nWwrL0XDQJy95U=;
        b=BruiyENuMYuoDErDnc6aX7tDPQlxUM8nKJdThnmW7ctMvGj5LntumQ+Im0vezddIW8
         BY4IkXWe78qDucU4V6Pnk+m/V4dAACkYg4+mErLZWXZ2FPl+jt1uhVNezr4pnUrqtvhR
         F3/U2V1ItIWrdI+jG+6o6h5pfEFqJkEeVKzuCuA3gOCnG6oVcrkgO1PZRkyFVnrX6U5F
         bgeysDieOYNeiOgMP/K/5iFrlAtDZeHhwCATNc4cpq5nYO7EEuuTxAogO5/BCvW+gkZ0
         HAYBo9Qpf1w3aX/+/l3N19SW7HcV94tTPPn3Bp1cQtm5gN7WllotqDUTFP+M8vUZji7y
         iiAw==
X-Gm-Message-State: AB4q+uHHN7Bfdh/09AdiKKTedfld9//p+ryDrOtxgGay6w6B+R3lpGIO
	PLrmDyTEzAZAd1Ytn+DGrg7s8qaoyDkHI3HBYp6j9lXSDHEjOia4xrwBsSQVkg==
X-Gm-Gg: AZFdTZeIjrUNGcbmMAWlW/349VQDp5hQTie0v7RNjPWvmTH8pt8emA9pruWSHB+LR7x
	hGYfDAPHSH3ZbkPXYhfaAvDwoBGiBN6H/5r2Kx5fjtYvpZYxvkaL1bBNKJgUU9u3t+fifdc6Wli
	/ObRm7m6V/3uiaNVquGrq8KHLX+WxbfZtyeFktuphn2p2tdMwrW0yHjPcPxMwFszv+jEX/C/p4H
	E6gc2bP3t3Rca06DSRDTBOPmmy8wl8Recf8Relzr8HadIHl2i1CqYDMTuf+A5ox2EdtpxWYcxmB
	ywwO+zonYGh8X3m4Hr9u11TiiBvu517aDnHcYH23O3PWudiHLOfmmciVHpdNzRSYPaD4hoDQjSG
	7rJ+DJJPLf4fTFtESHWiTZQOseFk5BOGjgm3ez9zEXexJ67cZTfOix6dhZ+Jo63ezMQKHHWn98X
	00TG3I2a9968uoda2qaWhvcqr179Q/LcOaAOOcowpT5yJARDbUmVX+LiYh9byCliKOddaSYBtnb
	UG2VHo4aZE1Fww90beB4stL/RJ2kphn0jT/XZSP1Jg2ztzp1QiX/dZTK9qH83h8hb7Z+l++4nBN
	Btu1btvlD6uNFIUU9EaJ/s+x+yph2FhpPxFExJYTIns9gO6Hz+kEIFmdvuRzh/9sv8/28GxtGyG
	2JA==
X-Received: by 2002:a17:90b:2245:b0:3b8:dac9:d328 with SMTP id 98e67ed59e1d1-3b95e5fdd2bmr925257a91.53.1797456916718;
        Wed, 16 Dec 2026 13:35:16 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm6276299b3a.38.2026.12.16.13.35.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:35:16 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v10 0/2] net: dsa: motorcomm: Add limited ACL flow statistics support
Date: Thu, 17 Dec 2026 05:35:00 +0800
Message-ID: <20261216213505.3217962-1-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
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

This series uses the yt921x hardware flow counters to implement
.cls_flower_stats(). A counter in packet mode is assigned to skip_sw rules
that cannot drop frames. skip_sw rules whose stats request cannot be met
are rejected, and non-skip_sw rules never get a counter.

v10:
 - set FLOW_ACTION_HW_STATS_DISABLED when no counter
v9: https://lore.kernel.org/r/20261212231742.1908001-1-mmyangfl@gmail.com
 - fix use-after-free in yt921x_acl_del()
v8: https://lore.kernel.org/r/20261211202402.1381466-1-mmyangfl@gmail.com
 - reuse counter for shared TC blocks
v7: https://lore.kernel.org/r/20261208190947.629582-1-mmyangfl@gmail.com
 - do not assign counter for non-skip_sw rules at all
 - rewording
v6: https://lore.kernel.org/r/20261205053825.3798821-1-mmyangfl@gmail.com
 - fix extack message for double counting case
v5: https://lore.kernel.org/r/20261203175220.3567678-1-mmyangfl@gmail.com
 - warn unsatisfiable stats for non-skip_sw rules via extack
 - emit warnings only after every fallible step
v4: https://lore.kernel.org/r/20261202140644.3402265-1-mmyangfl@gmail.com
 - do not accept DELAYED stats and do not assign counter when DISABLED
v3: https://lore.kernel.org/r/20261130164502.1863422-1-mmyangfl@gmail.com
 - reword commit message
 - fix configuration checks
v2: https://lore.kernel.org/r/20261128031905.1355254-1-mmyangfl@gmail.com
 - do not assign counter for police rules
 - reject explicit delay request
 - update lastused only when the counter changes
v1: https://lore.kernel.org/r/20261126060127.185631-1-mmyangfl@gmail.com

David Yang (2):
  net: dsa: motorcomm: Refactor yt921x_acl_find
  net: dsa: motorcomm: Add limited ACL flow statistics support

 drivers/net/dsa/motorcomm/chip.c |   1 +
 drivers/net/dsa/motorcomm/chip.h |   4 +
 drivers/net/dsa/motorcomm/tc.c   | 215 +++++++++++++++++++++++++++++--
 drivers/net/dsa/motorcomm/tc.h   |  19 ++-
 4 files changed, 224 insertions(+), 15 deletions(-)

-- 
2.53.0

