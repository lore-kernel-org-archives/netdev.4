Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796545906;
	b=3rgbdGyz93Sg7Tm6KlHRoBXyAIYndrFxjJfwcgpYE1OYxMJstqybOfC2JzAJBGnoqM7L
	 pmmee00t20xrjGCrc2l4Z68sL8ZkD+NUF1TlmBJxd2lSo6IJwZqDxAS6kee2Q7l81bnXk
	 1s8wYMPOjw7owzPY4FwNrzQCUgitzJRfZMAanGp7PR5CEJafPAdnMZogzrg8BluqOsQYO
	 XoOBHbYqg8UNIYzqlyK0YojxZuP41bbxx6XxWN/4oaEvHBP4OiMKfck0yvroNespjAd8W
	 nf4t4RU3YrpQ0royaVPYIinHSuAlt/cVQsKZ/No9pW8lacULVY0OYQMeppEczzt3D9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796545906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pktEJ6Y3BlR61a2adMbLGIMdzBBNiWJ1VrEW6T1hll4=;
	b=FbrHyumIHZDDWymkHxWPIdMWGEl66AIuqtS3QHee6rI1uQQZS5DuzBmfPT4iJTGK2ZnU
	 bIri9HCYAUNjmyV/BH46tjsBB/ehHanEmM8hLkCgf+tW7rvo44JzyAbP820sJJE6d1UD9
	 k8YWslqCwhLdZs9xZgl2xvUH40jIwJYYRdj0J4jt7Nhz8HKq9PXbja3r2yzLTyoAu0NWz
	 SbDFiXRSQrB01NNkXu1wXCN7DaSx7Srw5S3jbzZzcTUTIhk2DKTv9nutdFGAwOZXoQiBB
	 KUc+f/H1FoMFHipK+XNhHSOYG+rM6uAFv8uW6rRDFV/iMhqmIvSqHBVmpq/qAwuFfBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=AVYJyhDX;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A4E2606A337
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 08:31:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A4E2606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=AVYJyhDX
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso3018123a12.3
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 00:31:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796545905; x=1797150705; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pktEJ6Y3BlR61a2adMbLGIMdzBBNiWJ1VrEW6T1hll4=;
        b=AVYJyhDXEaTUu0xuCjLZxigJCaTdtylr+gdYJ9TpEEMRkbqd9Nzi+mP6EaeJJJFgG+
         nHelGPVAocTkM9gRLicOIZNf+B/jyMno3coW0oXBqJrouBGuLaeMWJaHvsuOnP8HZl0w
         e9AVGWQOAZL7MC41XMTvRJ/UGB3oHeR5aFzK4D1a6NRycNzx85759HPYCR+jdQBHpEIN
         Y/QBdAbzX81qIREoPIwBURz/T3PXhc4AJNeSr179E6GR/TiQAfqIF8+5jqwPIFj4yUtQ
         x8nCcAJxMkOhigABOHN2ZXybw8kYU3VnO9kZ89lrj3WxNxIDu6SSg3L4u/UFTbLkOA1w
         KsIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796545905; x=1797150705;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pktEJ6Y3BlR61a2adMbLGIMdzBBNiWJ1VrEW6T1hll4=;
        b=ZBoe1uspksCtNPGfPjK8UClACQW7Sr5vD6kl7CQvaILWuQjRZ1Svz2sKnO1tUYaMEA
         fjbLWFi8JiUu6sda0cduD35Ld8l8UXDzzv2zjqan8FDRH7B679zXThypKnOVt8q8u0Hf
         xjYKrpjtetYUP5K7RpeiZaND3hhS2bJSTTzqbHc0otOwdmexSx7LbCtyi66LEh6v4cTY
         j8ZZTXI+OZDuCJYe9Z5bjrkyLYzCZjv1UjUX1SgDWUtsnjG34CAXkEj1qv8pCGt9J4yN
         05JTKIumuNGZi3fATbmMmINHd8bUEt2eG8/3sv02KiOoCZu5hSXoGH9qQxlY9fPDcVNV
         A7og==
X-Forwarded-Encrypted: i=1; AL+hErEpqbX+xoF4+zGSPcYQ3Avbfn5syRgjU6otBO7cgbwijQouLJWezs7ubUqEZ0TXzmMh7nHY5B8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMW83x3MuurWmv0qo+52WD+odVS0Ko6TsjOZMVDdICUN2wAC2g
	Ii+IyBfK1rsY+QUgXYods0bkwUTHrib2qcA6xxqqG9yngG3zOwr6OS7wL6zqy4gBZQ==
X-Gm-Gg: AZFdTZfiriRincmgohfYdZhfVSx5gUkI7Wz1z7xJzpzmX5oPi5eLdJFMJYHktXhpR9q
	UwBO3+qjCYffQS74hiASTEbvkxE3WCGjhc/24+jkyTyNcU85cMtTRH+ehh60NDh5SvM8DCdtv0n
	PKsLTKHUGZtsY09YNwQMyXcxkoPHKEX67A9t3/bvvlIo1PzOzhY6SEmatWRsVytz4atg+j3hXby
	3ush8B+uGzpjFKl8bD0Ey0yDYJGXYwqDPWVt3gvZpB7rIFWAe79hyjekWhoDq1lEdaQ+ujNe0si
	d/7yGHJD9U89xghkTEVtiqT6217idgxijTOBYwfL7fgzhNiWsQAwOOrjLmpWFD5NCXLmNE6wuS6
	YWtFwVf8sra4y4aA3i5nJW1RPIrn1+WSEYpNSyi2/SZw3BE03WjBOfBpjF3L+v3SHPI9/IEJXoU
	7/mYlBqqZe1lgi43+Nw5flyasV3Mis9AzU9rle/Z02o1PkIn/RQ0ujmY7pcVlK48oKUBBYx+71U
	ssLTwLUrZVJH38m8+y2lfD9eWPfAQFEAo5T7my1dMxrYDZjOQ/RBk8DZgHy7G0oWJam8mYy91yJ
	UxQi2JewSs3SqcVLdOSc3xD4FUB7WrRCb/5FhAPPT934kq9LqsOtAA4VWhL+7m9xM/TDB3wa4qs
	6i3T6RcPCOr/PbHqHrwdr1h+U+hdXbpt0hEIJmliO1ict7aSkc9BKRmS0gudy4HG7vYSuHk6pyX
	v0nN9YIvv1xppKEWuLxi620tTUQMZeYdbN555ccmczDTFa8v3NgMY4hILvQVcNMnHAm4OhJ2gRP
	+h1/EiRjsdx1KFPp2bbVM7JQ952z3/+SnMb0whck/PiAv1D9xzg88LanU8PhYvTRgExUtOZI7fz
	1yozMWkwNMZxFtxHxpOml0JUgsaNmdkQAJ8Rtb2+MQI=
X-Received: by 2002:a05:6402:1d4d:b0:6bb:7b26:d01a with SMTP id 4fb4d7f45d1cf-6bcc0c58c2emr3852062a12.11.1796545904965;
        Sun, 06 Dec 2026 00:31:44 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affbb4.dip0.t-ipconnect.de. [84.175.251.180])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00924asm2483793a12.31.2026.12.06.00.31.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:31:43 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Pawel Dembicki <paweldembicki@gmail.com>,
	Joris Vaisvila <joey@tinyisr.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 1/2] net: dsa: tag_8021q: undo a partial VLAN add on the ports of a switch
Date: Sun,  6 Dec 2026 09:31:38 +0100
Message-ID: <20261206083139.1730290-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206083139.1730290-1-julius@bairaktaris.de>
References: <20261206083139.1730290-1-julius@bairaktaris.de>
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

dsa_switch_tag_8021q_vlan_add() walks the ports of a switch, adds the
VLAN to the target user port and to every CPU and DSA port, and returns
on the first error without undoing the ports already done. The caller
treats the notification as failed and does not delete the VLAN, so a
user port can keep a tag_8021q VLAN without its CPU and DSA port
entries, and an earlier CPU or DSA port keeps an entry and a reference
nobody drops.

This happens when the second step fails after the first succeeded: a
user port numbered below the CPU port, or a second CPU or DSA port.
dsa_tag_8021q_register(), dsa_tag_8021q_bridge_join() and
dsa_tag_8021q_bridge_leave() all add VLANs this way. On felix the
standalone VLAN of a user port is a set of VCAP rules, which stay
installed after felix falls back to its NPI tagger.

Walk back over the ports already done and delete the VLAN from them, so
that the notification either adds the VLAN to all matching ports of the
switch or to none.

Fixes: c64b9c05045a ("net: dsa: tag_8021q: add proper cross-chip notifier support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: new. Sashiko's review and Willem de Bruijn's review of v1 found
that the partial add of the failing port is not undone.

Reproduced in QEMU (x86_64, KASAN) with dsa_loop given the tag_8021q
ops and a CPU-port tag_8021q_vlan_add() that fails once (test-only):
without this patch, a failed tag_8021q register leaves VLAN 3073 on
user port 1 and a failed bridge join leaves VLAN 3088 on user port 0,
both added and never deleted; with the series every VLAN the driver
added is deleted again (one run each).

 net/dsa/tag_8021q.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/net/dsa/tag_8021q.c b/net/dsa/tag_8021q.c
index f91646e6024..78c9fe735e8 100644
--- a/net/dsa/tag_8021q.c
+++ b/net/dsa/tag_8021q.c
@@ -239,11 +239,18 @@ int dsa_switch_tag_8021q_vlan_add(struct dsa_switch *ds,
 			err = dsa_port_do_tag_8021q_vlan_add(dp, info->vid,
 							     flags);
 			if (err)
-				return err;
+				goto rollback;
 		}
 	}
 
 	return 0;
+
+rollback:
+	dsa_switch_for_each_port_continue_reverse(dp, ds)
+		if (dsa_port_tag_8021q_vlan_match(dp, info))
+			dsa_port_do_tag_8021q_vlan_del(dp, info->vid);
+
+	return err;
 }
 
 int dsa_switch_tag_8021q_vlan_del(struct dsa_switch *ds,
-- 
2.53.0

