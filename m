Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514870;
	b=5smgV7HMJg0gZ/oy6IEkYsvbiwvmuLbABfm/hhfpwwud4LkktVOrieiW2uo8eV8cihGl
	 Zf86Mkn4tQvZ9KnY1BASjVCJlL9a6Wqe085xCBfpu11eS9M9xYWuA4/x/DV9gkVj/aoHQ
	 8wWxQBFLmh8w1WEow12YTggifVFXTRbrFvTlHK0FZocGOCwqbKNUVLQ4kttcmPHTLzccW
	 hrHzTwSycnX3G+nxCH9S/elU8Sj/vPacBLv7EGHuc9w7m+o8Dw3WxyJB/vnP7ooBhOMIN
	 cW/QQ3e+GKFl0twHWpec/pRaoskq2Fnu9ETTmjzKStB/Qxz1aGOkRudR9RxTuZ+8V8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YbHFyJfohemSg8QpFwhUWXBCCvJ9KHXFEykPED4wE1o=;
	b=3MX7BEh0+eSVC3sLKP0YY8vUOwvsf0ZcxqUcys8xjhIeV1xQKn0G+uV/mYvYrTsK0+YW
	 f1gdZDNkbE7svAx2QNqXFUfkJr9BMKHdH+1nCXt6Jtwc0dFSphruRQIdqlfhAf4uNYI9w
	 RZbcPH99F9SXh+tG0FQw9DqVOXrP48VbIh1v77ED/f8jlKZQB1TRWINHC4oU43bNDpqL7
	 gr7MigWFM1N7FMM99RKOrUDJNaw2PS9DV6xuszh4+vr3cTBjkjN6b0OCRlrkOoazIDlko
	 f27FGW6ZCypgUqHH8WMd66j3hEkZsiKtxgvX0niIdmK3k/3E6KwBYTAuOFuI0RVFxzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=OUl7hUFN;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E622606A685
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 13:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E622606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=OUl7hUFN
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc28257948so6271035e9.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 05:41:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797514868; x=1798119668; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YbHFyJfohemSg8QpFwhUWXBCCvJ9KHXFEykPED4wE1o=;
        b=OUl7hUFNrp+RaQu5GBP+kbsr1CYDh6KIvZmXH15MdfvxBuK0hfok0Yw0ARP5s3M+ap
         5ZefOY0suCN9l/7bJRHU91o2FTkXn9WsABxo8ExSqb0XDMrZsY6gUpnGwJz3mCSf1hyB
         ELmT3E1kI7AyDhKsslqp4IK6BgmVT1CXIexZ8cNPjNImvhEJZDxw6CcORGhzJPlcMMee
         uZpYZgbrwTDw9NulfhG7ahN+793c+I7B99XFpJ8FiKq56TOtjOtx8nYEwd/uvfYy/jPI
         XVj3kfXNjY9wxUIBOiT+R03eBst6VxFjCOQTUFF55AboNvE/kgZKGHGhRmBY42Iy/400
         K1cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514868; x=1798119668;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YbHFyJfohemSg8QpFwhUWXBCCvJ9KHXFEykPED4wE1o=;
        b=gITMZA7XrAM3LHxMThrzofwVUO2v9u+4BR1VemYDt8Y0VcjDaHFpyPEZhoPsGEiBek
         UCsPVyxqUxzswSwH/3iY8pwF8n+/zc0n+fR7uYbMmnAMAVL8HGA9JJr7U9LMUeoQtFTN
         I+xIgg3i95hM9n3D9/043va0zrdKXd8pNxbUZQ/4dSn936NAdo9H47wgI0j7oeu5DOwi
         N/eHtj91CXkReKkzkdpXBKqgLjkJzskzMPm0ByiTAJDdnXHGYg1rgZfNsdPTV7Ybm76n
         QoFp85ey8yDDhYDhG25GXxyg8u5PP+QcgLL3njPu/phyJnnp+nHddh/l6PunyQ76jcnP
         uY1g==
X-Forwarded-Encrypted: i=1; AL+hErEhw6ujYWVS2+k67MsAbHKO4/jCZo1o7Ud2+6mHmzDM7m9A3/xlI5MmLok2fLPIvTgvYsyeHGY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHrnWTn3K3Eg6phg3hfGfaAYxRkJB4JMblX8GRfMwnIjp4mUhD
	gk0wWgSmmhCsxdfi8eRSKonxikEWfU6O+lZFOgyWNBOsbgAIfson4STcJ9RTG8me+Co=
X-Gm-Gg: AZFdTZej3a4ZhgdxEIoZFhv5VGNQhnyQd4ICiRzPH4Uq55kmt/ZOTbGEhUu06fZJGT0
	10FROoyFW/J3EVrWU2IUIizB2z+mFDnbDWlXeG0YEn/ISXR7aI86X5mG/HFtiB5HJiMqIfBpbfI
	3fhbrz17nRM9XpF4ONFk77sB+4gPalAgXS8jMx6u19te5ilq1+c12qVT8WG4GogHp8vEEdCSYMF
	/QWNagaiJDV5JbFHQeOVCFkN90BPLZ4j7gFZxVJJqlTltJgBAEAC0Jua3OxoZHoEZEdIfuayGKU
	eTygFKcIsANjUyRBhRKxMlfxldSY/KVJ47IEjYBYDdEsVSxUnd78sAhYTFfhzNMl08Y9nrXruR9
	qzgiEtJ2WkGQHDJixo8zyI/cq7MaiRqGnGYhLJjcGSseaXodYGVskYcqBBU2qzcEAGgdp/9vd9Y
	3XQVDw9ppl/28UkSDh/aX42InrMjzGX1pek0lgkDPNyWz711hInT6e6K2jDrfTpDU46bdrYLab8
	XxJjzdr5jrgdQMnLeD+gEgUggQXpZD0ugcocZPDjy/W6dqPID9yS4bBeEh5L7IK4bT0+JP09sfU
	OXPGpWQ4VKP8s5I7tdaCAg99NTmf6gxK5i8QrLN5CXKtyUqENNIgGC4Nf3LMVw6VajsTDwqr
X-Received: by 2002:a05:600d:82d0:b0:4bc:3a6a:9578 with SMTP id 5b1f17b1804b1-4bd9e0fb8cdmr35000055e9.33.1797514868332;
        Thu, 17 Dec 2026 05:41:08 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bd8977c55dsm219848175e9.3.2026.12.17.05.41.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:41:07 -0800 (PST)
From: Nikolay Aleksandrov <razor@blackwall.org>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Mykola Lysenko <mykolal@meta.com>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Nikolay Aleksandrov <razor@blackwall.org>
Subject: [PATCH bpf-next v3 03/12] bpf: skip unload events for programs that were never published
Date: Thu, 17 Dec 2026 15:40:53 +0200
Message-ID: <20261217134102.1002987-4-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217134102.1002987-1-razor@blackwall.org>
References: <20261217134102.1002987-1-razor@blackwall.org>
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

Programs created inside the kernel without going through BPF_PROG_LOAD
never get an ID and never emit a PERF_BPF_EVENT_PROG_LOAD record or a
load audit message. Releasing one through bpf_prog_put() still emits an
unload record with ID zero.

This is needed for XDP multi links, which install an internal wrapper
program in drivers that hold and release it with bpf_prog_put(), so
every chain teardown would log a bogus "prog-id=0 op=UNLOAD" audit
record and unregister a perf ksymbol for the wrapper's runner.

Only emit the unload notifications for programs that have an ID.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
Notes to Sashiko:
 - No Fixes: tag for commit 69fd337a975c ("bpf: per-cgroup lsm
   flavor"). The ID-less cgroup LSM shim gets the same benefit, but
   this is deliberately not tagged as a fix.
---
 kernel/bpf/syscall.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 6d1045593e66..d6ba137eccb4 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -2521,8 +2521,10 @@ static void bpf_prog_put_deferred(struct work_struct *work)
 
 	aux = container_of(work, struct bpf_prog_aux, work);
 	prog = aux->prog;
-	perf_event_bpf_event(prog, PERF_BPF_EVENT_PROG_UNLOAD, 0);
-	bpf_audit_prog(prog, BPF_AUDIT_UNLOAD);
+	if (prog->aux->id) {
+		perf_event_bpf_event(prog, PERF_BPF_EVENT_PROG_UNLOAD, 0);
+		bpf_audit_prog(prog, BPF_AUDIT_UNLOAD);
+	}
 	bpf_prog_free_id(prog);
 	__bpf_prog_put_noref(prog, true);
 }
-- 
2.47.3

