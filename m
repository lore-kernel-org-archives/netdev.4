Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330666;
	b=xUgvWP3Wfs43iULd7NedLUKR1hWwnzPITKyWVwQQa+xGJf8hN7a2Vn5/SRravmGXHHt0
	 pW8Gg7hXfpzNvu4qrnz0LUra+Uy/4AOPqz9bRpHkghx4Y1WWWnqIw0Ci/TABstFWn//Q9
	 e4hbZf5Y7DJVaeMO5uKCtMqZQytZZG1W2cXrL7ZfWvZP+iTUdRYEP3IK6NAdeWFAMQ92i
	 hvhuekDhNadyjMos/YG4QgNAOnqLc1NEjWLNuztqs9H6cLPOuASpcl7xwIsWqsJlbGVwq
	 obiw0glyrbqBZhu7wJ4oxAMrQ7WQPxM19I/M0taL5g0LoLpMg0iFmD0RS+4c7I8DqNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5hjiAOLb7/ar3SQw/1xGpaP2LibkPFBN2bzllJmpTms=;
	b=nl6VBj3VNxYYYDx5HUNoN90zoYdrnTjY266fVFF1b4wIIMFpyUQTNHcDut1+svDQbE34
	 UoJwoHy5MpbrMmnSpp/Jz3xZc5Ro2p5OxqpEi5zj25jZftknjARg8KwbBkII06ui3MTfN
	 qNo6VjNAytHJg9TlzkgocRGoge9wU00yRgNltcjgB6n/2D4bb8OmKRiKGaS2/qWlSnXfZ
	 mVcN2XuH7KgEq3guCQ8AN+liJKBsOW0qjW2L15pQNPCcik85lSovHSD5EUu1m/P3jYQtE
	 HlGvGM+fmDCw9CIKl/or/sYoMaTAxKsXC4W3mRtth2TSHijakolDFim8PZGZQt9+Hkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=uspilbet;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D94606A326
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:31:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24D94606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=uspilbet
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-93f2049ea7aso40986985a.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:31:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797330665; x=1797935465; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5hjiAOLb7/ar3SQw/1xGpaP2LibkPFBN2bzllJmpTms=;
        b=uspilbetC6LAA6S7CD/vtWSbi258dxGr2MZI0Qrf5TCNrgJh1Uw2o4gt3s0s0x5aJX
         WVvL+WfVy3npN5iu1CQWYmOQqLbqQPa8ISJw0Y/ItNKnD9lfyi4dgEpP7OqVRnwdU5Lf
         r5jxo16gPGOC+Fk0mY28DbeLNseArzLhOsQ+M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330665; x=1797935465;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5hjiAOLb7/ar3SQw/1xGpaP2LibkPFBN2bzllJmpTms=;
        b=WyO2a5B8ZYRoQULI3ChsTMpw/HC/7cxhFAAK4e9R3WFgZd911XtP6lvNF4Gl6lS6kH
         36gGAh9weP0A4dG8R/5ssnCYm3yP4cQSPqFTnj8tQn8eKZR8MryeUZdORGrSdehmW00z
         u5tRrKztnwG6rAIyDZ/7mNGgfSEKdMNAIM1+kBkKrc9W/xVVhjzhVg0hKFYTtqFIEqz6
         f9gjxzpwNdc4Bt9gbRT0z8RK3roSdog1OXi/xibfaCIVTpRPfYh7ou8gEiTvsjCVYNNI
         59JRlF8AvNtml7SdMuRoHOgqIzbXWDoNMqtUng2KgFmfHo4sUSS2wggmX6eK8a2kIGeS
         dzqQ==
X-Gm-Message-State: APuU4Z8UtsSfWfERjzm1djH9ZeaphDwKx/KcwmIDinwIBGabs7gVr2LF
	+5AV4tyYBFMaMoEaK0fFbjcHxNOEpvgjnge4zMZzNkvmbuwJgqabXp4Yo+MDlNwmEtbSd2MUemL
	QzrXAnQ==
X-Gm-Gg: AZFdTZe89s+6z6HjTL1wNozB9oYXKYkzjRIK45ic5kpaZV9HqUwNsgXGG5KtfJSW94J
	sKsUSPyZx89d3Oz53NDdlqoaEN0EqU9XxrXDQF1qvewE8B0ngHSktDvXVe+PUb7JydIhGRCfuHa
	slx+1ZifT13X4U+LO+Zl7MfTqIVlVhA6BKAU3A96ZwhmQxi+z5BDxU4OV9X87aNMDIygd1ZmGFx
	XL/UfZBQukyVEZGVbBLta50me93q653Z5qEoTuluIQ96CkOq88k856JWgovjc9Hd9lkOSs8Tc3l
	5STKPGRe2s6ndrzvoouKURnLLJMQgYLeS7P/Ez1YXerAIFwXAQXFeDZf2AWYNbzljDjtJNIbjLO
	jkcfPB6hYCEQXqEj+ypBnHWdV283qucaTCo7EF8qWxLOV+/WexPJbFkIf3VaxSSR/Ao+41pbP9G
	YM+coL2FFcwCpp4NJo+66ghbuOEbPhfqqQ8UyUYe/Ul5Q8yUmj033EcoDmTJg/eRR2zm0g4+ToX
	7KOp79iSehzrbV7FcuGZpyRlrKXoSpOKAzkXLVgY0sP8LypixvOtMLQwQbTzhs5otGGQZfVxXxW
	x4feB8fss2XW7eslS22eMJIw31H7T2Ul8JwNXGHeU/O0qY6iFImfgJ0YTDs5Kolvp4sAoILRGhi
	/DXIoRIq58gUQpaykuKoAg35VDjvXRZzF8s1KeoOIxHRwSbTUyI1y6qauEHk9UjCBp+5XJ9JqbB
	tD
X-Received: by 2002:a05:620a:29c8:b0:94c:94f1:8425 with SMTP id af79cd13be357-94c94f196b0mr1150903285a.55.1797330665094;
        Tue, 15 Dec 2026 02:31:05 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2f21fdbsm84361185a.33.2026.12.15.02.31.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:31:04 -0800 (PST)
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
Subject: [PATCH net-next v2 1/8] net/sched: validate the size table before a qdisc change
Date: Tue, 15 Dec 2026 05:30:21 -0500
Message-ID: <SER-FAOP.v2.r0.20261215052557-1@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <SER-FAOP.v2.r0.20261215052557@mojatatu.com>
References: <SER-FAOP.v2.r0.20261215052557@mojatatu.com>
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

