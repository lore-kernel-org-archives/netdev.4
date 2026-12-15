Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361389;
	b=lTlce5Wo0OJGxQT8vLLLlpZsavvHCRXDowzR9yrVEpM3ltYUSKMGcZp3/xl5Sxj8yMx5
	 IHrF0ErULD0c/lLi3eudY0jklvyAo+tlCNgLAUZN5mVoMDZ7MK4JfvBi4qNCBHs8eC8bC
	 qHAJ9EhqwNhTM/iwGMv0f3LvigCHvYyRdsUjV65zft++zC/6t1nBlmg3jTkZefAzYb+9U
	 wQepMo++eZb4tDtDUT4GLtwuLaB4ewakatI7ToH0r8T1X2119HfnyNichUh1jt9AdEpmK
	 KuRoK7C6ylOgNqm860hfw1VvEzKCXnchjHeJUGNhtW8XrS5LF0Cdz0C+BsbmvGzjoZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=81pB+7IxOj1JIFRbnFGuG+Ebf120vc1g1oVisMJhAcQ=;
	b=CL2Y7aGrSk08AMoo+4l8x9wjBM/Mavm5Wvr9Fj3IPrrS2OXhcA/BRhwvcuJE5acw2wfz
	 9fEz0xYJ7ZpE+uEacxfu7YGiOh+lsQwpuUQL8+PAAQKxnJ2wtyX/9nbErsrnCcx6SKba0
	 gWtCWCNXPQyfrpAuvDo+Jqa9DGxIN4JeJaKlbPST7d0CukNWVmEBcJAvvPTRSD5qw7qpi
	 K7D3Zv8ZGtNZLAjhgPHcE5d7/U57Ahcjhii0OlCXPFLxkf43lojJa5mWZ90FaAEhaKqMb
	 tZ1PqqKGISwJzmpTfpuFUJflY3rino3qMjbiN9QFshnLnI9ncrb4aypSl1VFdWPud3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QoRXEdbM;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3472C606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 19:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3472C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QoRXEdbM
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso652868a91.3
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 11:03:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797361388; x=1797966188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=81pB+7IxOj1JIFRbnFGuG+Ebf120vc1g1oVisMJhAcQ=;
        b=QoRXEdbM1/BehjKyypHNWFjnWMf+ax6LVX4IgHnozP9wo9Dv+yHihxKuRIckvFlZNG
         iwf0DLV641GHddOlh8wHZ5x7zxNvUqgwiwi0pibfOin4jEMhvyve4+KPZ9582LOAfgSz
         La+1UHr9LezxeXn2G7adVN0kBpm1QzprxsuH36rx30pR75nq6LPI7XwcGyf5dyAsRfA6
         0Uqcs7qZL/Wep6HpK/Pz78+76+FwSvZa37niQwuy7hA4MHjI4fdbRHLcTPRaQmsS6sGv
         4+6ZsEiJ5LGshMnyMSmQDr7Zf7RdThTX8cB0nc/KGmHiRh/FYiBAgBy2mmVHm8MB1bO9
         bzPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361388; x=1797966188;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=81pB+7IxOj1JIFRbnFGuG+Ebf120vc1g1oVisMJhAcQ=;
        b=UejupvoGluc7CSZixx1gQtW6qe3CRf+56KTWnjl5aw1IKazKjwzBM8mXWAefpQYmOK
         MKz6E2dQyXjbft1ui7Bae0iBrkjxA87OzSp1Bl7KASmO6QfBWcdNv+o8x3BJnlgpLQjC
         pHp0H9UWq0WleRKllq+KZWkGb5pXMSlvxyb0G+8a9BkEGOg0OvCmnNu1rqkn60vYFKRp
         I2I4NKkOJRqmCZLZWmalgK5CYDseteCKXN2xkdodXw5OACkDsM9lgcxTE2HgL4KIasap
         8iTZgTNT5ldoVTqoN55lBrh9N3Txi49QP6QtSUa6q3jfIeOg1+PMrneYpvK0roZlaqCX
         AY4A==
X-Gm-Message-State: AB4q+uEdzLNDbOe0nWPuL0uSxLaF8I2tBPxP00eTgms8itKlepM4WVTD
	uJi/76tfH1d+mPYgC9scby/JTlk+J/WLDehX6X0vHTYoNcuuivqWRVABlbLHdH+x
X-Gm-Gg: AZFdTZcwXeLg6JM0mPxOvQ4OK2JUhUEsy+XOZxiLqBfPQU1INxZOfYRk/gqtDIs0TZJ
	IrrYChNhfXQR+r2jfpy/Nqs06QSknzAjRCwKstzh57S8+9p5G+6bDdRXclKfbKmRRbH50zEjNyN
	06FAUYEzhWlW5P3aXcf+/q/UtnL6Vmcb1qJSgTXh6u19IwLkNU4BaqHlBypf+1U5ODlsDakHCjJ
	MzZGfRY3y92Tm6tkQ4ilLOw0hvdCy1ddKKCKSCZ6xDMX4oxBkQiTZ03wEzvmSiWUfFlrZLwGuvL
	0NUA2DCcRbvkBue3IQtzs1/EsFKnKbIz8euREY8fheN0IIChdg8r1eW+Lov8/9u8Q2ZrQwG0BHZ
	3YNjjio+1gAYXoDtuUhN42/I+jWRAkWXOt6sq/wZSbs+bfTLZWd0+tzpouvRjzUFJSMk3dMpE0X
	v7REYUmcR/Oci87sZLll2xJQ6/GlXgmXQlyT+EPvrgY9lLH/Itd6mt847WGs7MBnulQVJqBWDg+
	qxdP+q0EXINgNbJupHjh7+4kQQlckIWCwbQiaWEPNzFVGTadn7LIorakA8ixYjLbJLk+dE3+BE/
	gJ/lkFSv0Y0ydc+p5WWaCdPCnJElEPG04WEKfAY8qCQ+AZRYTHC030taTEJKl7dOgKxaD83JDJy
	D/4gbSmmaiXBqYCeoMz9I4w4hR4I=
X-Received: by 2002:a17:90b:5847:b0:3b0:a970:caad with SMTP id 98e67ed59e1d1-3b945ef6a69mr396189a91.28.1797361388485;
        Tue, 15 Dec 2026 11:03:08 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:d2:60ce:e9d8:8ac8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm5599847a91.13.2026.12.15.11.03.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:03:08 -0800 (PST)
From: "Hemendra M. Naik" <hemendranaik@gmail.com>
To: netdev@vger.kernel.org
Cc: jiri@resnulli.us,
	jhs@mojatatu.com,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	vishy0777@gmail.com,
	tahiliani@nitk.edu.in,
	"Hemendra M. Naik" <hemendranaik@gmail.com>
Subject: [PATCH iproute2-next v11 2/2] tc: pie: print avg_dq_rate in human-readable format
Date: Wed, 16 Dec 2026 00:32:43 +0530
Message-Id: <20261215190243.408192-3-hemendranaik@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215190243.408192-1-hemendranaik@gmail.com>
References: <20261215190243.408192-1-hemendranaik@gmail.com>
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

Print avg_dq_rate using tc_print_rate() instead of displaying the
raw bytes/second value.

This converts the kernel-provided rate to a human-readable bits/second
string (for example, 10742Kbit), consistent with how other tc
schedulers display rate statistics.

Update the tc-pie(8) example to match the new output format.

Signed-off-by: Hemendra M. Naik <hemendranaik@gmail.com>
Signed-off-by: Vishal Kamath <vishy0777@gmail.com>
Signed-off-by: Mohit P. Tahiliani <tahiliani@nitk.edu.in>
---
 man/man8/tc-pie.8 | 2 +-
 tc/q_pie.c        | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/man/man8/tc-pie.8 b/man/man8/tc-pie.8
index 5a8c7820..ec0d4af2 100644
--- a/man/man8/tc-pie.8
+++ b/man/man8/tc-pie.8
@@ -115,7 +115,7 @@ is turned off.
    qdisc pie 8036: dev eth0 root refcnt 2 limit 1000p target 15.0ms tupdate 16.0ms alpha 2 beta 20
     Sent 63947420 bytes 42414 pkt (dropped 41, overlimits 0 requeues 0)
     backlog 271006b 179p requeues 0
-     prob 0.000092 delay 22200us avg_dq_rate 12145996
+     prob 0.000092 delay 22200us avg_dq_rate 10742Kbit
      pkts_in 41 overlimit 343 dropped 0 maxq 50 ecn_mark 0
 
  # tc qdisc add dev eth0 root pie limit 100 target 20ms tupdate 30ms ecn
diff --git a/tc/q_pie.c b/tc/q_pie.c
index 04c9aa61..97690d49 100644
--- a/tc/q_pie.c
+++ b/tc/q_pie.c
@@ -220,8 +220,8 @@ static int pie_print_xstats(const struct qdisc_util *qu, FILE *f,
 	print_string(PRINT_FP, NULL, " delay %s", sprint_time(st->delay, b1));
 
 	if (st->dq_rate_estimating)
-		print_uint(PRINT_ANY, "avg_dq_rate", " avg_dq_rate %u",
-			   st->avg_dq_rate);
+		tc_print_rate(PRINT_ANY, "avg_dq_rate", " avg_dq_rate %s",
+			      st->avg_dq_rate);
 
 	print_nl();
 	print_uint(PRINT_ANY, "pkts_in", "  pkts_in %u", st->packets_in);
-- 
2.34.1

