Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778016;
	b=1o60f1AlWwCDjqSwhOPUPGMCrNGirYP1PzYThJ7bmC1KETUuqoU6k+MyDvCHHqnZTI5i
	 xk6UYsaJZY2BisneaOEL+pja4UNA/I9Pa9VNIpn9+o/X72yzKUcQ4Q7BoW3R9RE+udmz/
	 AvsRriEPvktGtGVVlzgiDjqOolJU1Y1jGApyMtNsVNJXQfoNSP6IEwtZFiXZgq9T8hkGB
	 4qZPQ+LN6Wn+unIgIPj3jObxBpDdrC1GGxcZ+oI3qpMYNv08MPjecdTkIBXe/6J9XVsL1
	 0Z/y5a8rvGc7LDgyG8P5pyfRAGev3MGVCjOIgwLOY/KiLkOodSXdS2tdOlt/F0gM+Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=crylEgA4/4olQ0/tfUbSkcliVGXL2gODIuE6HXBJ044=;
	b=SxDkLe7NHIUdmWLwJPZMQ7wM6b7p7DcOI8US0pDqcM6RZ6q/YLxKQXHpIJDx6Y+y2NWo
	 IqvNhiDtsoiSKx2bjLEg9dgzH7XVbTzaLlXuVaYeu7J1GYJh2ShB/cbTDZ3SiNQ3WPTKd
	 Xw3Gtybev75Ko+Bjm34WF6e2iFuXTEWajdR11GPTl8rzrTxC1LzA7Hah7ooh4Cwzl01Oa
	 6Ayb/qinJs0agFNKVmVqKkNHyTmGMaCGFnJyA7jJRaFwam4jnFC7an697D8AuKHxOvMdl
	 OQ7ftNhi16g52yeowbz4RicnH2wX7H6wKXQsuMUcRM8igYZHcKCGmsXrmcWf3pTjE9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jmuxtLiS;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92DC2606B1C5
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 01:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92DC2606B1C5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jmuxtLiS
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-170135e43c7so534771c88.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 17:00:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796778016; x=1797382816; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=crylEgA4/4olQ0/tfUbSkcliVGXL2gODIuE6HXBJ044=;
        b=jmuxtLiSF4MJeowkDpRpjPAJdaErNfC8415W55Iz6hS1/SIMA3eSi4Hg1XlLWGLqvd
         1BJqkQf4hhOFqepO3kOSdIrUbiQRqnG/gz+fGIZGEfcPQ3i4j9AKVbkXCEpM9jCeTSZS
         5y/aQ5GHl5l6cCFZfhzhpRMDKF314OgBY8bHLqyWzT/hYPXJlhBZ5oykaOMaGUXS5oG1
         6UBbAA64ICgQ6T9EGHMbsLazYLT8vfeqbYTPwm15vEKGUY7W5VueYs7nQmX6RHetrzUe
         hATDOTj7AbFJPlU7eLXuf0LF/W8niJyAGEt0+kQiA4lEkACOtXTEtx9FRogSlpiUlkZz
         xtpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778016; x=1797382816;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=crylEgA4/4olQ0/tfUbSkcliVGXL2gODIuE6HXBJ044=;
        b=k/LI4w0kVI7swzQlX6Rl95F4ja2DzMSCTJF+Tf2E9r0Qcw+wp/RVXA/P+kS6/t2/+K
         uAbgKBpM43CZvWo7SXodPPz+JwuqUCOgql6AfRlvZxiuMZDI/MJjb7aU6+sAHeZUzBqq
         9hbqFHEQ09bbLlTQgg+NK5QP2B0aS7HEzPcyP7VYFAfLsFm2lfj3+nhPd5tewm8xlsJY
         BwUtDU8WXtmjn2M1sjdbo8Lsbb45F17/q/4pCRWAz6t5aiRJn771cMDiAEs8RuJjpzXK
         l8EnQKqSOvOPW1hCFfY6P3sLlKChlauFueGu2NDXcvSXBSheqjEIEGhjdHanYr2gjNJp
         GCmA==
X-Gm-Message-State: APuU4Z9YVO2kDr5DJbgJUmX52uC6HGiG6sm2SMLay3/6Tv0/o7bDRxSS
	CxTEdyIYcMVFU3JW5TpVKJdh/aMaiQH82G5nuKfgboOu1+gLFbK8ZyZ49EaxIA==
X-Gm-Gg: AZFdTZfUP+jHTblCwclkw322UFEVVLbsKKQ/kvuShxkh//Q9tUXPgHTWGOpjjmnxT0d
	bSo7a3avsLpt2EslpUeW0zxIu0VvFCLzXMkpFhFl3u8v3nAQc2xNfJvbK6D2QExj8dE6P1vD980
	Yarh4Psk+nzvod7XfRM3CZG2gRetJ6+ufe413GBkvwh9YTuV88tw3oPo4zW4BIyIewDeqsncRfK
	UY4c0AAYQv20eN7gTbpmyfzNFg7QghMFTPfMdhAMap/XV1K3rL4dukKRSY25fIY5HgUBjk0O17J
	238tAqiOxKjd4tsyOPVLzoAtL/S9yzJqDA3GNDiYG1bVKu1qoKmX8ALQAGi+DBGhoG0pMjeHsRC
	fAtovpdynDWi5HkMYqeNzNtktqeNLiwEEiMJjuHPp0RYmNIW50oRI5pYJFAgToaLWXEZ23thEpw
	sJySpctpgyx99NvJe8JC6jhJO7yOtmNNMQtNIfv1h72JyUFHgv2HFsxKW2qGpL/bkZekifPTXJa
	LCweHRox8d2naBLW6SWWh7mcQwogRZm8KIrq/DgmuEMCKhTpcjN06Lj72dCc91yI1HWv19KfV2V
	nhFF4E+87moHF6fyJW8M6bbiGAV9Y5PF5JmfdcNoAvEVa5m4YSRmdN4ID7suZyG7gt4rDaR7sd5
	a3o4ChabYHCa2VQ3BelrSBQ9qcWu4jNCuQVLiq44ZivWJIQ==
X-Received: by 2002:a05:7022:1507:b0:1ac:9da7:e881 with SMTP id a92af1059eb24-1b5fe89295amr877346c88.36.1796778015447;
        Tue, 08 Dec 2026 17:00:15 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:2b5b:868d:da64:3608])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a1780sm2322035c88.1.2026.12.08.17.00.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:00:15 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Dave Seddon <dave.seddon.ca@gmail.com>,
	Stephen Hemminger <stephen@networkplumber.org>,
	David Ahern <dsahern@kernel.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>
Subject: [PATCH iproute2-next v2 4/5] lib: reject a time that does not fit the result type
Date: Tue,  8 Dec 2026 17:00:08 -0800
Message-ID: <20261209010009.629310-5-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209010009.629310-1-dave.seddon.ca@gmail.com>
References: <20261209010009.629310-1-dave.seddon.ca@gmail.com>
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

Check the range in get_time(), get_time64() and get_time_rtt(). Today

  # tc qdisc add dev lo root fq_codel target 5000s
  # ip route add 198.51.100.0/24 dev lo rto_min 5000000s

install "target 705s" and "rto_min lock 705033s".

The cast in get_time() is needed: UINT_MAX + 1 is 0 in unsigned
arithmetic.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 lib/utils.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/lib/utils.c b/lib/utils.c
index f4bd53ff..7314f5b9 100644
--- a/lib/utils.c
+++ b/lib/utils.c
@@ -307,6 +307,9 @@ int get_time_rtt(unsigned int *val, const char *arg, int *raw)
 			return -1;
 	}
 
+	if (t > UINT_MAX)
+		return -1;
+
 	/* emulate ceil() without having to bring-in -lm and always be >= 1 */
 	*val = t;
 	if (*val < t)
@@ -1722,6 +1725,9 @@ int get_time(unsigned int *time, const char *str)
 			return -1;
 	}
 
+	if (isnan(t) || t >= (double)UINT_MAX + 1)
+		return -1;
+
 	*time = t;
 	return 0;
 }
@@ -1781,6 +1787,9 @@ int get_time64(__s64 *time, const char *str)
 			return -1;
 	}
 
+	if (isnan(nsec) || nsec >= (double)LLONG_MAX)
+		return -1;
+
 	*time = nsec;
 	return 0;
 }
-- 
2.56.0

