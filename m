Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795953447;
	b=DRoelXryeefJL4aewa+TF3L/YhFQjeoLmeeWlRa38kEnj458hmMTQ1DW3tN5FqkTL19q
	 ncVeYQj4e1uZx9A5zzJd0A5HiE3gTShPzsvk9P41ONS/QzCZB/nY9KrDGjUUTZFMsuZ3u
	 LcuA78z2atJSq70XEFZcT3bhTcjoybHqFJpG2a2RwmMeRIistJTE7wX0ROE1bXyJwclQZ
	 CrhtHQtA/sWuqjWHlkReMIiwvgsKxnUYZmXerDoGV+jaSHlIJ5z4v/2FKZDyE420tXRWY
	 pU1Cj2+cVSk/geFMFjzI72+HEd8MG8OpN0XOsWs5wbitXCrKB6Vclk2hOrjKxZDB6/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795953447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=hHHQdtWcmvGChDcw7MjhVWC1t0o+fo2vigSgOm0k1IA=;
	b=mojE/czhrzdjvYq98PLtpp9RIyyC8AXUJLR++puf917aGFbKuhMwYW00WZXTQBM0L+uA
	 GJWvpLcGJ1212bdybd4NTX5I7YZ0EhP3PrjRM/KMULXJPQGGILldtwfgwgUvOdk7SRSV6
	 n1QU1Pcz+pYj92/+WYF+xteDdXB7ecX3rXs9dJDF+sSCAhMdvHIUiQ/2yTPIEnINYQJH3
	 jQfOjoaFQAgBHUnGbMabh31tfNV7S19+I6f/JNCYDBV8+Zqaiasp0TOafFGH0Ajy1ivZ0
	 Q+TtuoR1zzLyfXrxhMr4PDqzyUMq120vLRnGXGsj4lT6vW7hAp7OzL9hxR56y03PQLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JLksAt9U;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29A48606A335
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 11:57:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29A48606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JLksAt9U
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f11330e550so10937795ad.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 03:57:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795953445; x=1796558245; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hHHQdtWcmvGChDcw7MjhVWC1t0o+fo2vigSgOm0k1IA=;
        b=JLksAt9UsnnpwQqfDdxGVXyDkCGcmFbq05j018ZhZOqvxsi64hoQ58ynCUylFoa+Rh
         Y1TMJ3I6JpDdrUwHAozVXQiTZbN0W5CihGuS4FYLyl1GglJ8437FsMrp5JtEBn6dbZqg
         p53CdJXGXNzu0Ctont8X1t0FsfFXMJNfeE5vOG4E+UfM7IKjpmWw9/kBRVEOuwxx/UAY
         nBSYEYKGMQO1ZQAyozknTT/qxMqSFTab7jkliGn0VAxtTrvWL+q/u/SR5VsIxh1AJ1/T
         cZIeGkO/RU4gzkTHacbE37HwdUyvhKZkC5JdaERJ4hYDt9QC15PSasvppj56i//wXZjA
         K5sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795953445; x=1796558245;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hHHQdtWcmvGChDcw7MjhVWC1t0o+fo2vigSgOm0k1IA=;
        b=kW9R74+qLvbAZ+xJiP9/MiNiVDt6XCmMYfgIe9uPrBmILnOh0O2jVcoWTGc0xcMwG3
         RbvcAY+PUUBSLEDP578yxSyfNONOMxU+/+/j3qFXR96gNeoIcnHWBRbrsmYMe1ixDS6V
         f+pgZlbwveqN1DG84SC2oKYKNZUR2UTfhIoc2FGZ01T19S6wCcNQXadH9PiEj8ZmTAEU
         ajcPMdFvdinOZIwvIMgd3EbNe6lwOnCtwJO2kL++pVYxJj0XoyPYO5sd0hnk+HMvkFud
         08KehdeBOpKxq3YjZnrfmf4mLKrGzATBsjrapTp9p3r+TaK/yOeeHkaxTe5u+Phtf7Vd
         8Wkw==
X-Gm-Message-State: APuU4Z8jKIxzP9ranBYvqwFn29KLVHdziQEktJt8Kf9MLflduPHCK6P7
	Gez31KJv6J7Sxs8+cAlf9M7NcibLEFoMUrZ5YwK5/X9sTeq+duXALK/sKHYyEw==
X-Gm-Gg: AZFdTZdiqs6wmRehBZNH83Y/9PfsW5Nk0B4rk2eJPJFC/i1WQNxaLH9kzlW2oDr+q0D
	To1/YdEcd9ANdF4frYMkwWQE2rn0XnNfcLVeKfaQSBmT3QQoH939OGFYU2cvmjhU8pNGowEqN2m
	dbSU6e/nEdzx4NgT/msnbF+g4Nabax3qCtS84c+NLOxzxbk4ylGa9OWMhTDIwiDqKtfBq0Rr8fN
	4GIDCf0t6dZMwrhdxgb/mcWEVArtBAxfIvZmYjoRhwIgJa12k4zVz1B8FuTYq6EM/bGVZZLfiqk
	0d+/xN7UkuEJOaFX/8Y4oBAkAixceCtCskv5O3TGhSDZvOwOAODCMm0+PE5l6sNK0BLdQTrgCVs
	a78xppBSF1BBlyjgYEufs/J+1hi1dNJOmlmBfnquBB21HLKfbb5NKCU978rNzfyjPUmvnV3KCxv
	r/zkdjDCubQ3Zo6yKTX9XA6lggZus+FMv4K6RaMLOMdFSVDh5313aowl5ndSptDYRFvrZNcuGl9
	V5WlphrRTcOXIIqNGV5aYpThC5A90YmBV1vqQ5IdzrAp1KMg3R7yhLZLxqxcnNKKrPogBy47R40
	1Qpr///l+UUixVchJ+T7OazKBc5MyoRyv8UlMkydDQVE/1ul0qdxg6Tlsj/R7QVKmTQekPo5qbW
	V
X-Received: by 2002:a17:90b:4ccb:b0:3a0:7261:d58e with SMTP id 98e67ed59e1d1-3b41c8dc8aemr29941255a91.22.1795953445508;
        Sun, 29 Nov 2026 03:57:25 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac1:7680:d30::4d0:13])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d97356sm49233040a91.13.2026.11.29.03.57.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:57:25 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v2 0/5] net: dsa: motorcomm: Reject isolated redirect targets
Date: Sun, 29 Nov 2026 19:55:47 +0800
Message-ID: <20261129115556.1669188-1-mmyangfl@gmail.com>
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

Port isolation takes after REDIR judgment, but software delivers such
frames. Reject such offloading and handle bridge changes.

Although triggered on YT9215S, target to net-next for low severity and
major refactor.

v2:
 - recompute redirect rules on bridge changes
 - reject bridge flags that break redirect rules
v1: https://lore.kernel.org/r/20261127142732.1337041-1-mmyangfl@gmail.com

David Yang (5):
  net: dsa: motorcomm: Remove local cpu_ports_mask
  net: dsa: motorcomm: Cache port isolation masks
  net: dsa: motorcomm: Reject isolated redirect targets
  net: dsa: motorcomm: Recompute redirect rules on bridge changes
  net: dsa: motorcomm: Reject bridge flags that break redirect rules

 drivers/net/dsa/motorcomm/chip.c |  93 +++++++++++++++++++++---
 drivers/net/dsa/motorcomm/chip.h |   5 +-
 drivers/net/dsa/motorcomm/tc.c   | 120 ++++++++++++++++++++++++++++---
 drivers/net/dsa/motorcomm/tc.h   |   8 ++-
 4 files changed, 204 insertions(+), 22 deletions(-)

-- 
2.53.0

