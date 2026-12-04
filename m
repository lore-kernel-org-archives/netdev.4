Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369715;
	b=G/kgP5/Y7MJS4ImbOzLSIWqF7C1g88a4qefk5/T0L/UL2ce+eNsWVJKsol1COCGb3fiI
	 nQIWojISaaSBvHkYEMACXMvlt6SkjnLEa3UIGSZhDCsn+86L8g2IP3X+KZqT6fGro+2Zt
	 Kuhlub6u2l4fKeZY0v372sMexTexwbxfrbWI4FjSBbOjaTE96OvDSKCb7BPvUxXnw2VX4
	 qRXPUAb+vZ8fpAvkeuxo+2u2IT8CxVTOrMJ9+c4lr7x+ejnhLlaxglNOb6Q+ZVk6APckW
	 E/x/DJw/9P8rY46/ac9eWSjZmU2AK3wfiQ3z1d/2uu4dLy8sHPhF3rbDPGLR/DxXOWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tGzhCeVaoYDGoVHzv5RGD7btn4SxqrzKWKzRDfIjMko=;
	b=xWZaEOp5m5XjGVFu5f2tTXEIG4/exwyFoSgPM2VqsxTcFuPQvEUuhdrQ4bVLa6SlaMJl
	 kJDOIgZozH1RwNdeSgHSE8RbVtr+IKSBzLw+Br6ZtBtB4olXWv7EaE2prgKdovvffZ5zZ
	 7rmJ6Oa4Pr8KK7Pqv6yBICe4F7pWpWsQyAMfnP7vGxFj22q1DGLTQ8aPwPHfdj2MVGxkZ
	 gcZfDLtewYBa4cEFMHv69yvuqQZ9ykvZoq88UBtdRKEnBTtK593cqG+Adsp/jVd4jnU4C
	 DM5oE7hYzoQeE5fj1D8cfdWsXvfnQLs0ZAlnOQzAOdPSFFJO3fIMf7gamZfBNhnwJ+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=AD0ypqCR;
	arc=none smtp.remote-ip=209.85.215.226
Received: from mail-pg1-f226.google.com (mail-pg1-f226.google.com [209.85.215.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C74B606A334
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 07:35:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C74B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=AD0ypqCR
Received: by mail-pg1-f226.google.com with SMTP id 41be03b00d2f7-cdb1199bfd8so373824a12.1
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 23:35:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796369714; x=1796974514; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tGzhCeVaoYDGoVHzv5RGD7btn4SxqrzKWKzRDfIjMko=;
        b=AD0ypqCRIX8jV8uM1Ntr6UYhRE4ESakRgnyFMFYrXGVQx1M03kA/Xk4GLE0dvREA6C
         8etiVVWV6H2t0R5ZVTpKcfXclTtzuhMPhwdt8Xig8zkI+hXl1E6xGYqbD/fUecRZEjw3
         +kP2pw1IM+uSvfh9suWjOdqLXWVKLkks9iSXZRWSS9ogOgho6WojIQcWhFUMtAbf9mDc
         KWYjqPzuB8ONVwsRuJUJkBnEm5yeoRA5DQccVnatGhJx1ECiFllVSIwOjkA6LuyN9EJz
         z4UPbhUiwLCICO5vdBWWUVO47sGZQm5eKVbRkfY9E9oDg/s+z4u6fh20w0K8/uSgqcA+
         g2cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796369714; x=1796974514;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tGzhCeVaoYDGoVHzv5RGD7btn4SxqrzKWKzRDfIjMko=;
        b=yQlpkg6DYcHEx5JpyNnL05TNKP5d2wM9ibYC95suFlHZrwoq4CYuBgXwaDv9jaud+T
         /+g5rJ8sEMKykf0phsggV55wWq3EAgFQ+TYIm9rzJFwJOyr5b1P7p3+55Lbd3iVbMbod
         5mebnXPnW/jqlmTt7zybIAf2AdNq5JIf+xEUAcjrQLPn3Yhpw6uTRcZqq967mlcZqJhr
         r/tlqnjWNmMTu3HtJwzNp9vRR00r6c6OYz4eth+M0xIPtaNS6au/FQ6U1s6rx1zByh7d
         GUr1H+46tyaj13d60UKbgOV0TLLhz67e4AQ0TKxRWdZvrxrpJMDeGG/7x8fZf/nfYXRH
         Lt3w==
X-Forwarded-Encrypted: i=1; AL+hErGL0R6iDvJ3UKObSYvqJ2ZHdJ0snhcEYXkD8HFDJ3WhUjZw6he03ZOcl1GCaVVWdPV+PN6z16s=@vger.kernel.org
X-Gm-Message-State: APuU4Z9rMCQIChMPljoQrpk836GHmXDOMhCukASCxpLZnBa5pfye1wAy
	he26uNcL9woMW6LQsmvvEaetEBJ2WxEowlhoRb+WMU+EG19PLp1717nDOsPhMFXb/QfldGsf36j
	ER0s9eLYJYrRaS4dzf4Vn6edvUlzg+mk/x5RNp8gTTOd+OwwVL3Fu
X-Gm-Gg: AZFdTZcT2giwdMd5Hx+FPy2Lh1bqgfnFGNqmbtlTVKKYVgGYRjY3+gYm6QFdBYKGEA0
	YUDkYGrYm0AN2Ud8nHYD71VHv0XMH0bEWNVUkx5Hx1U6tlT5O/841z4Tgyb/7SvxjMcLfDKv2eg
	bQH79idZ9hgW4nmRp+wuIdt8kOjnpJXoGUb1ZAMwNlSzWMuozP8LoJ4e0b3RJeyfPy+C8Jl5T/R
	vUYMHG8Qqc9A4TxZKnLj5yZKY9mtuBz1GI4fAYWNrblY9aIthuwmoQjJKauh7hHMfg1nQpPHCZ1
	9diXe3M7ItgmrmoidnM/u1k2qgmSjt7SE6G+F01GoRzAtSMfpyXAo2QkbyDbobPMu2tvekeLhd6
	6IdDnNuxyp25mD8a2BROiL7cqKdMz68PvzurWE2f3FZi5HQ==
X-Received: by 2002:a17:90b:4e84:b0:3ac:8897:7ba5 with SMTP id 98e67ed59e1d1-3b5e06a9134mr965962a91.59.1796369713842;
        Thu, 03 Dec 2026 23:35:13 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c7bb9b71sm3381928a91.5.2026.12.03.23.35.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 23:35:13 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: David Ahern <dsahern@kernel.org>
Cc: Stephen Hemminger <stephen@networkplumber.org>,
	netdev@vger.kernel.org
Subject: [PATCH iproute2-next v2 0/9] refuse out-of-range parsed values
Date: Thu,  3 Dec 2026 23:35:06 -0800
Message-ID: <3c88d843-f74b-4982-88c6-2bcf648348e6@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

v1 was a single patch against main. This splits it per review and
retargets iproute2-next; the arpd hunk is dropped, since arpd is gone
there. Each patch refuses one out-of-range value instead of wrapping
it.

v1: https://lore.kernel.org/netdev/690d7a60-d4d8-473e-84a2-31bfbd74ec01@mid.andrii.net/
---
An AI coding assistant was used; I reviewed and tested the result.

Each commit builds warning-free; the v1 examples plus two
percent cases rerun on next/main with the same before/after.

Andrii Tereshchenko (9):
  lib: check time, rate and size after the unit is applied
  lib: range-check get_time_rtt after scaling
  ip: refuse overflowing rtt and rttvar
  ip: fix the encaplimit check
  tc: tbf: refuse a limit that does not fit
  tc: sfb: refuse malformed probabilities
  tc: refuse malformed percentages
  tc: hfsc: fix overflow and divide-by-zero in umax scaling
  tc: refuse an out-of-range classid

 ip/ip6tunnel.c   |  2 +-
 ip/iproute.c     |  7 +++++--
 ip/link_ip6tnl.c |  2 +-
 lib/utils.c      | 39 +++++++++++++++------------------------
 lib/utils_math.c | 46 ++++++++++++++++++----------------------------
 tc/q_hfsc.c      |  7 ++++++-
 tc/q_sfb.c       |  6 +++++-
 tc/q_tbf.c       |  5 +++++
 tc/tc_util.c     | 17 ++++++++++++++---
 9 files changed, 70 insertions(+), 61 deletions(-)

base-commit: 06b62d179bbb5b62cba965dcda48a613dbc59416
-- 
2.53.0

