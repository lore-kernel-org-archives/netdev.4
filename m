Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360927;
	b=46zkyYT6Xovu83KjjRmmmGGJxhvEbnMIZ7XdGpyg5OkS2qodnhOb3yCMotAv7i2HSQWN
	 QVgqtJEF5MIROJs1pt5mx5IhGjsWY5UCpRMIY+fL7Uk0oFGUoY9UxYQMIGb9oxcFCciAA
	 4Vnmjml276S7lm80f6L4CDfd7Su3OqzgKt9UHSgDyMpMX29A9sIgkvokFnAqobjLkehPP
	 DHrj9QgZm+bEh2YWI+eFpEkYuRnEHXd1pT7Dm6vRSdv6w7gM9tQvwXYvaThNe4i0dlC77
	 10+e+zhAslT6UFPLV04coMD7WKKVZfDMDo/5sGRR8EyFBJDcvUm3iHfH3/PRfO3gqSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q3VR/klpwhE4CcvkpTnMJ9H7vCk8WZJ/yXHwuUWWBIs=;
	b=03KcFggz4J7YSmnjLA+IYhNP+/K2J6J5CiO9SDXtTAJkZmViII/p0EIQw3RwG8qFg1yy
	 +2eLnyp1i48VBwUrRhW13yyHmnqrA8pi+7WwN0yewkivd7sAreEzERiVQ1FU0cd1NEIT1
	 LT+mon8ZxDE5wqinoCbCAx+PvfW4cB/kpjXs+ZqH87aarr+KkqZDEcKQUJ4/KN/IGX7ur
	 ZGmZT1DtyAIvN06JDwXcnwFDUJHxRLiFyiHfI2Lojqtzv/hMUbdLOkInZBvo5ImZ01fA0
	 M+EmNY5KpE7xykRcXGAxqNfA3ys8X9dmbDIkubdaJJ/eAg0sa6OJ6kGvjtDhs/9gU6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g7NQqnbt;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FC8E606A32E
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 18:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FC8E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g7NQqnbt
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso601515a91.3
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:55:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797360926; x=1797965726; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q3VR/klpwhE4CcvkpTnMJ9H7vCk8WZJ/yXHwuUWWBIs=;
        b=g7NQqnbtADvQ8Bn4eSmq1roaPp66A4v4mdEzd64O+Gm7e52ApuHlPLh8u6N5NFKx2p
         qyQ5bdxVBOGtsc0JFzTgwGxEkknmXMljihbY8Xs1mry4pGHTB8+o0sqom3hvs7pAGY4q
         7K4lWMcwMz+/kvH63+btf0cJ21fURfFBTp1N6nKifYJxq2Pq2Fv9nYAWXepSYX/smO6k
         BawC+IVVk17jT/jUd6X2M7fPG5c3ZB/rg3+nmh5bm+9xU643fjrSF00Ij5kgYdzNSlC6
         zpMtUC2/REPxM5lWpVR7jifs+SylG7ZOacQRH4Mn18lDbfJfP/guAX+bpUlmgC7uQLZf
         SCfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360926; x=1797965726;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q3VR/klpwhE4CcvkpTnMJ9H7vCk8WZJ/yXHwuUWWBIs=;
        b=NeSgY00oCIGlEfaBbDvv1qtrEh+uJo7GqOiKn3kFUz4EGAG1vsrsMeEUHtAy3yOQCF
         u8IKTfAjALNA7JCJiPsPTDCv1d1/FF+5YJ3OY/FrRlb0Ye6RGcqkX+vJklWFkuoI9ahH
         beqeDmDK/kkVnoQ3mq6ppq88RUdfQeKtGZOd/L8J/u2Wp3OBIyVbUKAGap+VOdB8kkjP
         4E2RYnLtbq0uAVof2D8sIrrD0jFRvgwowTbNIy31Z8QU/pRv0pZ7MlBImsllaqoZBgbK
         hQiLNsZ+xvPCtvgdtftXRCvOeb+WKYeCVmAGFWACe1vCyVXeU8dScmLeLmvvTLZO1hBJ
         3HZA==
X-Gm-Message-State: AB4q+uFUyr9AIYX+tsXSfowLqPvFicvpzdFVu1Sm3Msw4+vBmXVz3DDg
	VJnR3KdsEQgHwJIFC+eWEOkxuDlCxpfWDwYjSDzuHWnPF01T4nls75HuX8IST5Jz
X-Gm-Gg: AZFdTZd7OZj6I707yr1+vAqyuy7q7kI68MDkuMYlvfQbVJnaIk7qRBZhEzVkphnTNbb
	7xAW9uSoOToOIKuLi9rZS90IES/OZ5EijFrMXYnSO4WMsmTtM+dMXT/z3Xp1Sfh5VeoNdybWb79
	txRk47L8B9EgDibDptTlM+EfovomWCrrm3SqMSIO3+tss3LkrvYVfYd0e5mAQBsoTgm7KHyUJ8o
	d3HHmf0Z/qHw5mL8uPI949jmgB8wyKpqfnOBgBIkn9SdnJGGTUQUN3khakH3JIKG70bX2IULvRU
	84/kS35qe2+mZ1vq9VaG94SR398lnKrfy8g5f4xuHow1AM/4H0CjUioGyN2F8jhSziZGeOK+JJF
	WuG3bgbj469KRSObXVjGzPbrO2XGp1Q0vPKyxvxrRPEL/WC+M3QwHkARmbQ5HaYlkwn2+W4VfZ+
	WSRnluFfAsV2ig83SbLVrZjoREKCHIKAOaQCi/Yb8WCbkU1JfzJpgJLEF2YSqYaUn5GRCUVYIqi
	MvUgIxY5bYE252JntNlsKDsTh9Yaj8PfJga3xbI+46ETF29+FP1dg2EIPcEKMq/n4JOJK+6CioX
	TNd3oy2AjUu6MnS6IlWrN6ZK/C9lG186rRWe5WvOmFHHr5H2l1/nzSnYa6u4zmyQ/R6bKdI/QIh
	Z1G+rkeGhcM+kVz5gaS6L5ZNjiE8=
X-Received: by 2002:a17:90b:3948:b0:3a8:a1f6:3b32 with SMTP id 98e67ed59e1d1-3b94607e48cmr339015a91.38.1797360926338;
        Tue, 15 Dec 2026 10:55:26 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:d2:60ce:e9d8:8ac8])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c3a3sm2874556b3a.5.2026.12.15.10.55.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:55:26 -0800 (PST)
From: "Hemendra M. Naik" <hemendranaik@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	jiri@resnulli.us,
	jhs@mojatatu.com,
	shuah@kernel.org,
	donald.hunter@gmail.com,
	ast@fiberby.net,
	toke@redhat.com,
	liuhangbin@kylinos.cn,
	j.koeppeler@tu-berlin.de,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	vishy0777@gmail.com,
	tahiliani@nitk.edu.in,
	"Hemendra M. Naik" <hemendranaik@gmail.com>
Subject: [PATCH net-next v12 3/4] net/sched: pie: correct tc_pie_xstats field documentation
Date: Wed, 16 Dec 2026 00:24:33 +0530
Message-Id: <20261215185434.389210-4-hemendranaik@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215185434.389210-1-hemendranaik@gmail.com>
References: <20261215185434.389210-1-hemendranaik@gmail.com>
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

The comments describing struct tc_pie_xstats do not match the values
exported by the kernel.

Update the delay field comment to microseconds (PSCHED_TICKS2NS() /
NSEC_PER_USEC). Update avg_dq_rate to bytes/second (avg_dq_rate *
PSCHED_TICKS_PER_SEC >> PIE_SCALE).

Documentation-only; no UAPI layout or runtime change. Touch
include/uapi/linux/pkt_sched.h only

Signed-off-by: Hemendra M. Naik <hemendranaik@gmail.com>
Signed-off-by: Vishal Kamath <vishy0777@gmail.com>
Signed-off-by: Mohit P. Tahiliani <tahiliani@nitk.edu.in>
---
 include/uapi/linux/pkt_sched.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/uapi/linux/pkt_sched.h b/include/uapi/linux/pkt_sched.h
index 257c78013e12..1705f8ed7eb2 100644
--- a/include/uapi/linux/pkt_sched.h
+++ b/include/uapi/linux/pkt_sched.h
@@ -920,9 +920,9 @@ enum {
 
 struct tc_pie_xstats {
 	__u64 prob;			/* current probability */
-	__u32 delay;			/* current delay in ms */
+	__u32 delay;			/* current delay in microseconds */
 	__u32 avg_dq_rate;		/* current average dq_rate in
-					 * bits/pie_time
+					 * bytes/second
 					 */
 	__u32 dq_rate_estimating;	/* is avg_dq_rate being calculated? */
 	__u32 packets_in;		/* total number of packets enqueued */
-- 
2.34.1

