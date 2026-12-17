Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539287;
	b=PFNadmohPEFFB2B0UThYACy+8dyIUWHr/zFY17EHJ7AO9RlxpWiaRCaFJNICc18bOdTP
	 kGTZd+6tAwa8g+6dAJ4qX4EpY150yd55mUpxlv+Qw2P6WsP1A7/aMB0ZvyLGQGEpA2t7i
	 H1L7RkWMUA3K9tF/XOfoZ9BiE7z3YXqp2GL9tKQ6KKFT7mXDgUGN5VLzrEtGfLiy7D8eL
	 vV37GYni9DO5rXGBXL9sYnVbNicbIXxGLEKeXQXR5X2w+2F3k+fgtc9fKJDNjU0EyUewR
	 PUjkdBwrvg2PlN0CJwaTzdLyZ9bLLgWZV9IjpVmRvIyTkD3kNtIn9vjWuLkoTCeKQ4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jnFnryd+U5d308gWMb4bNM7K2Ky5jUvS5uQ3+RCR7sI=;
	b=tiR8G5SYroZiHtzsFElwXRdpoV3pk3GsXxW1J2aAV8Uf0RWIv086OpU1gfQBR+ZqCOvI
	 ZWbF+rX2YgGFgqIelMdWdEpxlZrGmRDnpiR3D0rS3DhI150a21ikA5dg4P7V1mGYcgRi9
	 ydpIggRxDxlnQ98nrh8HpxTfoZOwGa4CCpaqvAx34ODUcNQwuWsVXa1LYSoPr+iPiUaK1
	 Tuf8vfOPkFiJJFJpjvsnH7K35yWdMaf6ja7ddQYjSAILO9AVv0TJMbP7R9RYwYB4kHwEr
	 oDR4v1q/U7cyXd01bsmU1pXFB2F3C1V9Bai/epp/9jgCgaYAceVu77J5Ni3Fy6XGORw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Di9KwqQj;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50AAB606A32D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 20:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50AAB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Di9KwqQj
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38699cf08dfso1733345eec.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 12:28:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797539285; x=1798144085; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jnFnryd+U5d308gWMb4bNM7K2Ky5jUvS5uQ3+RCR7sI=;
        b=Di9KwqQjaSbqOEHHIPMCiM+dG3/wXeehoSkgbQopoWegviGZV4Um+ViRvb0XFuUMQ6
         lORt1FKPhLOqCgzRzKWuHFw4tmh0LipXFt7oNO24vzjFc5mE1bUCeE1HtA98oQal6iCs
         2Z97I36YEHtSdPRZbJEmtZ8PbpJtpyPUjZAYerDfW3xDnS5FwRnGOO39mZSr0ao6HPVg
         qxV3ZrtVeAq7HUoePgXLiYx5BOkSdU/XGz+hh1hzT9iZEo9T79eRKSYwFeBcGk6DX7t0
         VHxiUGJ7kCfyf7Vr0z4Ol8J3fr0bGlkvzpRk4LxvJr1urvxMnPAZOBwbuxc+S9FahwI6
         mwkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797539285; x=1798144085;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jnFnryd+U5d308gWMb4bNM7K2Ky5jUvS5uQ3+RCR7sI=;
        b=tvIL/7Rhcs3Rqiaguc0CZHa3S+mrieOU8GRQidnfKIcc1XW8EPlaEmXjx+83rlGZEP
         eSNBoz7RvoVAVA9tyvGfhGpRpmtG5XFPB1hzR5lWtgjR0rLEeIj/qMNBGQoQP1Wi2lGP
         qiRgX6zEfBZNeyF9PJogTBy8DS7ZTC+XRlWSd29lAvhSF3LJ1m638Prf9tr/7VmXlNnP
         fRxNk4zzqKpszlLe+EJjF/X5YcCtNcCk1pYiRwWhZJIcBA9lopQjQoCuIzqgGrKFUlcu
         I1q1oeo1dl/4emLukp0hk0r9z/lBNlFF4YyjJJ3rCknHvILDsvMHJYKByn+iXRY21wDm
         GWUg==
X-Forwarded-Encrypted: i=1; AL+hErH4/8X8+xgjaGdc1HitbqrkO9o8zteZ7jbtI2ZxKw7JLFnirwG9GnTpuJgNyZPzm+Z5cUq1M20=@vger.kernel.org
X-Gm-Message-State: AB4q+uHO05TXTCapIa8ktmuVsDK/3qxuwykHSvU6NX/ZGyqaZChQ0Vgq
	DeUOhmw9BbExuoGO82XJpsahG4Qc/ARkBPpIB+A/PrOLEwMw3veeLJKA
X-Gm-Gg: AZFdTZeW8QSGx3UH4rViJXq6CbsKdAP6b1rdbgFJsstE9BB8IH7ZUTDIWAy1eRXcucm
	Cw5uOJunaRXO3FNTMwx0eNS2vvvF9iXyHQb11wcSNPSRqs/iU+eJ/a/+R0eFjb84c/pEvqAfh9L
	uocXH7V7TzRW1AF/4nwP0nbFGsuBaNB1tM5WDXsk/lBVvtHjmXcrv78uF2JWTLD25EDjmUGL96g
	INUxLym0tVedg98h+KUJjVpDrZkCGrhwFj1FibzdSstAgEObAf9sK1HnWi2dtRKApBHVD7cLWQ4
	8GghGLOSpZYBXLJfczUcmvAWj9MbjrX0wjBt61Ok/WAcIJrKUaUh7dRJV3Yrf0szb+tSqNMbLQ2
	V0qlI7bY09nJJeJFBkjzxsd0WQxmQXv1rE77tkwMCdD9rZS7//nqjoiW2ulKgHKMCIgnIbiMRjk
	7GxoMIiyhG7fc6LbeYspRCjuePO6CKSGW+CNBR4wY3c9+LPGXoeUD5GBCo1f+7I+KW3VYB89Ha1
	LWrXYHaVVvCspYCR3/OepQRajHRMxN1vEqpc+CZj3zUeGEqco/+Tcnz2eFXERaKyk3OpvjIE+43
	KAt+M/tKQa0p8LOmY0uw/e0W4F39RGTuLL0DLFD7Od2a3/tJTp425R/AwQrekDsGq+qdlk/+mjP
	kqfsb8GDhEyhI7O8vj/8KunqAXFEkiOjOTkQ=
X-Received: by 2002:a05:7300:a59a:b0:386:b26b:d67a with SMTP id 5a478bee46e88-38a725ca4c7mr3185208eec.12.1797539284943;
        Thu, 17 Dec 2026 12:28:04 -0800 (PST)
Received: from Desktop-Devnak.lan ([182.130.250.223])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f9dcesm21462089eec.12.2026.12.17.12.28.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:28:04 -0800 (PST)
From: Beyonme Devnak <devnakx@gmail.com>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	cake@lists.bufferbloat.net,
	Beyonme Devnak <devnakx@gmail.com>
Subject: [PATCH net] net/sched: sch_cake: initialize cobalt rec_inv_sqrt in cobalt_vars_init()
Date: Fri, 18 Dec 2026 04:27:48 +0800
Message-ID: <20261217202748.8783-1-devnakx@gmail.com>
X-Mailer: git-send-email 2.43.0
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

cobalt_vars_init() clears struct cobalt_vars with memset(), leaving
vars->rec_inv_sqrt set to 0 instead of inv_sqrt_cache[0] (~0U).

As noted in the comment above cobalt_should_drop(), both entries 0 and 1
of inv_sqrt_cache[] are ~0U (~1.0 in Q0.32 fixed-point) so that the first
packet exceeding the sojourn target schedules vars->drop_next at
now + p->interval via cobalt_control(). However, on a freshly initialized
flow bucket where cobalt_invsqrt() has never been called,
vars->rec_inv_sqrt is still 0. As a result:

1. On the first over-target packet, cobalt_should_drop() sets
   vars->dropping = true, sets vars->count = 1, and computes
   vars->drop_next = cobalt_control(now, p->interval, 0) = now.
2. On the very next over-target packet, next_due evaluates to true
   immediately (without waiting p->interval), causing a premature
   drop or ECN mark on transient slow-start bursts.

Once that first premature drop or mark occurs, cobalt_invsqrt() populates
vars->rec_inv_sqrt from inv_sqrt_cache[], masking the bug for subsequent
flows hashing to the same bucket.

Initialize vars->rec_inv_sqrt to inv_sqrt_cache[0] in cobalt_vars_init()
so fresh flow buckets wait a full interval before the first congestion
signal as intended.

Fixes: 046f6fd5daef ("sched: Add Common Applications Kept Enhanced (cake) qdisc")
Signed-off-by: Beyonme Devnak <devnakx@gmail.com>
---
 net/sched/sch_cake.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
index c1652c0..ea539a3 100644
--- a/net/sched/sch_cake.c
+++ b/net/sched/sch_cake.c
@@ -428,6 +428,7 @@ static void cobalt_invsqrt(struct cobalt_vars *vars, u32 count)
 static void cobalt_vars_init(struct cobalt_vars *vars)
 {
 	memset(vars, 0, sizeof(*vars));
+	vars->rec_inv_sqrt = inv_sqrt_cache[0];
 }
 
 /* CoDel control_law is t + interval/sqrt(count)
-- 
2.43.0

