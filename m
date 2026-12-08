Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756174;
	b=MigEiyjCZvTgZw/6F/lG6FVY65XguZOw9PlLwjs6e4pSYlYQl2GnTxb3J+ZEk4B6m+NY
	 Pads8A6tvErqdnM5HSZYYmYrwyZHdzVFmgYWvM1C3BlJqgmd3wJA/WQeBBAs4moKoKPNy
	 Z9demDtG2vlxnIe1QlsT2/5ahvz+kRpcvs+O9Cp7OtUrZDV+NZUt74tq1FzO5/w9IsZp/
	 WImGwxnJ34CmisCkgwW3qqyJ+3ZVQEdlPeLrKtjRWOZYyTDxaSkhzMuEmT05qUdBIQgXq
	 iWhtISeLflovfwES2aUpQGdmR2EZ3oApGdrDP31opmq/hwjZ2bNpjF/oCfccWOa4ucA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4kOJqoKLIDw1l0CNTENSGPEmx8ybPsuKMNpY6FU8Q9M=;
	b=PGMYXIbso2R1HrG0ESrYTXeEivfmW9zFpG9clzpicEgKLaayd10A+pCGbWF6FKAO9/Kx
	 ZckaFAsFwsQzPQtIia9h9cb6z9+G6TPXFqzOgRFQtq14hHUVSqD20xV0DM73TsulhHnWz
	 7nP7qm/726hoU3eYU7NW7dJ5ECjzgBifNZ3q5SQ/XHEV1dche8m1KFbL6qh5OVc4ImCWh
	 +5pI+V5UFf8eEEqhDZTQfPWfOP97lhQl/xxI65bpqu6B1hNTEw+VHeyShhfzvyuSX+kyA
	 SwgLXlpeKohucPvOgcZOIKkrVwZoGJ223vZXz5ljTAX3PL8W57unzcbqTQ//UP8Cuhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AiqKvwjI;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FA52606A32F
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 18:56:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FA52606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AiqKvwjI
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso58602a91.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 10:56:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756173; x=1797360973; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4kOJqoKLIDw1l0CNTENSGPEmx8ybPsuKMNpY6FU8Q9M=;
        b=AiqKvwjICNhN81J2OyrQA5mH4P1Apr0JEtOLrugf42jl4IX7o8lQxpTz50Q3XGSm7c
         OyBsjGB1gRPEu5FU1N4bwfJYR70Ax354SkZqZ/Qikib8TnJiP0rz6zsnxvCyAZzA9/7Q
         +dTI2vkEkz9l3tbFUdgDwf4ystK/CriAW1rQ03dtewIoHTH9Hb+3wxU55T+xo6dSTTek
         7OH+5bPyWgq7kk+E9HbqbaJoUcaqp0J57U+t2SN38u7H0grLSNmcwo9WPI0RCrlb31X4
         JEdWbSnwPSBgcsTHA9rHEXXES5SDsdFr3wvMcpEgftcWeiHpPRqnIoLYeFqHbXHBMLCF
         Zl1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756173; x=1797360973;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4kOJqoKLIDw1l0CNTENSGPEmx8ybPsuKMNpY6FU8Q9M=;
        b=pMStoKGJEhVxErQpf24oFLAv2WEfqPSCuOxvAYpG6UMt5omtA6n2uuA7NwlmgvWgnT
         n2/MLhC5zkC+Cm7Kbb55/znRUR7ElSnJdmjCJpB5/kaygfzejM2uO30cm77PyfB9aksW
         3xGmDwm0f/TQh+gAdDhvad3H+MDvaiOeD1gl5jZ38HLAu2NgAQ54wiUKNLNkDrqOaEJk
         hvhnZzDCIeDeHNXQDP9dUdWbCtJsk7m1V3dFvMnP5ZoBkEbAZqWd2wX+nouzJ1uMrxgg
         qHZ5M9jAg+cGeY5EDomvBAsh+mncuzvuWDW63WOJw2TG8zJ6nNZOsT8VC3d41LyGBP0y
         zuhg==
X-Gm-Message-State: AB4q+uG7B6EJ/E9MnPvQXPfG/p6g5oQHGkUnlbkGS2nfRbSgzc/kzfTo
	yJCbBnxwMOSokBdOx1OHKaRKf3f4KTsfxULA/eVT8VBT/7ohShwcgMGO5c8k2Q==
X-Gm-Gg: AZFdTZdI9EwqWIiJjyWyTQAJAa0HbfAu7jMaH27eCNYLQD8fUP84X9YaSjKUkQHea+e
	Wg+l0cqXueq6BAYkQzK+5hVfkWKIl6JWW2hmSOqkA1CIAQcjxIdfzYHyWlVDcAV3sHJeGHIPTmf
	fZUEujEtdPHaNCNCDE6obvnWpk80V2C+6JcwvBL7aCDRxaHawRwLxWP8Si9RifyWKtCGwMD2UGO
	w4F/nyi5d0Go2VPJWbdDy1eq158PWNfR3c3Na9wfSgGi5du6coB18DiOAEjzT+Z/yJnDjkDgSbI
	PBb3Bpe7L/ADHkz4/5/s0HdQAkqSAR/qDcAc4Vj2rSvwA12Ljjw9rVWsZ9E4QuKvCo08ZgJ3vVk
	nPbRH5UG2ptKw2w90j3a4xfXht271lsunAoWyFfXZlD8FMRN45byiyEU//UiSxG2GNrD8w6MVfb
	mrevvWCLzsylcTv0uyuP+gcsSD6RctgIVzMm5SuUdP4swCxlVU4/kIhEPNQG31tlkMBaPkNERFh
	dD68uL484EsPlGsCLe835CmF0qh2AShGwSIiyPIk58DNs3hoXMo6wpHVVhG/F3BA6JrBt5nFw7y
	sPuJ9ozWuVgwaQPSwzTySv6Ov3w+a7hWqNRNv/iFKoHwUQQHncA7EcWn+A==
X-Received: by 2002:a17:90b:2d84:b0:3aa:f875:3385 with SMTP id 98e67ed59e1d1-3b86f310e12mr485084a91.26.1796756173382;
        Tue, 08 Dec 2026 10:56:13 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:6618:1232::1d0:db])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b87162b3fbsm148991a91.0.2026.12.08.10.56.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:56:13 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Subject: [PATCH net 2/2] net: dsa: unsync attributes on join error path
Date: Wed,  9 Dec 2026 02:54:21 +0800
Message-ID: <20261208185553.621547-3-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208185553.621547-1-mmyangfl@gmail.com>
References: <20261208185553.621547-1-mmyangfl@gmail.com>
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

dsa_port_switchdev_sync_attrs() does not undo its own partial work
when it fails, so a failed join leaves half-programmed attributes
behind. Drivers whose .port_bridge_leave() does not clear all of
these flags itself (e.g. mv88e6xxx) never revert them on the error
path.

Mirror dsa_port_bridge_leave() and unsync the attributes after the
leave broadcast.

Fixes: 5961d6a12c13 ("net: dsa: inherit the actual bridge port flags at join time")
Suggested-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 net/dsa/port.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/dsa/port.c b/net/dsa/port.c
index 98f0abc64ac4..70835578bbbb 100644
--- a/net/dsa/port.c
+++ b/net/dsa/port.c
@@ -535,6 +535,8 @@ int dsa_port_bridge_join(struct dsa_port *dp, struct net_device *br,
 	 */
 	dsa_port_bridge_destroy(dp, br);
 	dsa_broadcast(DSA_NOTIFIER_BRIDGE_LEAVE, &info);
+
+	dsa_port_switchdev_unsync_attrs(dp, info.bridge);
 	return err;
 }
 
-- 
2.53.0

