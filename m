Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117470;
	b=HsGV8+3pGCDGd8AGSP2b8TlzU/h+q3Pqsd0zqNLUvnRVE5D+3LAw4eFlcy9A690V/IjQ
	 3sOaUHvGQ/vc3jOnjhOwmGS4FtxXiYa5CsKrApAMu/EAqeLpuR3FNPiNU2YeCBZOt4o6w
	 m85xxCBOdl0UiVmOS7MZDwklDzQDHpG6M9ztI+wrM41Wa7702hiQ3AevzMf6T0wRBGuIt
	 eXHpaQQZ2r0llPr/ZIYO79Rh1lrZ6+72ZEgIP95acqSiLq+WgjxVLvJ0Rl9ZcWpRx80wt
	 L5Bxpw9ve7Uv9zch3F8TpT3nSdnuZtHlZQmr2QcNWA+wirnMlYve3HfiSfF6PR2hd5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Zs0ANDgit/zpV6ez3RKSSYWWgwehb7dbuwgU7GcAigw=;
	b=PrcfJARvxbVV3YBeR6Yq4PAUdgFrf9bsl+FD6nr/zxPZ7QCPxeJNQqF3ocoMQfONmWuq
	 BlD58jvo0KXMHL+mHzGgSfXbH9Q4oonx7dcV7q8w1SAesHxrlvcdpULkSq3Bc4G2JKRqq
	 utKqusQftX18sgvPUUo6kOt03G/MnCwFe7SCMifYnf1iL6U20/X7Teho7Yjtw4UmvmTNe
	 RP4/uV3ov2TeE5dCoNf4uOgn6EgS1YDqL7qQPGso6Z5mJn3zodypUchoKmVGV6wyj7wzE
	 ssTwl8XEer0LSv2mpGhanp+xUaTbBx5r57ArM/297VGixzPMsvkid6zXEMRLJreWQrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ClL9e10w;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE88A606A32C
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 23:17:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE88A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ClL9e10w
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so1349648a91.3
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 15:17:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797117469; x=1797722269; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zs0ANDgit/zpV6ez3RKSSYWWgwehb7dbuwgU7GcAigw=;
        b=ClL9e10wLvegnodkutifXlsV5l22ncdEvLodZ0vctCUVryrkKIv6KDsoYQ3gUbuFdv
         ejD0ONxCFachXu8kEUfhxBxts8TGjxBaRORkWUC3MF/eULc48BxrecYCqKjEwp1/oDvI
         VokwBEaXE7j9iG4UqlX0oGhovNFxUnVggClSmI8yOEWEq/cJRda99ZHcCZz7sKVLtO8+
         gWSaLGCSOcduo4vkF+SNlUdZj0IOGCUxO3RI4nic6i+SX1RKjy7ZQ3sEYVshKeConqym
         4tC3z/UwijHWiP21WYBJf0db5Ce4Wp6plJLN6ReGTk+iChrCm5duY5UwcWV2VO/s4U7t
         woyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117469; x=1797722269;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zs0ANDgit/zpV6ez3RKSSYWWgwehb7dbuwgU7GcAigw=;
        b=RsquXwKGqPDKhkgbeVrCj+oRdc5KXoyzYLq/hnyFBm/WSOZ6XPDG3uD42CfJqpDsNZ
         iFk0GzYR5mBO/rdLmMTIIDraPqLNaQdACHQRfuBUbChfUJN67m/JOVmSOlQB3mY2EtuM
         UwWA6z/E3LP1sPCzHOUXe/PtPQJP5j1brzlFuYjnRpVezm28GLso3gWI4h5AeWokY5oM
         iJlqS5SDfPamA6a2ggIZdczBd6CR4qrQiafV9GwKATxfeczXllm5LA9V3j09VqecO2on
         H2xXuXwjq/WVHF7q3ZnfclkDIH369ReiTZ7AbYnWTvhyTLoqOgakgxdXmMUJFahHJwIO
         jAHQ==
X-Gm-Message-State: AB4q+uHERcSgBtm1g5eGuChoQtBOOQifpqMM6AIFYVCA0FVZYdvpBxxl
	SuCFi7eRR7KVvsXECPQnd8ljn5egIDimrbuwLIIVgYOD0scjqiW9OEKBNMAa3w==
X-Gm-Gg: AZFdTZfZ6qywB/LR7tfGwA8MWaXXdBibxoChpyc6n62sH/wbQbesGpr8dp5C1al81YZ
	dnyfVYFHtyfQ84ZK0wom0OEWzzHc1UlnQvu8v8UKN8l3FmWXsPb0st3FW8/xd1WmxMOFCchFYFR
	Yvov6mHz3BqdS9uDk00TFOBr5PbeUwdLVi1xfTqGlyJ6ozDSo2eHthp3bPqknumOE3OuL0jucmU
	BO60xoiyesaA9hFNzwKaqzxDi5ScdlMPOKVHeo5ta76xZImPkJ/N38e7Jvgfol4QKLGYaLJEKdx
	LGycnjqRD/a9uxS8VFQ4OVFEHie19O2hVjm/Lkef3nWTTQclCqYOedgTetiZs9xPOm2XaL9R6sC
	Ofy155z3SWXe40bkYKlcmc7h6NOayWh2XWj4hdld8ziA4LHbLi+E08i/lYIeNGkF1AdKhiCS8Bp
	ob+X1lz0I3EqU/ykrBburBlmkBK4tz1bX7yK7s971XUzCirLRzlDY8Y3w8XjN30YIvSseJaWN+e
	vM16hM/BCldajY90a4xRWtv2qAK/JTmh+y8Z9uXBNnFqadQaOU9jYtGK3BXA/GD4v4WgL6Fs5p5
	z7oK98sYsU1zyErM7I4PXyCYn+uQJks4JmMlrmenZYlHgvZ6hc8zeNVe
X-Received: by 2002:a17:90a:c884:b0:3b3:adea:4b04 with SMTP id 98e67ed59e1d1-3b8e9ff56b3mr1377666a91.36.1797117468974;
        Sat, 12 Dec 2026 15:17:48 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bea50206sm9833385a91.0.2026.12.12.15.17.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:17:48 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v9 0/2] net: dsa: motorcomm: Add limited ACL flow statistics support
Date: Sun, 13 Dec 2026 07:17:36 +0800
Message-ID: <20261212231742.1908001-1-mmyangfl@gmail.com>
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

v9:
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
 drivers/net/dsa/motorcomm/tc.c   | 202 ++++++++++++++++++++++++++++---
 drivers/net/dsa/motorcomm/tc.h   |  17 ++-
 4 files changed, 209 insertions(+), 15 deletions(-)

-- 
2.53.0

