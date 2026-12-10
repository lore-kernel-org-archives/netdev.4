Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890297;
	b=zr1BXfFSYolIaHIoIlMPHlJozViTXCBMNYNRO3mIUwOylWHnjadGrLvNt+ZEB0FQ2mhk
	 x3xpOU3vARDQ6fFz0wBF4unLiUdO/3HpaGwi/vMDFDM631U3bOdaAt7foF1rtOZKo+7hv
	 EgtKFp84OmRqxfD++9PwlMfM7ZyZEzBzgIQUEYNW9HK780g4cNelSDOxIp0UMcDICNx0Z
	 yqWf9XtpOU/+eexfJuCgb9yjWt0FI1GN9okVHip6t/s8WLTaQeYO2G5iq84AQ1DSO9P/e
	 gvySofCRLm9JWgeGUOf4djJmS7DDe56nIoW1ipWma6almptOAfss+0pGAtPS6VfEXHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SNfTb5HIkyGzoq4F9fvBBdY6ZsNshfInHdTxcpXicRk=;
	b=BX6ioU7Su1c/r202b8vgNCr70WBzxZQmFiOPeW8YVYIMsgDkLLQ0d4eHAacsCGVT7TeZ
	 eZZjvzRA19XFvlDDte/+oIvnvNqf2zkgm9JFOANXOku8bhoPBSSB3D7T+ReURtuRqks9L
	 o6LjKQzCZdfyE+4FIYhef7tCrv7gFXLM+s+CCRZ3XXK/NCzScjXiDB3M7P5BbssUhnpFC
	 pEsR/Qatw5LGxjEAt73OT5fmQMUA4RY1oPtUdF3+z4adGEHev91kF3xih3TpCjaWlMCw3
	 YjQLxP5DlNU6GTzpqWcdRgwEIT8hpZ6GTzlxch3iMefQgC1JoMHuyoOxXxJr9mKhLvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b="Mm8/KMtI";
	arc=none smtp.remote-ip=209.85.222.43
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com [209.85.222.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A730606A327
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:11:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A730606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=Mm8/KMtI
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-9907a58f14dso379820241.2
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:11:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796890296; x=1797495096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SNfTb5HIkyGzoq4F9fvBBdY6ZsNshfInHdTxcpXicRk=;
        b=Mm8/KMtIQWaHT4wWc4vhZwugxD+eWj7t6xULUfEsbm1kCMRaYIxKpHVzak4XmenXuE
         ZP+aYbQfe05RDiOf8SVUsP1u+ig3zmYGp2Ro52t8dtOv7wpKKJ8YrtVh9pboZGDPT6bC
         U37NfoKxWtJhGn1TCXf89CkC7x1T+nRbxLreg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890296; x=1797495096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SNfTb5HIkyGzoq4F9fvBBdY6ZsNshfInHdTxcpXicRk=;
        b=aV3pGEJd1uSyA+dAIo2KPYqF1UbVepxdnEAicIIqR1k4gRlheOOSsQ9ZwJypoZVQ1q
         2TIuA0F4A54MtYBF0PobB9cetqRvO5rw0kt1Zmb31AhSBLxl/IdHSdsbioP2xokGKxdg
         O3DOx40lb0qqwHLGWzrdvrXi5qOXfddHbnqSakZth4cclUk7HI5kFoovf5iXjfWlmJgX
         AMs7gbaFHKYxiwX9HiqTH5r+AolxBbfc/EBHpbTGR2gpqbMDiQ8/Og14v12cvABoOx20
         xfPl80PKyj4/7fmnYA8YOmncPOdqsuuxVP8zp2nVx3H12liiOPM28oXJh2B7XCYnILLH
         ar+A==
X-Gm-Message-State: AB4q+uH/P3ZzCoeClO8HppE3HouoHmCTndSXFscxK9P3SVjO4GfEQRJw
	PWnhT6TAJavC+GwTheDHof7MlVjCZu6vIAetp89PdcYr1GosYGqpfyakuxyLBOlvo4kT8CCtpvo
	8TClZfQ==
X-Gm-Gg: AZFdTZfUezLCkzStDHtalf1MxVyULrrWNkCUnidudYvod4YI7jcYgkzTxQi+7Ks1BtD
	U228wmakYBf2gFut5PFueTz9uvlQ+hKDCarvutdbd0xOUxoObu0/DOZZbJqQ0N3VsiAZkZnTRyJ
	vQcC3ENbGBsJ4ZI3iYsLGA8g7BH/LJCF6qVVM4uxCzMPc4mcDNaKdXZio8Q/yhfB5FptYbWYeTw
	R/1dhBAxaHVPFI12FukiMnAzUmM3VWWTd8M8YL1WtIQaUTW1QuwBDzK3/0tdEYvWfJ/rKGi6vLI
	6B/f5/RXchk3yM3LXcucwjJK+N+0AxVkjRZWKMYsvSLlTrQ0ID0InLPXbUESBC19SyEah817SR8
	6/z0Pta5pAoOGcfwWl00ZjDPyzlywXnXbKSRt6BroFS+BwHsq5Cs9eE0vR8uumnKdWSWRpQj83+
	RIksuJnTk1SnIHV97Xl9O1eO4TnKNNJ/OrK7xV4k8DwTvnVp22+EtVqq6TZRRPrdF1dlRuxyh45
	OlvuhvpHGX16GWyQwIBpHhg8iD0BPxtr2mSSRnTURRGMfZ4KHALw06k3iuWfLwM2VAsQ6EDeCiy
	t6R9lOUbEnCDSutbwaTNWR3yf94yqdxuagrfwECJcOxIUOgEXcSxJPbxoeU6LX9apkBGW+PMsD5
	mJWDfplnoh3c8G96Bj/laxRCsBTeGY3+SFksZqgiVFo4UmJvOAvTNtXOZwiTQyrOOfCR73ME3g9
	+8GnRWyr10FQmpozpjbzd+0yUbGUZzEpzJZs5FHYgWEYQ6LywgR/ulhudXGW5UHcs=
X-Received: by 2002:a05:6122:468d:b0:5ec:4a13:8aae with SMTP id 71dfb90a1353d-5f0533672a0mr2713336e0c.17.1796890296017;
        Thu, 10 Dec 2026 00:11:36 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f05304addfsm1762188e0c.8.2026.12.10.00.11.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:11:35 -0800 (PST)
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
	david.ward@ll.mit.edu,
	shawnq1@163.com,
	victor@mojatatu.com
Subject: [PATCH net-next 6/8] net/sched: sch_gred: validate a change before committing it
Date: Thu, 10 Dec 2026 03:11:01 -0500
Message-ID: <SER-FAOP.v1.r0.20261209135118-6@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <SER-FAOP.v1.r0.20261209135118@mojatatu.com>
References: <SER-FAOP.v1.r0.20261209135118@mojatatu.com>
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
gred_change() stores TCA_GRED_LIMIT before it hands the accompanying table
definition to gred_change_table_def(). A request whose DPs count is invalid
therefore returns -EINVAL after the limit was already stored.

The Fix:
Apply the table definition first and only set the limit once it succeeded.

Conditions to recreate the bug:
On an existing gred qdisc, send an RTM_NEWQDISC carrying
TCA_GRED_LIMIT=1234 together with a TCA_GRED_DPS whose DPs field is 0. The
request fails with -EINVAL, but a dump still reports a limit of 1234.
Needs CAP_NET_ADMIN in the qdisc's network namespace; unshare -Urn is
enough.

Fixes: a3eb95f891d6 ("net_sched: gred: add TCA_GRED_LIMIT attribute")
Reported-by: shaos <shawnq1@163.com>
Link: https://lore.kernel.org/netdev/20261022144808.65885-1-shawnq1@163.com/
Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
 net/sched/sch_gred.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/sched/sch_gred.c b/net/sched/sch_gred.c
index f3d9a7252949..3afc38549699 100644
--- a/net/sched/sch_gred.c
+++ b/net/sched/sch_gred.c
@@ -658,9 +658,12 @@ static int gred_change(struct Qdisc *sch, struct nlattr *opt,
 		return err;
 
 	if (tb[TCA_GRED_PARMS] == NULL && tb[TCA_GRED_STAB] == NULL) {
+		err = gred_change_table_def(sch, tb[TCA_GRED_DPS], extack);
+		if (err)
+			return err;
 		if (tb[TCA_GRED_LIMIT] != NULL)
 			sch->limit = nla_get_u32(tb[TCA_GRED_LIMIT]);
-		return gred_change_table_def(sch, tb[TCA_GRED_DPS], extack);
+		return 0;
 	}
 
 	if (tb[TCA_GRED_PARMS] == NULL ||
-- 
2.43.0

