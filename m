Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783828;
	b=w1q8nxmnNTHZnhrL1wu4CK2tPQLgHMhVK9UsIDipNah3u4NUZEK21+hozL+7cXHHMyYM
	 duPKW45B1K5ssznIfC8VPiMmbTdSH8THGNVTXpn/ET3eSIL9gLet0LHPcpogwmcFTMxn7
	 Xiz6zzFvsrttfMvf1/+3PQFZ+elGPzw9+EpjyYO8lZ3CVuo1F2mUgprShQpNTZ66MmmW4
	 zXaNN8Lpwt6jfB+NO5z9eE2WjxQP5a3djv4SQ6iCyz1/7PZFrVeObBniqxVhgq7IgmGJV
	 44Ex5zmn77qsalZanGdVN8YfmsR8zGjWYmY2ChIuLVcEq6ADjC+Q8vIMjm+wX0EpF0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783828;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=db7Lh6MlCmMSsC+hA152jEItvPYB7aCtbecYuYDhgqM=;
	b=IaHfKLKxQetTQWOu3ysuTX9W1Z3/xSixWzXvAauqqU9XzBnUZc8Hg6GRdlbLd2JdU1t+
	 DNkaPfJDliSQBFYzd0cBRpmCMiwNlcFgNIBIknDHciZH9LYoxO6ftxrtLKENsxYhFop6e
	 7g6BRG6qHPUQMUIynaNXpNrpxFIBj6xtf/cBvS6KRcnvOO9LmL6dg7K/grLuEE5SaRHBZ
	 8UnT3bZU4Y9G3cC0DfZi1KBOaBqjryr3YlYhxJSiI6MUQV6+kTjKpdxkL3ib1vDbS7CSg
	 fj+MUFD6sL38YjurcIhrozQZXDDk0aoS7+IhLtKVnb6BCaK7Tr+DOmq/0FkWU0S/kwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=JXjzvyH8;
	arc=none smtp.remote-ip=220.197.31.9
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25626606A320
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 02:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25626606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=JXjzvyH8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=db
	7Lh6MlCmMSsC+hA152jEItvPYB7aCtbecYuYDhgqM=; b=JXjzvyH8P7qXWm84l1
	LaJWHceLghYfUt+/WSv9IBooP12M0xsay1YTIo5/qSChAIuMz0PUGZVkKlB6oP9M
	LP+JrpiRaGiLJXpIk0EqeIdP/gyPp80T8jarvhxvsOZ+nkM3n2wetRNFLKEP0HkQ
	xBAYX0Z8rMpkt7LrsQBLxzwxI=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3fwuRvhhr7TSCEw--.42858S2;
	Wed, 09 Dec 2026 10:36:02 +0800 (CST)
From: Linkui Xiao <xiaolinkui@126.com>
To: Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	netdev@vger.kernel.org
Cc: "David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Tim Fuechsel <t.fuechsel@gmx.de>,
	Lukas Prause <lukas.prause@ikt.uni-hannover.de>,
	Linkui Xiao <xiaolinkui@kylinos.cn>
Subject: [PATCH net] tcp: roccet: reject bic_scale values that overflow cube_rtt_scale
Date: Wed,  9 Dec 2026 10:35:59 +0800
Message-Id: <20261209023559.39919-1-xiaolinkui@126.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wD3fwuRvhhr7TSCEw--.42858S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ur15uFWfKFW5urW3ZryfXrb_yoW5JrWkpF
	WxtryFyrW8GrWUZan2yF48WFyrWF4kCay5tr10kFn3Jws0q3y7tFy0kw1F9F1Ykrs5Ja1j
	ya4qq3Z0kFy29aDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UlhFsUUUUU=
X-CM-SenderInfo: p0ld0z5lqn3xa6rslhhfrp/xtbBlBO0i2sYvpOUjAAA3+

From: Linkui Xiao <xiaolinkui@kylinos.cn>

param_precompute() computes the scaling factor for a 100ms RTT as

	cube_rtt_scale = (bic_scale * 10);

bic_scale is an int module parameter, so the multiplication is done in
signed int arithmetic. For bic_scale > INT_MAX / 10 (214748364) the
product overflows, which is undefined behaviour; in practice it wraps
and cube_rtt_scale gets a bogus value. For example bic_scale=2000000000
produces cube_rtt_scale=2820130816 instead of 20000000000, and
bictcp_update() then computes the cubic curve from a wrong scale:

	delta = (cube_rtt_scale * offs * offs * offs) >> (10 + 3 * BICTCP_HZ);

CUBIC rejects such parameters since commit 7d52b5d16afc ("tcp_cubic:
fix divide by zero and endless loop on bad module params"), but ROCCET
uses the same precompute code while its param_check() only rejects
bic_scale <= 0.

Add the same INT_MAX / 10 bound to param_check(), which roccet_register()
calls before param_precompute(), so module load fails with -EINVAL for
an out-of-range value. bic_scale is a 0444 parameter and can only be set
at module load time, so this single check covers all inputs.

Setting an out-of-range bic_scale requires loading the module with a
custom parameter value (CAP_SYS_MODULE), so this is a regular bug
rather than a security issue.

Fixes: 819d59638796 ("tcp: Add TCP ROCCET congestion control module.")
Signed-off-by: Linkui Xiao <xiaolinkui@kylinos.cn>
---
The Fixes commit is only in v7.4-rc1 and later, so no stable backport
is needed.

Verified with a userspace reproducer of the scaling arithmetic: the
old check accepts bic_scale=2000000000 and the product wraps to
2820130816, the new check rejects it, and the boundary value 214748364
is still accepted (214748364 * 10 = 2147483640 fits in int).
Build-tested net/ipv4/tcp_roccet.o; not runtime-tested with a live
module load.

 net/ipv4/tcp_roccet.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/tcp_roccet.c b/net/ipv4/tcp_roccet.c
index 04b9e5246612..23230e315bbc 100644
--- a/net/ipv4/tcp_roccet.c
+++ b/net/ipv4/tcp_roccet.c
@@ -196,8 +196,9 @@ static int param_check(void)
 		return -EINVAL;
 	}
 
-	if (bic_scale <= 0) {
-		pr_err_once("TCP ROCCET: bic_scale must be positive\n");
+	if (bic_scale <= 0 || bic_scale > INT_MAX / 10) {
+		pr_err_once("TCP ROCCET: bic_scale must be between 1 and %d\n",
+			    INT_MAX / 10);
 
 		return -EINVAL;
 	}
-- 
2.25.1

