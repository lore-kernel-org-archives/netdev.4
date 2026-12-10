Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893167;
	b=cBKwzVySlYOsab2BSd7xYqH0tmYAPOIx62VC/ePWkIQk9TbipopJXB6Hiv0VspenR9FE
	 8j9MZQje9iZFlmec9dfT25TZ6VI1ZOgmKrYLoDOQf4eQ0s9fVpHyDh8ysNrpsAzNUR1YW
	 Xxje4c39KAn2GvHRqGivXN1fq+KaEfkORW/1urL/DI3OaY78v5L95AUzajfHxvJDb5JXe
	 hsL6ciQ7zuhFYUNLkcjj+YXiDhTsLrQkEKSjwsjukhk3fcd8rb3/9j4RSEiuwCocVPiYf
	 0VTMS1k9rGUMdWHfq+6CdcTCZ6XVTwM6MQDXvVX6FJTaugfHyQQz707M3g6tYzsh4+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5hjiAOLb7/ar3SQw/1xGpaP2LibkPFBN2bzllJmpTms=;
	b=CD7//waY2giR17PdEQgcekZDPyuRql3OfJy+6wdmvxVeaqJq4QqPdlM/7/mDKW+OGZ+j
	 W3c7AQihAOc+Gg+j9qnOFz4c6XoclkGgZxUvVDxFPijQsKUQnBrHaynWScFabgi3Gukk9
	 KzfaA+0HvrzKvp7K5cdQIIgSvl6WeRwj/W1wIAgb5n6/LvrPjpATTU5jYe6iK6fR2tHtI
	 sAuqx2aelYpOD5bufd1eKOreeZFiYUWWv8EAv3kkO5UWtVRNm4QpS8Em1fUUhf7nMKNwt
	 0bcKWip/x/Y9aWYavWeyOITWipSGAE/EuPVFDERfwqZKbjOXtMgi29EFI4HOzv58KVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=SFauAFfc;
	arc=none smtp.remote-ip=209.85.221.177
Received: from mail-vk1-f177.google.com (mail-vk1-f177.google.com [209.85.221.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6827606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6827606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=SFauAFfc
Received: by mail-vk1-f177.google.com with SMTP id 71dfb90a1353d-5c9e7731b34so255146e0c.2
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:59:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796893166; x=1797497966; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5hjiAOLb7/ar3SQw/1xGpaP2LibkPFBN2bzllJmpTms=;
        b=SFauAFfcfuSiYlF/ir1z7ET3Ey+s25Q+oUm3InbdxytbwmUJH97FzS3/Fxg9UKYT3n
         LhoXanwSr3iGGZmm8J3/5Vv29GivgBIS88/pzFcaObL+Zj48pfcYlmu7LD98vm+KGuGE
         HHTFH2x8WtlvA3DaBKGCWM4jwqv6vDykApwRo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796893166; x=1797497966;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5hjiAOLb7/ar3SQw/1xGpaP2LibkPFBN2bzllJmpTms=;
        b=Qc43I+E+6MmNaOw+1O6nuQL39xqgIrd+gQ0CZr7P4stc9EruNNMe9gJbuu7D9gGYTA
         3xdYsElfVaYdGlTCfBR0rei2Za8+s4oilbGvGwc7fAWi8/ygMPM3eOrIFb4xWqIIjdoX
         8qlXUNMV3SH6tFd5BummpmMMG6uNV2aMssQd0ubxHKs7qjHkb5DG7D3etpylpDU0Ba+Z
         qA6k3MGYKRCVW0gEd6m4EwTCKlx30dhVznJ00C23Cg7mT8aQsFp1ipHyiO0WPIToxKA1
         JYEB1PpSEF/dxTHtllKmS4HLe1Nayync4falhDfJ7e7WQUVpcImLr0dsop8WCB9rOob2
         mMxA==
X-Gm-Message-State: AB4q+uERXvTMCbUyarrcLzRKOdFQrtxyKyZIXMsxAKjOJf1ObXe0Xr5z
	bJYk2xJKMxKpgj1k100yza1XQsFmOg2vPoxRCv39naaLOCdZGg/MF4VsO1mPLTUdthxCofzQ2N5
	gKTcBhA==
X-Gm-Gg: AZFdTZfXWb3cjKxPQ97E4Dm8ZT8bsBP1IKXg37U8JS8QxqH65dM3jtNXHPN8qadOn7O
	weIFRxhaCdJwtAb8L5CbDZXK73pI0oEXFx3jVwAQyT/tXBhz0RCt6xD0xCsszBz9Qr0EqXd6nbA
	L3v8ybWdIL/ZulzqoiKQ3/elSzUYec11Djyzcc1iidfSZ4j+DJ1bLPSmrAevhv0HxUe1Y0nZroR
	DHZV7aBecyF1ouYv2H6+03IJl9RJfmejskvtHYW769DV/OHVws600Ft2NST+EwK/AEQ9CHZZErS
	I6XgvOhkM8Won8EGS73+sJn/x6fd8rkcUsivNvoOYCtLdNYAWLf3OWWF5BGfdqzWQWeAco3Gekv
	WMeMVunKK7MmuUUnO/GKfQ+/CiSlZxajOx5N+5lpTNZPugzyMlIGDo2ZBl6edto39uhGdK2BAwZ
	0qt59rryiIeiUYKATGHAB+ueV7bH2AfcknNkwmU2pOqiRpQ2faPVVrOh801fwgaGdwdzQAar2eA
	Lke8GUNgGnt5OkRvKhP1TYeaq5eHdUZhUp2Ju9nJmMhhARgVA650XuWQKxCmXjzYrUsUiSR/VAC
	Iv5ue3S9o5mlZX4RJ/SmVuZ7qULkNhgHNxVxyxxrYuWx/HWvm02Sx3S4zskmOHy2Z6F/4RvBCfS
	9Ttg2zk14ezbkRoq1hZ8tFj4NdlrBKNWfg1eVuDSGHA/52hTgGf/eWkmObeA/gz1I2kTFSztAvj
	wPraY/0yo7lGrgD6PvqGZCZAfQrKhrp0iJl2Mk4CBhTZZuw/L+tYHShF/b6xiNgy8=
X-Received: by 2002:a05:6122:46aa:b0:5f0:46f8:57eb with SMTP id 71dfb90a1353d-5f053018eacmr2886941e0c.0.1796893165979;
        Thu, 10 Dec 2026 00:59:25 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f052e28b27sm1837441e0c.0.2026.12.10.00.59.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:59:25 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shawnq1@163.com,
	victor@mojatatu.com
Subject: [PATCH net-next 1/8 repost1] net/sched: validate the size table before a qdisc change
Date: Thu, 10 Dec 2026 03:58:36 -0500
Message-ID: <SER-FAOP.v1.r1.20261210035509-1@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <SER-FAOP.v1.r1.20261210035509@mojatatu.com>
References: <SER-FAOP.v1.r1.20261210035509@mojatatu.com>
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

Reported by shaos <shawnq1@163.com> with a reproducer, which was verified
in our test environment.

The issue:
qdisc_change() runs the qdisc's ->change() callback and only then parses
TCA_STAB. A request that carries both valid options and a malformed size
table therefore returns -EINVAL after the change was committed, so the
caller sees a failed change that took effect. qdisc_create() already
validates the size table before ->init(); the change path did not.

The Fix:
Parse and validate TCA_STAB before calling ->change(), and drop the new
table when the callback rejects the request.

Conditions to recreate the bug:
Add a netem qdisc with a 20 ms delay, then change it to 100 ms in one
RTM_NEWQDISC request that also carries an empty TCA_STAB. The request
fails with -EINVAL, but a dump still reports the 100 ms delay. Needs
CAP_NET_ADMIN in the qdisc's network namespace; unshare -Urn is enough
and no traffic is required.

Fixes: 175f9c1bba9b ("net_sched: Add size table for qdiscs")
Reported-by: shaos <shawnq1@163.com>
Link: https://lore.kernel.org/netdev/20261022144817.66648-1-shawnq1@163.com/
Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
 net/sched/sch_api.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/net/sched/sch_api.c b/net/sched/sch_api.c
index f36c41224bcc..ed2679d35107 100644
--- a/net/sched/sch_api.c
+++ b/net/sched/sch_api.c
@@ -1462,9 +1462,6 @@ static int qdisc_change(struct Qdisc *sch, struct nlattr **tca,
 			NL_SET_ERR_MSG(extack, "Change of blocks is not supported");
 			return -EOPNOTSUPP;
 		}
-		err = sch->ops->change(sch, tca[TCA_OPTIONS], extack);
-		if (err)
-			return err;
 	}
 
 	if (tca[TCA_STAB]) {
@@ -1473,6 +1470,14 @@ static int qdisc_change(struct Qdisc *sch, struct nlattr **tca,
 			return PTR_ERR(stab);
 	}
 
+	if (tca[TCA_OPTIONS]) {
+		err = sch->ops->change(sch, tca[TCA_OPTIONS], extack);
+		if (err) {
+			qdisc_put_stab(stab);
+			return err;
+		}
+	}
+
 	ostab = rtnl_dereference(sch->stab);
 	rcu_assign_pointer(sch->stab, stab);
 	qdisc_put_stab(ostab);
-- 
2.43.0

