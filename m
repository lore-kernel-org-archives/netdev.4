Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365167;
	b=fkBAxBAAx6/05ilStINH1l+NyeJTQtbNv6WpQ/KTX9+nHDZla3kIdwdulaWq9PhUyoib
	 k9EEpvHkjxnu8LcSNuBRX1wVexBuNINJ6YOhW0Lyv3r7RRtdwhOwagSqE5lvGOf3alXAL
	 MpmPQOyr8u0u9XC0gDY4gwhp15o2VaHsiycYykPbHst3By42qEJw4LKXHToGaLh566SP+
	 zNkACiHRkaXjMlSW9QwymlOicLgJd45ft0r6VLU7P/BAicJ1OFfDPokowe4mPX2q6lVNR
	 S4EFO2RRz5jTyeWVkAuzqhyekob5ioLni90/YXUEek1vBKiIASAigX+1rALSqiKDpmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sYJCLVTPujORMPsuRzW8IjneQl/ptjBc7KBB9X6JW9I=;
	b=rFfNHb8tqaT7BFdLfbMBOOpF6Z9YsHhojnXQqowIgxOo915FvHPEQWeJtYARRr67mnsw
	 jBTlT72XB903T3NIfvzfEtyfK5dNYYu0kXuH19ESv8VlziEpBHcHJ/B8hrAnr3CO4l8+V
	 uyk/Fr2/t5W8imoSqVlZNRcGcdygxTYdfZqblYwEGx2bqt8bqlor26fOlAbYnZqcSBWx5
	 5ahyMzPZbwYAjWAgQeRSN7OP7mDHaSERTZU7kyQcPElUlhv4y0cvVGgw20/pdJfcC9Hbk
	 nEl3sTLPJNsLkbcuBCb2nYb5oOWH6Mp6EhY+t67PmMnaXadZYzPEEfLhDu1aVws/JpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="x/BBmEYU";
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A31FE606A339
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 20:06:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A31FE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x/BBmEYU
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a2a394335so1696199eec.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 12:06:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365166; x=1797969966; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sYJCLVTPujORMPsuRzW8IjneQl/ptjBc7KBB9X6JW9I=;
        b=x/BBmEYU9fctjiOIFpttvbdt/1Jiaih7qOuiDfa6oFOEMkuXqG/8s9dY+0FimbmpUq
         bl0ApTINX1iK+KI9bhkGTOwogowNBU4GqUOqKM8MB6f6MsB91N8IyV4CIis9e7RAPi8n
         HdFputTb5cLMeSugp/kziaYRQSO/x95agnAIFpD1mOL9/cw5/SI8Ic6B9XeloGkeOGze
         K57Ptzx7c0Hlk2teP/gwCsJbZDZqbFG+Bl5rWYDJDlMEVbjt+ETr3f6zXFhSKyVLLbxb
         slp/Tr1RPuq72br9tR8R/INesaYgMONF9SZ9oFANkHjpX6r8uT07b8DU5GMUqTFS+yJB
         Jqew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365166; x=1797969966;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sYJCLVTPujORMPsuRzW8IjneQl/ptjBc7KBB9X6JW9I=;
        b=tNfNnJnv5Hr/UY5YJ72HogNMsiS1c4VyTtJlrz2YLYc+uvIXBaB2kMylltW6uYynKe
         dB916dNPDbyyzXFIpB4EiGG7bQ805Dyy5XalWPBcAOH4p+e7duqUJXEIIbFfX7aLYynf
         WUN2X0wuA2VfYXvJJJFEfUKqTiCDwliZeefq7Y4H3pbLr8KA6gpkaUHVRKOe8lHbfeAY
         TnXq2FBIAuEl8ljHHL0Ql6Hf24j2VsNZ8kS6ax2vLsM7POdmGo864BcvoY304k9CYspY
         djnaSR0blmvLRJvpPaIbAoyQRBtCh74IqwsPmTCHVezDS/C8cN+FFyXSmVJJ+e41x9M0
         +S/A==
X-Gm-Message-State: AB4q+uExa0FBavfALaHQ/FSlCFCreJ8pSyx0Vwe8jljDDV8rZiB1v6gJ
	WoaaQX5pnDD+nKIpy5nCd4MXYObQxUWhmB+fNKaF8YLVOAdpnk7PUiHfR3aQnw==
X-Gm-Gg: AZFdTZf5xEyfg6WZ/2sz/GKMV7B7J738EdkFvouYJcDzPrvEgZ6YyzuJ0AIqhFNLFSV
	MRPjUqN6kffvOQYfqkM0N8PdKG8U46iYE2oj9BCOsj+QmUFwF6YGV4xgqNW51soA71nw6bdEDQc
	nSbjOKb4SQDjS77Sq2CzXniXyVXCdoV70IA7cqHEtzhqSdBQkoPVlJnnok9gneQnBXihm1/GdP9
	opWdx3Ham6R1WCCPrFGy2HjKmtKK94+sEdduxfEMumiuSBlZYSXTp9CIR1pZqUo8bkca8wHar0l
	e9ogawAMGy1yvAMhAYg2I+OZMiEB5tjbaebmG+cqsNGav2gS8lhJ9XFM35tq4dIiDjri2GSCGlV
	dYmdGbh5xNhp6Gyr6b1Cu2qjUoZep9tscWbI+7rwi4Hr8kgGjWbDgbI1V15ldG7b0eG5rLRi4vI
	uoSZ50pemTM44Ci73tEhXwVwGLBXExsKNbYsRqFM1AS2jOVgxqRq4KN3I3ENWIjVSNWxwf702yT
	yCpu+BnRtqtFcOOWwNYMNnxAuf1Vz4la4bHDyf8CeWIuqAlBTXA+IHoFzt/LfzML8CNDPFfiYxR
	xCSA9TibMwc6FcAPsexw9VtUJun6vBAxpw2PSWJjpTbVZ8TqWRwn9t6OSuN0jmXYiw30l4n+JX/
	6XsqWPiqvkYLBEhPIjEboN0opDNDI0N8H6AggyK9S9FXL/g==
X-Received: by 2002:a05:7300:2202:b0:386:a3fe:44de with SMTP id 5a478bee46e88-38a5446035emr551141eec.28.1797365165559;
        Tue, 15 Dec 2026 12:06:05 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:2222:bbe6:49b5:495e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm1643921eec.19.2026.12.15.12.06.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:06:05 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>
Subject: [PATCH iproute2 7/9] tc: red: send max_P 0xffffffff for a probability of 1
Date: Tue, 15 Dec 2026 12:05:56 -0800
Message-ID: <20261215200559.1930298-8-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215200559.1930298-1-dave.seddon.ca@gmail.com>
References: <20261215200559.1930298-1-dave.seddon.ca@gmail.com>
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

"probability 1" installs a smaller probability in red, gred, choke and
sfq:

  # tc qdisc add dev lo root red limit 400000 min 30000 max 90000 \
      avpkt 1000 bandwidth 10mbit probability 1
  # tc -d qdisc show dev lo

shows "probability 0.915513".

max_P is the probability times 2^32, converted to a __u32. For 1 that
is 2^32, which does not fit: on x86-64 it is sent as 0, and the kernel
takes 0 as "derive max_P from Plog". Add tc_red_max_P(), which
saturates at UINT32_MAX, and use it in the four qdiscs. A probability
above 1 is saturated too instead of wrapping.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
Before, "probability 1" is shown by "tc -d qdisc show" as 0.624995 or
0.915513 (red, gred, depending on the thresholds), 0.610347 (sfq) and
0.000762893 (choke), and 1.5 as 0.5. Now each is shown as 1. A
probability below 1 is sent as before.

 tc/q_choke.c | 2 +-
 tc/q_gred.c  | 2 +-
 tc/q_red.c   | 2 +-
 tc/q_sfq.c   | 2 +-
 tc/tc_red.c  | 8 ++++++++
 tc/tc_red.h  | 1 +
 6 files changed, 13 insertions(+), 4 deletions(-)

diff --git a/tc/q_choke.c b/tc/q_choke.c
index c1f0128f..aaf06aa9 100644
--- a/tc/q_choke.c
+++ b/tc/q_choke.c
@@ -156,7 +156,7 @@ static int choke_parse_opt(const struct qdisc_util *qu, int argc, char **argv,
 	tail = addattr_nest(n, 1024, TCA_OPTIONS);
 	addattr_l(n, 1024, TCA_CHOKE_PARMS, &opt, sizeof(opt));
 	addattr_l(n, 1024, TCA_CHOKE_STAB, sbuf, 256);
-	max_P = probability * pow(2, 32);
+	max_P = tc_red_max_P(probability);
 	addattr_l(n, 1024, TCA_CHOKE_MAX_P, &max_P, sizeof(max_P));
 	addattr_nest_end(n, tail);
 	return 0;
diff --git a/tc/q_gred.c b/tc/q_gred.c
index 956fca97..38ad474a 100644
--- a/tc/q_gred.c
+++ b/tc/q_gred.c
@@ -264,7 +264,7 @@ static int gred_parse_opt(const struct qdisc_util *qu, int argc, char **argv, st
 	tail = addattr_nest(n, 1024, TCA_OPTIONS);
 	addattr_l(n, 1024, TCA_GRED_PARMS, &opt, sizeof(opt));
 	addattr_l(n, 1024, TCA_GRED_STAB, sbuf, 256);
-	max_P = probability * pow(2, 32);
+	max_P = tc_red_max_P(probability);
 	addattr32(n, 1024, TCA_GRED_MAX_P, max_P);
 
 	vqs = addattr_nest(n, 1024, TCA_GRED_VQ_LIST);
diff --git a/tc/q_red.c b/tc/q_red.c
index 45e37e56..d07de4d5 100644
--- a/tc/q_red.c
+++ b/tc/q_red.c
@@ -171,7 +171,7 @@ static int red_parse_opt(const struct qdisc_util *qu, int argc, char **argv,
 	tail = addattr_nest(n, 1024, TCA_OPTIONS);
 	addattr_l(n, 1024, TCA_RED_PARMS, &opt, sizeof(opt));
 	addattr_l(n, 1024, TCA_RED_STAB, sbuf, 256);
-	max_P = probability * pow(2, 32);
+	max_P = tc_red_max_P(probability);
 	addattr_l(n, 1024, TCA_RED_MAX_P, &max_P, sizeof(max_P));
 	addattr_l(n, 1024, TCA_RED_FLAGS, &flags_bf, sizeof(flags_bf));
 	if (qevents_dump(qevents, n))
diff --git a/tc/q_sfq.c b/tc/q_sfq.c
index 5ed1ad07..e43409ed 100644
--- a/tc/q_sfq.c
+++ b/tc/q_sfq.c
@@ -188,7 +188,7 @@ static int sfq_parse_opt(const struct qdisc_util *qu, int argc, char **argv, str
 			return -1;
 		}
 		opt.Plog = wlog;
-		opt.max_P = probability * pow(2, 32);
+		opt.max_P = tc_red_max_P(probability);
 	}
 
 	if (ok || red)
diff --git a/tc/tc_red.c b/tc/tc_red.c
index 700a9212..14548568 100644
--- a/tc/tc_red.c
+++ b/tc/tc_red.c
@@ -44,6 +44,14 @@ int tc_red_eval_P(unsigned int qmin, unsigned int qmax, double prob)
 	return i;
 }
 
+/* max_P is probability * 2^32; a probability of 1 does not fit */
+__u32 tc_red_max_P(double prob)
+{
+	if (prob >= 1.0)
+		return UINT32_MAX;
+	return prob * pow(2, 32);
+}
+
 /*
    burst + 1 - qmin/avpkt < (1-(1-W)^burst)/W
  */
diff --git a/tc/tc_red.h b/tc/tc_red.h
index 3882c831..2ea36c6c 100644
--- a/tc/tc_red.h
+++ b/tc/tc_red.h
@@ -6,6 +6,7 @@ int tc_red_eval_P(unsigned qmin, unsigned qmax, double prob);
 int tc_red_eval_ewma(unsigned qmin, unsigned burst, unsigned avpkt);
 int tc_red_eval_idle_damping(int wlog, unsigned avpkt, unsigned bandwidth,
 			     __u8 *sbuf);
+__u32 tc_red_max_P(double prob);
 void tc_red_print_flags(__u32 flags);
 
 #endif
-- 
2.56.0

