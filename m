Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798239063;
	b=1c+yJOOd6yuQ5LMQ4eeX5K6t28538EWD9sHfVSZfbbSE13sLpLsxWelHyQ9HalMeFFUb
	 5sWArNKndQXyX6oCo8Y6PiM5K3f3j46FgIa16j2Lp+xkf8tpdR8X4eJiL6m+9A9DdHje8
	 tCWirgyw2wA9dE9Wt/sZTraH2IBfgOTTBLwvoMN6j4TrgDEwonO9Bqsh6LCg1WoJBuZyy
	 1qUw8W62fjFsczLZS4a9zg4Gz/K6APJRYQsWVIQUJHQNcuOfJPJyQckZKMf/VeKNwT/79
	 qTfAc6tU0vOEuFFyUw8l1vkKujyi0/WLYxM3kOwH3s4g3MxdCTHbGpVvyE/8vIIcYRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798239063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c4tqXqyN5ZGzIABFdppf9hMRsB3kknhS/G2C6A/CJT4=;
	b=wYjQKrs79gvQe7iWwjQYWQcMILi03clEuZigRXoeHTHl3soxYCr5jkqw1bTqcuxu0Pg6
	 0Yz3MNL+uffS5yj/GwI1o0VopQ1GcaE/nrZj6FKq3dEGStLj9QnjL6TQBvnokJ+BayrpP
	 pFLhzp6hh5gLOPlXNRsUE31tRCV3cbePY4bFumMqzXid30L35pzWbYULNHV181BdAnl+A
	 cRiG2j2J+MJ/2b8GCJ/9HykDRi4dxPC779Y1QXtwhCB9O5OGv/pMSeiRul1uOx1avHqp/
	 k/kU09+6ejufnDq0zyarucM5+HjxHl76FhmQc9i7Gidz9Ty+yzmXR7cHGvUDYu1Jdpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GBJQ9cXT;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1451A606A321
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 22:51:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1451A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GBJQ9cXT
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8f156ce1844so2095555b3a.1
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 14:51:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798239062; x=1798843862; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c4tqXqyN5ZGzIABFdppf9hMRsB3kknhS/G2C6A/CJT4=;
        b=GBJQ9cXT/FA2FjSBhsnzvYSheYDMAy7PvgOPT2F3CpX+pm/mTJDUnNBogU01xr61TX
         LsgtmNZm+fE4EVx0bcKg/u0JaIgwOZjGQXlcO42xDZfchwtafA3fr169mynS/9Qv+ZgD
         VPCSAbj1lbFzkOdr5yalt55cqSBQRZPaGOoSwGjAnlawOU3Sm7oPx34zYP4vRd6upSx4
         mvAWS1P367F78DXQ5Q5il7S85MJiMVJNo9NNcHcDi/djsobNyOY5vkGcBdGcT/XyO1Tu
         LwXVnZhbIwXK+t0LIyOrqUwOLFROROIP01/1s5iwSpjriL+aD8BsjwXgLnM4X8irMeu8
         vuDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798239062; x=1798843862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c4tqXqyN5ZGzIABFdppf9hMRsB3kknhS/G2C6A/CJT4=;
        b=gIJVDL4qOi0OROHZifsvXdJJafGcfsRsaORmpkv93KhdA6U8Mr2QhXAX5y314ItBdS
         Y1bQVtiEFwMgbLoSTQgkEcXy5DgCNEFuhN6qi0GCZPC4GJPaJPE2Jhg6wq6GW670dwSF
         yze0lbi70epyocQXaGkezLhJfDKRkE1dv8+J9tJa7C2l+Bca2lClUyf+heWgmqmW747h
         zdozCGKD2/o4x4/T653MGcqS0DBbHOlDJCsMLCu/nvexGLtw08xyrGt+veRRsdo84wml
         fhEA6Ru3trAZKdk4dnzYDA6scns7tlpVwETSxyR3+1OSqDulmMhSHZNBH8RMZatoSgN1
         bo6w==
X-Gm-Message-State: AB4q+uH+AjbxcvC70aFHmz7B52jldynky4Au5fLl+OWBGHJpHs7KAlPy
	gguNeKop/J3A7Fh6MoXQgvXrobHG+0JaVwnAb0rgTzdT3KOLsL6C0C+t
X-Gm-Gg: AZFdTZdfv46CkZ3HfMhzzvu4btqQQ0476Ne62L/FXhIfW/ysyRHKttWaviITqes9Y+7
	T5m44dF3VtWyLzL8Js2QZCqJWVsYDstbg3TDj952id2fJ7ny0hKSDk2Ob6UjjsKkVxYxNKSWfHQ
	4BIM5+bk2c2JqsbAjQ9SVfZ1QDO6MwdQTTA0AmLR6ibCUV83rdfDQ2KJlgbagBRtIQl4XDhoiJx
	wUvpYbR19ptqCbi6KUHN2nGcWa807vx6cF/AR6Uura3iIoGkdptrl9ygqd7zjJTlwFz16HNzsRD
	8OaGgQyxck9qrLVCL8saGHd3fjtzsn5UHg6WINinUkKh7Kcdpzg72GI77eoBGRo7VwFE+I/7Fi8
	VzdgDyvCO7YPjSvyLcqi1HlzbH5SoX+LsUlKXwIlU5zPZUJS9k6d0vpuO9SlpMwvYvQIgavUmq9
	+LgwOJgkw+jcaktxtYnLo3zVInLav7kR8xaxs2x1BDvMpheNhC+ZKZicNTJck5DlogxT/kt2NWU
	tKShaCVT6G7+WTIO7ZNcC9NpjHRsjs5bx6xYXE4AMgEJHyDpXDyYshn9CTXN4YKBX9jdRI89EtN
	y/oN0pBQ/hiyCUkNqI+4p7UOAkgJqodEIhgFl4n4eh8sW1t9NhxteAwIkTF4xeOkhkL+Gua0xyR
	7wFHrYLAwhS+5VFYCAc6PLqs8jT29CuDztQkBVvZHkt/iclacYGVonEWdbkiqrWCCG9tfq+Dbu7
	JyromKPJwuX02x6FlmQuKJEn1JF+VcMQGylkhM/xgpCLJZZaw6f3XZjENrh7FooBPo1+mK1iEof
	c/Pzcqe
X-Received: by 2002:a17:90b:4a12:b0:3b9:c274:1912 with SMTP id 98e67ed59e1d1-3bbbb0e8a28mr9538193a91.16.1798239062441;
        Fri, 25 Dec 2026 14:51:02 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd376a0c2sm18517192a91.13.2026.12.25.14.51.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 14:51:02 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Vivien Didelot <vivien.didelot@gmail.com>,
	Tobias Waldekranz <tobias@waldekranz.com>
Cc: netdev@vger.kernel.org
Subject: [PATCH net 3/3] net: dsa: mv88e6xxx: clear the trunk flag when loading a static address
Date: Fri, 25 Dec 2026 14:50:30 -0800
Message-ID: <20261225225030.435296-4-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225225030.435296-1-rosenp@gmail.com>
References: <20261225225030.435296-1-rosenp@gmail.com>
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

mv88e6xxx_port_db_load_purge() starts from the ATU entry that is already
there for the address. If that was learned on a LAG, its trunk flag is
set and its port vector holds the trunk ID. Loading a static unicast
address on a port that is not in a LAG, such as with "bridge fdb
replace", overrides the port vector but keeps the flag, so the switch
takes the new port vector for a trunk ID and sends frames for the
address to the wrong ports.

Clear the flag along with overriding the port vector.

Found by code inspection, and reproduced on a Linksys WRT3200ACM
(88E6352) running 6.18 with this driver change backported. A bridge has
bond0, a balance-xor bond with lan1 as its only port, and wan as ports.
An address is learned on bond0, and then moved with:

  bridge fdb replace 02:00:00:00:00:77 dev wan master static

Of 20 frames sent to it from lan1, none leave wan without this change,
and all 20 do with it. All 20 also do without it for an address that was
not learned on the LAG before.

Fixes: 57e661aae6a8 ("net: dsa: mv88e6xxx: Link aggregation support")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/dsa/mv88e6xxx/chip.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/dsa/mv88e6xxx/chip.c b/drivers/net/dsa/mv88e6xxx/chip.c
index 2a6ada147c80..1848ed4a4f9e 100644
--- a/drivers/net/dsa/mv88e6xxx/chip.c
+++ b/drivers/net/dsa/mv88e6xxx/chip.c
@@ -2307,10 +2307,12 @@ static int mv88e6xxx_port_db_load_purge(struct mv88e6xxx_chip *chip, int port,
 		if (!entry.portvec)
 			entry.state = 0;
 	} else {
-		if (state == MV88E6XXX_G1_ATU_DATA_STATE_UC_STATIC)
+		if (state == MV88E6XXX_G1_ATU_DATA_STATE_UC_STATIC) {
 			entry.portvec = BIT(port);
-		else
+			entry.trunk = false;
+		} else {
 			entry.portvec |= BIT(port);
+		}
 
 		entry.state = state;
 	}
-- 
2.98.0

