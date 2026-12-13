Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797155111;
	b=dhZgKsS6PSSFZOGW2DlgTSM5A7pWiU4IZ3dcalb84Fhdb7RUj6+yR8RvvTpTYNDSVhKy
	 uImyrGryv75PHeg9GGchscXg3BTeeln4XeGMZ65f6U/zhV0dovPnZREa+jS3q2poUnxtz
	 bPdgUw44wqVIlGfe1OgR9CNCoffZ7hQ1JHftX8zj4kBYCXFFzJRMDaA5PKmaubNT34n5w
	 SyoT1j2KDxYs9TMXm1jlXPPUwawwibOxYpUdH0i/7kHQyIEGFBh7QIKbjnRxYLTbrWhTZ
	 olIZs4juM4Frlw8q6/1B5dUmN2EMCO04uACD5rX0KIpANkCGOWY7svzXK2XFpUpU95g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=UNtPCFCPf7TmnyF5bMOegIuhyEzWhcN8O/hN0CO6wB8=;
	b=OpSwEdl5FYseTKpPywOSW7e2ndA0qk55Lo/Oc5R3bfn3P1YhcKdbiLfXEtwNHjSCDiVU
	 XrCpD7eock3wBok0FKdHEpPXUe42ZaA2gw6LrGY/tVBml9EdfTcMpMFksscJXNsmbI0Fb
	 P1YKHELoPQvlrC+KngS/EEgyQn98Oo39meVFEC7JNkHpxmsv6kJ1LBnTpS4/Qhk2/3J0D
	 x5aILpTWPdb0j70MSLAnNzwucYME+LR9/0PPUO24UtWeZ7DLaaxlMnl0eK7Q0T/RzDXGW
	 WxnMooGPgCiqNrKSgsKKdIhLEk/eMGC3k3J/Ij44vmQ1MH23auPbTJSFqJ+DF7fwGNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yTEV3kaw;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CB1A606A32C
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 09:45:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CB1A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yTEV3kaw
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cded3aee68bso999093a12.0
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 01:45:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797155111; x=1797759911; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UNtPCFCPf7TmnyF5bMOegIuhyEzWhcN8O/hN0CO6wB8=;
        b=yTEV3kawzRe22yioSzW+PyP1LHBpDIYmJMcwbV1CkX17t1j2r5ZWSf9KAtt1Kihq+8
         z5gCzckbevWTuFxGxDvRAtvTJjgw58z3+ALQCCzJXi9xf7zytK6OGRi/Qc1+OWF6WDoz
         0EpdY6vPDG87uARVTdaC+3L3nwCZe9EBL0lmd/uPJHsl/O6NQh6SzXIYgtp13leVq5MM
         ccMmIdsAHhBiWlmmPUmsF79wlGYNfJws7XSaypXSVAaz/OrqKlzrmTWMbK0OELsSkwTt
         E2fQtMneW6LMFo9Z/6W67SS932SP/nvBKaiXoGDfMuzvllrfWJdeGX7y4fd+WJ7hBQlv
         WKrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797155111; x=1797759911;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UNtPCFCPf7TmnyF5bMOegIuhyEzWhcN8O/hN0CO6wB8=;
        b=D/vqY17vfzH6XkU9iXF0Wc8TOG6ES5j30v46ZfgRT3q3SXhWlUFujOcOL2v7cbq2Bh
         zz1a6tjq+Z5bklVNqi6KRU4xplsNNaTCUIVHVOhEjussz3CcOgickeXAkOwX7oOrRkXo
         5tQ2yUUMy3zGWIkV4Gfb93jq5Li5+pYc6qv6vgpnuDHa9bFM3PPmsk8YUiv1GL031dK/
         NR+gJJEtI2EaTo6ilhuviuYqFGv0TGaYMGXanafsbioR/1WPwhoIc4E2G+Lpmj1G4YLz
         KRNlVSoPLQODpDHk2v1/TJL8rQBHeeAQqkPVYDsgY6sNt2kiPUWeHIa/mAbo4sy270tc
         uoSw==
X-Gm-Message-State: AB4q+uGbifPWhynJbux0vZdydNoofjC6Jn6H68qqvO7DL4HE6vABN6/H
	rx4ZWIDsEp4K57F5LqcDiWbtw3r223oqOncPwRu3DCB6xhXC0knW2x49VgJFBg==
X-Gm-Gg: AZFdTZc3usQ4mQTehbut/jz8woXUaEkrSVnsmodXEt64PvcZCgybBkPyscL8yzT1mA+
	eZP5R5Bcb2g7R9yOJ9J9urea4WJ7bIRBFB3OstngVG85qjWH3vuQ6DPG0aDILvwaQz0et9fcbRh
	3bJLw3GbuvX4ZqBpoVyK2PulLDsPwk4x4DFj8mnP4kY0Z3D7fnxw/vl9KeUsQxtEs8VuEvGzn/R
	BG7IkZtPZ6aKpF08Gy30zFZVFfZSIKb4H/7kC53H9yzzXrD5hCf8KUFRwpc8narM+kbuHDJKRht
	K2Y7U7jCc2vHzhkT11gxirewoM/hpkN2l+Ze5Fqww2lMICGATZUleIFwT4cIycqQkznYdqlkpn0
	qJiWBm32iRwBXfqvDOUKgp1nOnKuGLIJ44EnBbMGOytBADUAWHE0JLLCuwCc5n9ETcj3oWuk+D0
	paAkxYR0uZ/g4NYjLMr03eETpicm5N5imjKLd7e/69eHU1KBAd7EwJru0ocW/0UPN/6usubG6B/
	t3MCybujOBiNn5yyB1a4j/eeW8VD2HHFhqVFeTzzqeO09oeIDKhILVnfwmxE7gcJyjPu2ytU5im
	EbBrRD7TcL0ayiz0v8nbsUCkl1P3K6pV3XIIlALZNkDKoF+X10KObNfXMeyvcYwssklr1frrsMh
	xYg==
X-Received: by 2002:a17:90b:4a08:b0:3b5:32db:130 with SMTP id 98e67ed59e1d1-3b8dd738c9bmr2397033a91.13.1797155110562;
        Sun, 13 Dec 2026 01:45:10 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf488d69sm11482150a91.6.2026.12.13.01.45.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 01:45:10 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v8 0/6] net: dsa: motorcomm: Reject isolated redirect targets
Date: Sun, 13 Dec 2026 17:44:33 +0800
Message-ID: <20261213094446.1963274-1-mmyangfl@gmail.com>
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

Although triggered on YT9215S, target to net-next for low severity but
major refactor.

v8:
 - fix lag-related isolation
v7: https://lore.kernel.org/r/20261211213729.1433287-1-mmyangfl@gmail.com
 - drop rule reloading which depends on dsa core fixes
v6: https://lore.kernel.org/r/20261207022358.37700-1-mmyangfl@gmail.com
 - fix build warning
v5: https://lore.kernel.org/r/20261206022040.4020726-1-mmyangfl@gmail.com
 - reject bridge join that break redirect rules
 - ensure no frames are dropped during isolation update
v4: https://lore.kernel.org/r/20261204101300.3680838-1-mmyangfl@gmail.com
 - do not block hairpins on standalone ports
 - derive port isolation masks on the fly
v3: https://lore.kernel.org/r/20261201081459.2104904-1-mmyangfl@gmail.com
 - compute the isolation masks in pre_bridge_flags
 - fix code type
v2: https://lore.kernel.org/r/20261129115556.1669188-1-mmyangfl@gmail.com
 - recompute redirect rules on bridge changes
 - reject bridge flags that break redirect rules
v1: https://lore.kernel.org/r/20261127142732.1337041-1-mmyangfl@gmail.com

David Yang (6):
  net: dsa: motorcomm: Remove local cpu_ports_mask
  net: dsa: motorcomm: Treat the whole LAG as a hairpin unit
  net: dsa: motorcomm: Do not block hairpins on standalone ports
  net: dsa: motorcomm: Derive port isolation masks on the fly
  net: dsa: motorcomm: Reject isolated redirect targets
  net: dsa: motorcomm: Reject bridge changes that break redirect rules

 drivers/net/dsa/motorcomm/chip.c | 283 ++++++++++++++++++++++++-------
 drivers/net/dsa/motorcomm/chip.h |   9 +-
 drivers/net/dsa/motorcomm/tc.c   |  70 ++++++--
 drivers/net/dsa/motorcomm/tc.h   |   6 +-
 4 files changed, 289 insertions(+), 79 deletions(-)

-- 
2.53.0

