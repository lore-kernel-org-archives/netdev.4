Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796456080;
	b=LAfcIH/4ivobvW8LqerngZfMqErqHrdAWU1ATwAiRBhPneOeO7LspRVwdz3tsCImQoWZ
	 DFOq7VgvmwMH5K+yJAAT5csEok/JKJjx8J4vfISxQDp3sbAIgR+sxgpumD/ilmRV+gB7K
	 A0qlmkJ/egbLCLLBm/DfC00YEQ0rzYzE16roPVzRO172ztlDX35ron6XUjixkN5hkASu0
	 YeGTVtm8hNazBP5frhERewVNF+denpMS39AskqYrKbnhQS2kyCJg21rruXdQu1a0Kg71/
	 DUxZ6ousygVyI+oOisrsERposRgYO+g+5M32siIMesJYM8dmOUZHAWgUkoaUJCsoe/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796456080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7zN8BzmVgsYqYweuj/x2epguopQN7ZfueDIjV0IG+ZA=;
	b=kmSxJpvjEC5KQvuc6hiszZWqOd16NcBqwGU7KIPb5cyD0WgGcpuoa3Sjjdiuu2hLWZZD
	 F3kRtzfiDKCkTYFUtOCWOAe7+2K8P5JSYoeCSuCT/s6dgMRz+uiIDhz/jZrDfdcva30Rk
	 vmw+bjQFqi9qL1NBVwknrYatNUuTfRPrvXOhyWFpX+ipe4xv5Hp3UAVTSZuwElVSOtkFA
	 kMgMhfwGGLHlT4FBDMFgsb+E5jCxH3ANPdopmHIhaO1cb9OitT8HlGKT+D8xF+/PbLWOv
	 XSne8yyoeuuIgso2Nh672FxixmHR0uLDe1nLSxlOVtrvnxjA5Me3ycawPKBm2YoYxuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ptV+6RqB;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9C01606A32F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 07:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9C01606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ptV+6RqB
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce12f7fb764so269155a12.2
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 23:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796456079; x=1797060879; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7zN8BzmVgsYqYweuj/x2epguopQN7ZfueDIjV0IG+ZA=;
        b=ptV+6RqBr+mDjJUsYzUqkndDPhM/Swiy13cq80wKgyQp93Kk0DfUecXTe6VFVPPXQL
         IWcArE2VzcJ4oIHRbZPicQAlpKbbmeIX+Nf0ANEPs7qVoxYDH5z7GnzgqBilC3udBNMw
         pOxswM9fIZRSrkQhb0QGGCAQm0DtLaStrr7W72quk9MZbgtVRmls/Bu+RyXTbXlYVRDC
         RtOPbOxYM4pAHI1M7l2GS7J76a/cGsnM+yg4QP23hgXDYjtRnQiFAZrJ0LBcbMPIOx49
         0Ld787fyi1TAwZNoQYWCppRR3qLnk8OGzc2qGTfs76NcJGtZjhTKBufhrPKhPfNPF2AD
         Kwkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796456079; x=1797060879;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7zN8BzmVgsYqYweuj/x2epguopQN7ZfueDIjV0IG+ZA=;
        b=u18nqU5wzuPSUEJmmm0zhtUPpFtpaolfSnwn23to37EeArXmVjo8lfXw5mGeZDldxz
         c/PXeNshDhXiPP0Uv7gVFJfWstUBDJjGpvIiol/S9W3whUklUIhmprL6v1qvhN6Zw8S0
         aqlzx3W90ATHWxJ4oF4WN0eeIwg5yg5xV/6jRbxdhWtWfVQbjAwApxX3v5l9ESYpiXLY
         xD+C7CPuonAiIYiewCqwnJKUIR+4mGtsGQ0Elaj22758SJhS5kqKmoE6hoIjl/2l3UDl
         z66SiQX2vxpAIE26m3fQEzhhVeR0yC183jg3UM+etRd+xFvti3kL2hM+LVBVN821uH8S
         Y7rw==
X-Forwarded-Encrypted: i=1; AL+hErGcQpJBi/KI73275A5wlc+doRukzH9l7PoqvkVkK5qP+Ig6LDFhyvW6dO20B3TyzZ8Ev5qTnfg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgdN4Nw21fqMnR65By87c0GB0kMhEPYJdlFGpIVAo3YchvxBmE
	n/B9ioHl7YOJtThwLu4P9Mb1fa9IUiomUt4XSLMGQscglGQ4VWeXG2Hb
X-Gm-Gg: AZFdTZe3Bs9fJicBS+AXCygTe4RtZB3brHnxmeaPO3S6xsKxV43lxNYHyYz2X7k3tIM
	IeJU7y/tZJ6DVM9zzziw7FNn+uKh0F6oIjJ1WkDbKF620wHMxZaXZismDHkbUcn/A5JOGzkO3KQ
	PSuiKxxpH3CTbGm6IMO0mudNrI7rLJCkRx53nD/TyD77HhOe3aul9IV07jrXfyVSIBwfBLMWXLN
	+cvuEUjg7e5FuCXYciaZrN12+dChkIwrAoZA2PLbCmv0LuSOnjKLPm9xsZkORJ84u85fMwI+Utv
	6YuDlu/HfFtYwEtRa6O2Rb479cbq9nYxKdXDlts2EkeTq9ionmLh7EgetUlry7Oc1xPqw8NrhOU
	GTSDZdviQ4i+0vTnupvVirlrZrZOu+uiajBH3xKgdQF9hoBI6+50I8i/Cfs2rYNxpXkgzDD6wmw
	cEGx22wKfsuUH2Zlo3dN5s270ATZkvdvcjbMhCX5b2KPlAeNKY7UX9+Zh3apCVUZizvxiHLcGTx
	pPdIKUozEGkTQZ9C6m4jpsUcijVEsWSJ0MFKBQTD6veMSoIYNI4Cq5nPoVe/4gpUCAxDNdkH3cd
	OdT5JA==
X-Received: by 2002:a17:90b:3c86:b0:3b3:fc1f:a5c4 with SMTP id 98e67ed59e1d1-3b5e06924d6mr3670408a91.20.1796456079059;
        Fri, 04 Dec 2026 23:34:39 -0800 (PST)
Received: from localhost.localdomain ([125.81.164.105])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc37998sm7774054a91.10.2026.12.04.23.34.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 23:34:38 -0800 (PST)
From: Jack Wang <163wangjack@gmail.com>
To: vinicius.gomes@intel.com,
	jhs@mojatatu.com,
	xiyou.wangcong@gmail.com,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: horms@kernel.org,
	victor@mojatatu.com,
	mhm.dawod@gmail.com,
	esalomatkina@ispras.ru,
	andriy.shevchenko@linux.intel.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v5 1/2] net/sched: cbs: use signed 64-bit math for BYTES_PER_KBIT conversions
Date: Sat,  5 Dec 2026 15:33:03 +0800
Message-ID: <20261205073304.86227-2-163wangjack@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205073304.86227-1-163wangjack@gmail.com>
References: <20261205073304.86227-1-163wangjack@gmail.com>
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

BYTES_PER_KBIT is unsigned long, so ILP32 uses 32-bit unsigned math.
Since v6.8, negative sendslope turns positive, breaking software CBS
and cbs_dump() while high idleslope/port_rate overflow.

Cast BYTES_PER_KBIT and speed in cbs_set_port_rate() to s64 to ensure
signed 64-bit arithmetic on all architectures.

Fixes: 000db9e9ad42 ("net/sched: cbs: Use units.h instead of the copy of a definition")
Fixes: 397006ba5d91 ("net/sched: cbs: Fix integer overflow in cbs_set_port_rate()")
Signed-off-by: Jack Wang <163wangjack@gmail.com>
---
 net/sched/sch_cbs.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/net/sched/sch_cbs.c b/net/sched/sch_cbs.c
index 1c93469c56e3..cb14500a1f7c 100644
--- a/net/sched/sch_cbs.c
+++ b/net/sched/sch_cbs.c
@@ -335,7 +335,7 @@ static void cbs_set_port_rate(struct net_device *dev, struct cbs_sched_data *q)
 		speed = ecmd.base.speed;
 
 skip:
-	port_rate = speed * 1000 * BYTES_PER_KBIT;
+	port_rate = (s64)speed * 1000 * (s64)BYTES_PER_KBIT;
 
 	atomic64_set(&q->port_rate, port_rate);
 	netdev_dbg(dev, "cbs: set %s's port_rate to: %lld, linkspeed: %d\n",
@@ -405,8 +405,8 @@ static int cbs_change(struct Qdisc *sch, struct nlattr *opt,
 	/* Everything went OK, save the parameters used. */
 	WRITE_ONCE(q->hicredit, qopt->hicredit);
 	WRITE_ONCE(q->locredit, qopt->locredit);
-	WRITE_ONCE(q->idleslope, qopt->idleslope * BYTES_PER_KBIT);
-	WRITE_ONCE(q->sendslope, qopt->sendslope * BYTES_PER_KBIT);
+	WRITE_ONCE(q->idleslope, qopt->idleslope * (s64)BYTES_PER_KBIT);
+	WRITE_ONCE(q->sendslope, qopt->sendslope * (s64)BYTES_PER_KBIT);
 	WRITE_ONCE(q->offload, qopt->offload);
 
 	return 0;
@@ -475,8 +475,8 @@ static int cbs_dump(struct Qdisc *sch, struct sk_buff *skb)
 
 	opt.hicredit = READ_ONCE(q->hicredit);
 	opt.locredit = READ_ONCE(q->locredit);
-	opt.sendslope = div64_s64(READ_ONCE(q->sendslope), BYTES_PER_KBIT);
-	opt.idleslope = div64_s64(READ_ONCE(q->idleslope), BYTES_PER_KBIT);
+	opt.sendslope = div64_s64(READ_ONCE(q->sendslope), (s64)BYTES_PER_KBIT);
+	opt.idleslope = div64_s64(READ_ONCE(q->idleslope), (s64)BYTES_PER_KBIT);
 	opt.offload = READ_ONCE(q->offload);
 
 	if (nla_put(skb, TCA_CBS_PARMS, sizeof(opt), &opt))
-- 
2.53.0

