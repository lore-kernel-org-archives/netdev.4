Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429025;
	b=PV+JKadmE5ZYYf5Mc6wTz17nwQQYPRY/Slp+14H9mDfI5kkJPeVYMO1kqSRXUPgkD6g4
	 qGvHduLP1P+W2ET+RjhRbLYiVbyaSlvzn8INy70GBanG2yANc3oH4vdi43Roki4qIpzPD
	 j5zMjdg83HInRrsEEZvxlK6zJyjKgowUx3g9ClyiUmSkKTbzrHywZUYeh5bXjIQjIpv5l
	 O9/askwTctM9+cW04K2Wc9MUC2TFa2ywILebGE6eZtJZ3sZptrbtv9rRcqd8k2/iygwtT
	 myXnJ1mIFHrLS7xijprx1E6L9Gye1oShatseS0V0gAld9PNX9Z4oZCUZ2nDtJkVn81Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=byAQlsupzlBLEzx6E5+PZpo67y83KE0yDTfS6e11GWI=;
	b=nQ1G9Ew5JVbbeIzWOEeqh/ulED5+/KbCkgIJRbceAHEzYO+ZQuLtSGIZdwSap631DPuG
	 OYM8MfRjJbgduA1ThR6csKCMKPqjV/Y+iUnslAGxozOtxDniMECauWNKMdkwNxuR2c0IB
	 Th1KsD+00krlRuW+oCj1yImYUDZhG/gjz/uvjxHP+Tl5Z8MHwi7ENNDlklc3zxJ2ieshg
	 p02YTn2bEqaf/OEkeRxQ+DmCU2VxHucVAhg5nDaukq1o6Q5h9xKhNnBhi0Aem/b7Ipf39
	 0pmwBeWdmqkI4B3EilW/DWHGE4OsnPV2nZdXSqyCjmRW/2XSo1LjvihOcFlk6F/HdUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8VWbSKS;
	arc=none smtp.remote-ip=74.125.229.2
Received: from mail-dy2-f2.google.com (mail-dy2-f2.google.com [74.125.229.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA93606A321
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:50:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EA93606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8VWbSKS
Received: by mail-dy2-f2.google.com with SMTP id 5a478bee46e88-327b1d5824fso818538eec.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 05:50:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429024; x=1798033824; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=byAQlsupzlBLEzx6E5+PZpo67y83KE0yDTfS6e11GWI=;
        b=p8VWbSKSlOHcJbEgBCZpA+0hUN3EZ6t/Hr4xlG44TloCEvYaVoJxSStfObi7UVrsFj
         jv87tye03yjbTgNR0sqFDZvEqyFfsFma+xxtw0MUvb1XCdezuLCkSSiU3+WPKq+/FJ/l
         MN5a4BNZOtHiYg35EOt8UfY21bts987csYnwsWmRV+O0FfmfDkL4e9alNrw7ZOkAwKQ4
         fcYn2pAp0aFzytvZnbaIe6RXsEfx4btVybaA/DEhqh6nJqCFrH1WvYgD48GYuWd9QlmH
         9w2jJwIA+pTyZXtP5ktC5UoZzkW4yF8tIw6bXKycOvkgpcga69y+YazP+0vQpZmACYH3
         H/lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429024; x=1798033824;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=byAQlsupzlBLEzx6E5+PZpo67y83KE0yDTfS6e11GWI=;
        b=xqkY8GgcqRACpRRuMAr/BMyyukVPtP+rDCZMqXwfHxMnv13CGVuroDq16COQ1vC3uV
         Kc4jMlNvODOWDQOpV5HuuqCATNhT9HUr/+zVwSCTRrYxdj+8fhNa2hn6XgBdYBuJPuDi
         N3IQpdzMGdNnzNeCttOEfi25A6xSQiR2g7yqPBc6Q9mvBQJubrb5Eaej/bjHwMjEOQ1N
         KhfsoW+5LU2D6v1VknZQUCj4zrHk12xbUFpsmwY3NimMu/HouoCnxLa9VaBJ3SnopH1c
         T0MKEvnxZ7JhEgz1MUCo0CwcKuHqe3psq/Se5i05FI1xGK9oGdBDLiLmmb0KwSip0UO2
         XM9Q==
X-Gm-Message-State: AB4q+uHGXnqUdg2+G9S9Meiw+Q1eRZyeHqCtke+yH3C55upxTEfwdYpJ
	+b4wA1wco/oA4iIADz/Y9Mqc+AY8FmBAn2VvMi8ReQfgRYOAqbfq+nViwyhx+s6wIdc=
X-Gm-Gg: AZFdTZeOnhkAK2z38xziBlO1Q8CD013QT1NjSF3Q4/uJ0oqI80WiwRaDhYvX55x+poR
	gu4a7cQFbsEa9rMB5GVjS6EEMlXou85G86kfT8Q8WzsyrwwR9SG1Ln8CzzRtlm50gmf9BXOQjXu
	ZaMNjJ4qjkDNJbe5pLoAd7FkYOFg/5e0kN5bdac3xt/z7SMAazjuQOhHU0JPVZkSmyRJMtGigkZ
	KfV6peXA0pUfLzB45ThoWa//R4DAO2jMZLK2E1gT4QoiF5L2EvI3iDeF6bu3Ix1nM9vZ4JOntBs
	cnYf/HmlJYIUrd/G2acfzl4jnfmRvhw7Vmz5lY1qx7s22gPNmOf6xQ1ebONJDJ8f+ReFGTZe6kF
	xCdU1lS9GbiFEqhNhrvJtXI5sBU/oHSio1A83UO/FQeMBKHOJTluQqNjiH2bYrowCMfmMI0rN2l
	r101fJnA7vKapKcHZEnHM0G7r2oYCRytVLq4PQdlesa/lNOcS0aFw2MFmKxApho8zB+zW98mXDV
	3EOiVdt0fQvO8/+19jcjxl2nUn48cc/J7q0HRXWp0AZ4QoT2UCm1qU7H4cmmsNtYqSTdEXl+Xwj
	r2tg9mwDKwsYflSJnRDRuieNWFOGC8mcciHIDQFm/xEdITFoQsDOLYE=
X-Received: by 2002:a05:7301:5f85:b0:386:b089:3520 with SMTP id 5a478bee46e88-38a546493b9mr3848480eec.19.1797429023968;
        Wed, 16 Dec 2026 05:50:23 -0800 (PST)
Received: from DESKTOP-6D59KGG ([2605:52c0:2:6740:be24:11ff:fed5:81ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm11785499eec.24.2026.12.16.05.50.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:50:23 -0800 (PST)
From: Zhou Qiuyue <n0ps1edzz@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	davem@davemloft.net,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	ipsec@lists.linux.dev
Subject: [PATCH net v3 0/5] net: close dst device lifetime gaps during unregister
Date: Wed, 16 Dec 2026 21:50:12 +0800
Message-ID: <20261216135017.742-1-n0ps1edzz@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

Route flushing replaces dst device pointers and releases the old net_device,
but several readers can retain the old pointer until after the device's final
reference is observed. v2 placed the grace period too early, before those late
callbacks and readers were guaranteed to finish.

Move the grace period to immediately after netdev_wait_allrefs_any() observes
the final reference, recheck the count, and make the identified IPv4, IPv6,
and XFRM accessors participate in that grace period with RCU read-side
critical sections.

Changes in v3:
 - move synchronize_net() after the final-reference wait
 - recheck the device refcount after the grace period
 - include the XFRM reader in the same series
 - leave the incomplete IPv4 output-interface patch out of the series
 - rebase on d74658b96e25068f71203c4be3d2c2c827f8b10c

The five patches apply sequentially to the recorded base, pass strict
checkpatch with no warnings or errors, and build in a W=1 kernel. A targeted
QEMU test passed 100 iterations of the IPv4, IPv6, XFRM, and device-unregister
churn paths without a kernel fault signature. This is an AI-assisted revision.
The author directed that their DCO sign-off be added. Submission recipients
were refreshed against current MAINTAINERS data and the prior public threads.

Zhou Qiuyue (5):
  net: core: wait for late dst device RCU readers
  ipv4: route: protect confirm_neigh device access
  ipv6: route: protect confirm_neigh device access
  ipv6: route: protect neighbour lookup device access
  xfrm: use RCU when reading the original dst device

 net/core/dev.c         |  3 +++
 net/ipv4/route.c       | 12 +++++++++---
 net/ipv6/route.c       | 21 +++++++++++++++------
 net/xfrm/xfrm_policy.c | 11 +++++++++--
 4 files changed, 36 insertions(+), 11 deletions(-)


base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
-- 
2.56.1.windows.1

