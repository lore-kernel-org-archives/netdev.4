Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466981;
	b=tAfSODN/qoXLo9vmE9Cm9m3dj5Y09yvh+ctVjtMAwQUTkPy5cn3Q0OtzXKgH/UQ4Uj0n
	 4/mlhicZe3ORjMS4jpEW0WwRPpeSs4Ltifs613yKkCkKpAVwl3FjC1K657w6wynZjD4pf
	 cOZz06/CJtY4c3ihKNutrZOWJG7gLcYXaue/92BS+iZcpBSzU4BY5Szjp0WciUsAOcfvh
	 aamQjtvlaRG77Y6HdSt8hSVgZebPluGk6tctJbJNrE3NVqWwEzjBE0r4H6GLH9e/EkeIa
	 80mv9/Cy+czL6kmUIC0ZFe4FsdiCfe5Rm/22i6I4BQPCjhYCpkoF9li9cc/1EZ5Ckdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466981;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xz6k2R4LvFJyXEo15mdy0KoURPaPjExak5YaleSnJpo=;
	b=B27DLvB5YfTtgAFdwoGEiWzQovrWXh8dNHQx970u8ZcId0DOeWxEOQ763ScHbMdm0m8U
	 C7rezdAIrOl6UVS1x/QFYkpyNogGBW+KPz/ME4eNmw+neMJsudlj8PM0kSv7DQd8X91Zm
	 9TKbwNM77/kkUEscdL86GS4itVolUarziE008ZrLeE4IzRwrvHrzqg0SYvDlKz3M/WJVl
	 3lT6IJF4W90fhgsTtp2GEMMnM7Yc6nvc/w9MwGzkz/61VKu/N/EpN/yvtAqgc7iErg/Dw
	 jdL2LRcRolhjUHtAWYx+7ReXfnuzaGPvVTPxHa3iv97D1Z41czDPUbLUZJqgKQgLJyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fcWiNO4+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4352A606A31D;
	Thu, 17 Dec 2026 00:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fcWiNO4+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53CDB1F00936;
	Thu, 17 Dec 2026 00:23:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797466980;
	bh=xz6k2R4LvFJyXEo15mdy0KoURPaPjExak5YaleSnJpo=;
	h=From:To:Cc:Subject:Date;
	b=fcWiNO4+j405rpPMtNuOTrsl1ipGPi+unpZv8uhPEJxCRjY3ObSRETAPMdDf3faDS
	 3zFoHCLCSIQq0UlsvwWeYhDZUZZeUv7WSybX3N7tfQzKUZtRVYGYrVZYWvpklICCi4
	 8tZTxiL0heqNZs16kcfn36VN6O8fflNlnWfyD2hVKgAfXi4z7bgdjstbpZpeCz/4m5
	 kAEEMO4sJOf0Gt8dZ9DUXUwdkpW68t/QU476t8IkslCi8cqmjQ8W85ZbySh70LT1W7
	 fb8cUkd/XoI9tRzFyNIoTY1sYQnN21Qrm207gMF04OzY86f8qp+rbHEzQ99YetYwzi
	 /VAMgc8BGIAoA==
From: Jakub Kicinski <kuba@kernel.org>
To: davem@davemloft.net
Cc: netdev@vger.kernel.org,
	edumazet@google.com,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	Henry Martin <bsdhenrymartin@gmail.com>,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	willemb@google.com,
	shinta.sugimoto@ericsson.com,
	nakam@linux-ipv6.org,
	yoshfuji@linux-ipv6.org,
	arno@natisbad.org,
	ipsec@lists.linux.dev
Subject: [PATCH net v2] pfkey: fix kernel stack leak in pfkey_migrate()
Date: Wed, 16 Dec 2026 16:22:57 -0800
Message-ID: <20261217002257.1526923-1-kuba@kernel.org>
X-Mailer: git-send-email 2.56.1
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

pfkey_migrate() fills the on-stack m[] and k from PF_KEY sockaddrs.
For AF_INET pfkey_sockaddr_extract() writes only the first 4 bytes of
each 16-byte xfrm_address_t, leaving the rest as stack garbage, while
xfrm_migrate() passes the addresses on whole. They reach user space
in the XFRM_MSG_MIGRATE multicast to XFRMNLGRP_MIGRATE listeners (the
kmaddress and every m[] entry), and in GETSA and GETPOLICY dumps of
the migrated SA and policy template.

Confirmed experimentally - with CONFIG_INIT_STACK_ALL_PATTERN an AF_INET
SADB_X_MIGRATE carrying a KMADDRESS extension reads back 0xaa in the upper
12 bytes of all of those addresses.

Zero-initialize both, xfrm_do_migrate() already does that for m[]
on the netlink side. Henry said "Found during a backport review."
so presumably by an AI bot.

Reported-by: Henry Martin <bsdhenrymartin@gmail.com>
Link: https://lore.kernel.org/20261120052814.3686573-1-bsdhenrymartin@gmail.com
Fixes: 08de61beab8a ("[PFKEYV2]: Extension for dynamic update of endpoint address(es)")
Fixes: 13c1d18931eb ("xfrm: MIGRATE enhancements (draft-ebalard-mext-pfkey-enhanced-migrate)")
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
---
Posting v2 myself since it's been a month and Sashiko's feedback
was not addressed.

v2:
 - also zero-initialize k (Sashiko)
v1: https://lore.kernel.org/20261120052814.3686573-1-bsdhenrymartin@gmail.com
---
CC: steffen.klassert@secunet.com
CC: herbert@gondor.apana.org.au
CC: willemb@google.com
CC: shinta.sugimoto@ericsson.com
CC: nakam@linux-ipv6.org
CC: yoshfuji@linux-ipv6.org
CC: arno@natisbad.org
CC: ipsec@lists.linux.dev
---
 net/key/af_key.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/key/af_key.c b/net/key/af_key.c
index ab4aaca91470..3d993fa148b7 100644
--- a/net/key/af_key.c
+++ b/net/key/af_key.c
@@ -2571,8 +2571,8 @@ static int pfkey_migrate(struct sock *sk, struct sk_buff *skb,
 	struct sadb_x_policy *pol;
 	struct sadb_x_ipsecrequest *rq;
 	struct xfrm_selector sel;
-	struct xfrm_migrate m[XFRM_MAX_DEPTH];
-	struct xfrm_kmaddress k;
+	struct xfrm_migrate m[XFRM_MAX_DEPTH] = {};
+	struct xfrm_kmaddress k = {};
 	struct net *net = sock_net(sk);
 
 	if (!present_and_same_family(ext_hdrs[SADB_EXT_ADDRESS_SRC - 1],
-- 
2.56.1

