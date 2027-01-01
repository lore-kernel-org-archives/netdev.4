Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844183;
	b=pKhGux+Bt7Z0UQ2ctYpBNCBpofwzU5eiQuJQA6Z8aCvsHzinJGVEIDtUHlNgd8A5CC4u
	 m7Hx5Tp2S4xlZHz5gf99GfqR9iiZWzqhzg6O02Kg+BuRfB+S9W9hFc2bApIUsr+788fpD
	 6QuRyPIAJ5Gkd60/NXTDc7l38Ij3CIMaY+X5NEUQ9aeAlW7pUCazOmaItQzfr+wh9h4BE
	 ZdM/VyMV7zhSNoh0Hiyi3pCorbHQIAhT7zkQXBZDfxLbnpf82quYxIvaFGBIA1iY35Bgd
	 63kgbe3MHVRuzy2hF0+76xv2SLiT0gB6M5fnm+J0BYCGn43WyAr31ppI6Mn54bPP7Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GW9PMMxGxtZ3VLjY/4qQN89jT+hq5ym5mFmbZqoFPLY=;
	b=BTFXeS9NEau1u7zV5G2aVWoPSSjagsHiInuEFTSqrMJrWdPU5HnG09m3zhUAtugT/Vp8
	 bMM9OsZFAFvN+lG0XJBzFYZExJzyLuOvydAQI2AwzPagAy/+2XNj5j2AnjhpffA2dyxal
	 QKxUNBkQ0mdy1cNvT/A7N8LVGjDZr2OWYZHEXfl/QxHZq4tl0u4gqtWeP+xPdh0YD8Dlx
	 eAG2uj4qtwzjL5a0V0zkQfbXj8W0gp1rFkcoL4jApX73wjiEFBXnuXAFxzlT8Yctlx2EO
	 rjeOZRM2kR9Q20AjhoiHXV23tqAvfY4lE6PCrubu8LGiu6c/S3pO/saumu1REfie5qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=lance0.com;
	spf=none smtp.mailfrom=lance0.com;
	dkim=pass header.d=lance0-com.20260707.gappssmtp.com header.i=@lance0-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="o3s/HHbm";
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C284D606A683
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 22:56:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C284D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=lance0.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=lance0.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lance0-com.20260707.gappssmtp.com header.i=@lance0-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=o3s/HHbm
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-9524f0aecfdso1119483085a.2
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 14:56:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lance0-com.20260707.gappssmtp.com; s=20260707; t=1798844181; x=1799448981; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GW9PMMxGxtZ3VLjY/4qQN89jT+hq5ym5mFmbZqoFPLY=;
        b=o3s/HHbm/aIQClQcgEkua4DHwsFYkTiCIyKJlQNkkQlKlGkOX4MPod7WGgmTwg++82
         Ho0AbVrlVOmB59HIvuz3/k55MYUSbOjTNOFc12M2NPh2cpn6qOAg1M8jYrwVxjTgEy/G
         UOdBJ/uPkUxo2tLkfQ4reOX4dwnYnfnEy4LNGt9d14Aws1y1WmBVjpKZXr35wjHMkeF8
         mirR7Ywmo2OyaooqhYAfkuIiCUOxWvUCAsEmaE+ZoWhHZ7hyFU6m/poVsyBxWsYJu2O6
         rrBkqgoN9pqq/v13JNcI8MG+nrT2WkaKqOz9zJMV2pFTIcu7DUasgMRzctVX1Ps08WgW
         OZ4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798844181; x=1799448981;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GW9PMMxGxtZ3VLjY/4qQN89jT+hq5ym5mFmbZqoFPLY=;
        b=BoOkY7jozREB4hNQVafhgc+Uz+NZtt0o4n5NxZVsDaxQQr4gda/i0kM/s4w1/uNKAO
         uNT8js5y2wuIFRg1sPJdnVAk3jFzJUuZjld9BUHSCLpVeKDHGQEuhC2M4t6cGqlwe3XL
         kcRZPjiueqMS4Heao7KTjxB9hvMof3XFplHYmnTgvrdSmQK5K1o9FFoKOg45SeBQ+SIN
         uw08IXK0yx0ME2XlIDyhRzqbrqAw/fJthMS3xtnF7BqJRIThRAxU2LG4UViZNobNG8Th
         mxyL8EFjNBf3/OknkBNMcrm+J6xVmMZ2hhqnw9qh4weYeU16fyGYIzKSzyrBSbG0IV1Q
         Q9+g==
X-Gm-Message-State: AB4q+uGWWRlAJ0gwzTA6n+RMBo+MnYKlJtjiCbNRh8pBVARnDUeXARg8
	alxh521/cQ4Crv2LZFbsDdPn+hFHQ6YgCLbe1n5RsUDh57NHwaSVbvUam2AO+kxWCcPs0+4j+b0
	17cqUlEbt
X-Gm-Gg: AZFdTZfC79H2Pu4cF7kx37c4iNrMLjivWqW/OX9c/xRKP5IKmR3ZjVnzcCfDtbltLuJ
	eTX4FmHpVNn/1Hzwn9fSbyN2DAiHKbbyImUHPJvPeAUev8pWxruemAHfFa8VYf9obGfq0/C73fl
	VfWSvmzVYYgz1rIKHJwTX1xW+JE0KOx5CWvSMjZIwar1rQGnOpwHd1sJFOCLxSCsUcGoEFt7FKy
	T1LCZ4s5MfWBSPkg41nKv26JtJl81Z2AKQ9qAetcNENOmJb3Z14wHVeY5u4jsg88wF9N0UMuYul
	BiSP6WvCjmpa7lx0TG+xKrOQE0nNVCw4kHsqhCOI0E4TdrCthPbn3iBk8DQIitf5ADkrszMOhHh
	WM4RmwvqEgaBi/Qp02a4p6aA48m/oH/4/EhSA+VW+Pd7/BPuCf1Y74FPizDZbgSgu2SL09iPHTm
	nizP+pxK4UmcI+QmXc6rQyffAEM+2eioDDu+vIP4CBHGg8tGjRAHe7luANLL2DuEP5GLW/IOeIZ
	S95jYOHAlA/nzS+iph5Y1xU5gRSEMqZfH65NcFk/Qw7VE/nvPWiVP7fG+O14+TxEjv48oboPlGL
	p8aF/aPn/7Asl1VJkGzhx42OUmmiohrTf1hVNUTXklJWxNcIyaZkhENb3lBlc5j7JaR/Fx/0DU4
	2mQ78DzzJydFvUxsmvg==
X-Received: by 2002:a05:620a:171e:b0:94a:d3a3:ad9e with SMTP id af79cd13be357-9562cca5910mr6162083985a.57.1798844181608;
        Fri, 01 Jan 2027 14:56:21 -0800 (PST)
Received: from lancebox.tail9a75c6.ts.net ([2600:4040:2078:2800:3cb4:7811:fe6a:a57b])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-953725c0feasm2953835185a.38.2027.01.01.14.56.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 14:56:21 -0800 (PST)
From: Lance Tuller <lance@lance0.com>
To: netdev@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org,
	mason@kernel.org,
	Lance Tuller <lance@lance0.com>
Subject: [PATCH net 1/2] ipv6: mark restarted FIB dumps as interrupted
Date: Fri,  1 Jan 2027 17:50:11 -0500
Message-ID: <20270101225012.699827-2-lance@lance0.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101225012.699827-1-lance@lance0.com>
References: <20270101225012.699827-1-lance@lance0.com>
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

An IPv6 route dump can leave out routes that never changed and still
report success. When a route is added between two parts of a dump,
fib6_dump_table() starts again at the root and skips w->count nodes,
the number already sent. If earlier nodes were deleted in the meantime,
the skip runs past nodes that were never sent. If earlier nodes were
added, some are sent twice. Deletions alone do not restart the walk.

Commit 2bec5a369ee7 ("ipv6: fib: fix crash when changing large fib
while dumping it") accepted that entries can be missed. It is older
than NLM_F_DUMP_INTR, which tells user space about such dumps.

Set NLM_F_DUMP_INTR when the walk restarts. Use cb->answer_flags: the
restarted part may hold only NLMSG_DONE, and rtnl_dump_all() clears
cb->seq and cb->prev_seq before the next family. As
ip_valid_fib_dump_req() runs again for every part, it must add its flag
instead of overwriting the others.

The walk does not change. A restart that happens to lose nothing is
marked too. Exceptions removed while a dump is in the middle of one
route's exceptions do not restart the walk and are still not reported.

Triggered during development of a routing daemon that compares its
routes with a kernel dump, not on a machine in real use. To reproduce,
without kernel changes, error injection or added delays:
 - add 5000 IPv6 /64 routes to table 1000 in a new netns
 - start a strict RTM_GETROUTE dump of that table and read one part
 - delete the first 1000 routes and add one after the last
 - read the rest of the dump
In 20 of 20 runs, 265 of the 4000 untouched routes are missing. They
still are with this patch, but all 20 dumps now have the flag. Also
tested with the IPv6 parts of fib_tests.sh, netlink-dumps and the dump
tests in rtnetlink.py; the last also with KASAN and lockdep.

AI tools helped find this bug and prepare and test the change.

Fixes: 1c2658545816 ("ipv6: fib: fix fib dump restart")
Signed-off-by: Lance Tuller <lance@lance0.com>
---
 net/ipv4/fib_frontend.c | 2 +-
 net/ipv6/ip6_fib.c      | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/fib_frontend.c b/net/ipv4/fib_frontend.c
index 8c123b111..096eed78a 100644
--- a/net/ipv4/fib_frontend.c
+++ b/net/ipv4/fib_frontend.c
@@ -1023,7 +1023,7 @@ int ip_valid_fib_dump_req(struct net *net, const struct nlmsghdr *nlh,
 	if (filter->flags || filter->protocol || filter->rt_type ||
 	    filter->table_id || filter->dev) {
 		filter->filter_set = 1;
-		cb->answer_flags = NLM_F_DUMP_FILTERED;
+		cb->answer_flags |= NLM_F_DUMP_FILTERED;
 	}
 
 	return 0;
diff --git a/net/ipv6/ip6_fib.c b/net/ipv6/ip6_fib.c
index 7a13e813e..355b91337 100644
--- a/net/ipv6/ip6_fib.c
+++ b/net/ipv6/ip6_fib.c
@@ -646,7 +646,8 @@ static int fib6_dump_table(struct fib6_table *table, struct sk_buff *skb,
 	} else {
 		int sernum = READ_ONCE(w->root->fn_sernum);
 		if (cb->args[5] != sernum) {
-			/* Begin at the root if the tree changed */
+			/* Restarting by count can skip or repeat routes. */
+			cb->answer_flags |= NLM_F_DUMP_INTR;
 			cb->args[5] = sernum;
 			w->state = FWS_INIT;
 			w->node = w->root;

base-commit: a3aa9c4fb37098bc972a552399045aedb911300c
