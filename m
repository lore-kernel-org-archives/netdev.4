Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025068;
	b=nv6OBmOezdI/mu1hjb0dHihtWjhTqXX7XwwJKEy6qaVtkCNIPFhX5rpcP4i9jcgzzlEH
	 Nb8TpPiuutOi8gGy09YtQBOI6ZoE8/hI6k8LDmgfAvcrOV+BEB9LxrfgtivX6Y7DR4iut
	 e8MqqbeFRnaXGFiOrhcV9KUGmuCfv8nh9rFu8QeM65oueP/RZDzXonQwMLHTzID8KXSuw
	 P7EbMIzXiPDDop8lHMLrzLbX9rR3RiNt5l/kR3HtWjrZGP5Fv34ml5GY4QciFyKjEjQGy
	 u1tisbyr+e+w2bRMFDe34Pg4oRQrqHYWFQVKWPYe5jmHGh63l/e+yt0FjAZ3Qn8GBAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vTptDGpb1rE+HZyOeaZH9L1RLzRuXhecgKAOfrIQ/dE=;
	b=qe7o8HNw1vWkdLUQOv6M2nyl7bb968WZbVdrtOpISfcw4QUMuNJ8lYgFWR8mtGgQCxWh
	 xG6hBSgnx9ke3vVtFXc6fXJyZcu6KRVeeiRPvS0uD8MfyRi5hWrfX9/3Wsi0nKNAkkNkf
	 k4cqY8kIHc49Xm5TH5F3c1FnTLjQ90t60ApD9Y6Q8ANgZvrLHW8lr1QGOeW4Na3cw9Gv3
	 6m/ACNeqS24jJRVF5H/xzqNreAimx4FNl80qREqW3QxQ3SbXK2uNmvPNFbeSydM/35zv6
	 rkCFZHPvlpei2YambpwwrhM6DKnPbY8/JhKg/wPF3Im2oGVJNF/KXlgx97HfXSI0Mdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HNbcs7sP;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C719606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 21:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C719606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HNbcs7sP
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cded697ba49so620175a12.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 13:37:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797025067; x=1797629867; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vTptDGpb1rE+HZyOeaZH9L1RLzRuXhecgKAOfrIQ/dE=;
        b=HNbcs7sPMayi9nPYFfcdpfMLIYSvu72R9BOFFXq/TSF9agI8+CqxyY7Tp229n1erWw
         06dnV+lMm85EC10p8ZOock4h5+iGYYONyMraKaZ8unbom+HPWaUe/ohksulSqaFSui1/
         KABf0EYHQAJGbjFK9JTB0njLjcpcxXyKado8HpZhqkMQtY3LwHhBC0zrGS9d6yR5b285
         +yP5SwT+BuAPiG+iyS2L398A5253Wc7I9gTkAYo0jZrWAGniIHvn2PN3LZDDufiBuys/
         qjmUjERfWenOxCTr8LBKIwdHjuF8rSzSz74OMqf9RElFRmkMDv7FpNoYsZIrCrqUYOsC
         wFgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797025067; x=1797629867;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vTptDGpb1rE+HZyOeaZH9L1RLzRuXhecgKAOfrIQ/dE=;
        b=WCddbro5gVu6IHVdAWnOle91GWRhBEpsOYzhxEOlo9eaLd5wLHeTw0Yq/0/1B5l7LG
         RaOdCH1aAgnNy4aftEY3s4D79Z9femdsiBLYhA7TIlpVKvOUoskwdZNeNs7bOQj+1H75
         2z/QkVg5eNaBn6mp5EkIl4AKJLTRCFftJvjvKpEpi3jWZyXku3gLh+6nirJKjfkb1tKl
         9WDTofvRLzppFTwT30lzl8g2/kABvQmOMLaCfGAqOQhSkKBhzWJ5DuW3vuEaGkrp6/Uk
         wIaoj9haNYErIAP/aXIktT8FexgyRc1GaoAa2UTTrCodBGu6zar92JEvowpmoJW/cIRE
         /+IQ==
X-Gm-Message-State: AB4q+uHDoTLHI/n0jT+3k2s7mJaA/A8emP+qFXk17YBEA/2fz0QcCM4M
	YW/kpvG9+ul3kGZIRQNyxzR3pDp+7TQFzmsRiY3a7JN0optyrWwSPgkyd1G3qA==
X-Gm-Gg: AZFdTZcy6MGko9vA67MTlL0KnzC6YjXRlJY7zaVrcxJdjP6k7zc1GhEIhGu38CuFgkx
	2NEMOxPwkSqkd+BbB4iBG+VsVlZW/wvpe7xJOwFay4go5aVg/chkwm/E8RTVJp3sUDNPn3KaVXE
	CFcZ22SPSaaPQRnAfGL11X4klBInmpGei+st51G1AnATPqlljm9n5L+DDpoyw0zCMNluaJvs6tF
	lZR481LXCGTRw9kWhcwJVULrQ3IQAdeIJqNpB0MX/TsZgMC53CbYlhgP//UkZ/xW+lIMEXrhKzg
	OxWE1cnOIPUimP8febkCYOhveMqdX70XbdObqLczdIDFlk0Oe9FFrVJd++re/+eP4cSh5RdHxP3
	UUiYjTfdikWYuOR3E4Jzy3BR1mahsbv8XXR5MHJf4bTzvOBEzyUknbgx6Kq1zW/E9BuxVlnzPvO
	n3IkvLfItsSskmqnoTA0ThuXeiEfWhEtbd7U1YMtEGnq9pIzgUFWcfqwle51Gd6uELhIkDODvNR
	+ZFD0m4GY7c8zp4OrFnf3AukX6AQSusL39tMurbP3L0FPpegxmqgLObk3eQ369if4Xpg0IRn7OP
	GC6+0o5d/qq8j8zBrwZFYe+nz2WY89uodCXSF3wHC2WkZA78/lboEXnj
X-Received: by 2002:a17:90a:c88c:b0:3ab:1b1c:8a70 with SMTP id 98e67ed59e1d1-3b8ba824afemr3223869a91.38.1797025066932;
        Fri, 11 Dec 2026 13:37:46 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0c5c0bsm5346969a91.16.2026.12.11.13.37.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:37:46 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v7 0/6] net: dsa: motorcomm: Reject isolated redirect targets
Date: Sat, 12 Dec 2026 05:37:18 +0800
Message-ID: <20261211213729.1433287-1-mmyangfl@gmail.com>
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

v7:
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
  net: dsa: motorcomm: Do not block hairpins on standalone ports
  net: dsa: motorcomm: Derive port isolation masks on the fly
  net: dsa: motorcomm: Reject isolated redirect targets
  net: dsa: motorcomm: Treat the whole LAG as a hairpin unit
  net: dsa: motorcomm: Reject bridge changes that break redirect rules

 drivers/net/dsa/motorcomm/chip.c | 273 ++++++++++++++++++++++++-------
 drivers/net/dsa/motorcomm/chip.h |   9 +-
 drivers/net/dsa/motorcomm/tc.c   |  70 ++++++--
 drivers/net/dsa/motorcomm/tc.h   |   6 +-
 4 files changed, 280 insertions(+), 78 deletions(-)

-- 
2.53.0

