Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365161;
	b=rJJtM4VhORXVCsKtTAdpwtKOENGJuv3zHtGm3CTB2ouAE7WZtPrpZ680DE0WNu6IDS7U
	 7niypgKiqdZK/8vciRGiCZdtz+sGsFv2BwBHAu5pINjXnmxz5qV4mOTrAQwchxcZNa4VF
	 uWUuo5WVOD3QYpoBOOvfIr1k6k2AsWRA8JmwagOrNncKK5L9zpmmMLcufoboDUOgyx2ZK
	 mAAqBftBmholHpGuTJ+5EWtVgB7nYS53PlTEDsu9z8VxzCGPbXbKUuzc+NpfYZaKPL+Un
	 J4l+Ym7W2288uXZxICfFRsDVoCFB+56b0fIPmFma5SKOsBH1jXItf0Mah5rFj2LNK1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=e43ip0HUfrZYMBqTFa6p7m+foQ/J23FxudUrEAPjUd8=;
	b=K3c4Ekq8BbaqcTvN8OgwC773WJ7t1K9L3xPYP+w7FpXtWlbUQDm8Ty7uZpMvpMN7aSR2
	 Mu4UlRHqutuGNlL3afWWtpIW6P9SLCeMzoFVuZfLXO5ik1kNdJbdnL05xZnGI709MzuXW
	 vyjSm6wCEL8HT1xUPdta+/I4zja0tKFCkqxA1SThPB7b13YGbG1aGXCr24PZeCGgux9vW
	 CdeoqBD+EpBRwtE3tiBveWlvC0N1L3XHfofD3C6TcxG69wwwrBy+Fhm2m2U3PBMd2K8hP
	 JQMWDF4sqDOqWusoido1yXWTKMCNHg9VldqbFv2GoEH6j7ULko34GFzQZqK6IGT/GDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NRVVtrCJ;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DF33606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 20:06:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DF33606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NRVVtrCJ
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386d1859e1cso937087eec.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 12:06:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365160; x=1797969960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e43ip0HUfrZYMBqTFa6p7m+foQ/J23FxudUrEAPjUd8=;
        b=NRVVtrCJka8ge3x9wf8NZt6/+Kxa+kJ9vZkUFvXnhniBRJO11N5cj30jeAb0uHaYaY
         izgYndKNIcwjIOOqf2dUzw0WqtVjPv78YdU5xEOt9LZR1Z3N6F1ztQkE4HO7dRO7z1n7
         V439ZGU6GN0vCHPNqJBetqWup9zSI7EKGP3RMmYyLROEWYqCaFFnXshhendtrcoFMEuS
         leu7rscmesq9XfUtVcpRU6wo24KfZCfEQCVR7sKAn6nucVcmJpTrplc05RoGDkcoFXcG
         b37LRze4rI+QzPmodS4ZA1hpvH4b6NL406mSIYDs/0YalUdZsuPRE7Wi26ZeId5DJs98
         7hwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365160; x=1797969960;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e43ip0HUfrZYMBqTFa6p7m+foQ/J23FxudUrEAPjUd8=;
        b=C231k9fnm6m1L0qURJIIOGbq9hOAPZhiBs9f9s7Q+/08EJQ0BCMgmr7StjtdY2WFE9
         LZImRmto8S62dILJ9H0SmgEr39+qYm+dU0OwKz69hW06d0SVuQWnIxktGbOn+tsZiqLj
         e/0ftvoZJ0Q7NYfgH1MqwWRLwwOgPQOcGI81V4Dx2vShBjUJ4Ofn5rtjChVkuXpCbL+e
         eRBa8uRk7zTiBR6eWyQnyTQZJkBRpOWXTc1xQO4LOwXdOJcZ9diuUhwuRkgjQj9sq9ub
         kn57wUDWNaG8Wsxi2YSvpy6m2r2sp8pno+sEe8QJD6Qeh6Kq8JTfMhs6KAN/pu8wcyjS
         E+eA==
X-Gm-Message-State: AB4q+uGtfYtEtgKfWalItNHwyaXAp8V5ycdtEOxOVNAIIglpbx8rNjRT
	swpQPFT+CAblh+X00c0cM3kREnp+6YkEf61oodpdlJWZ7KUercKfPWgZ2DEXAw==
X-Gm-Gg: AZFdTZd2Fu049gLxF48LqYR8QiXnr4Bh849Wk1Jb9FPiZuUP3p+Viww7Y/XX/hzlGMK
	Bf6cahOFRmEzmNdDhjq8+jd6WqEB4eai9S9LNlqbqj01AszVohimtAJu5TtME4gPZAR/lGAXifL
	scEZRxuTnszyvOKSAt5ZptziY3AoX7e0HmNoYq0x+qXnekvIJYw0ELqWhch0Xuy3Bz5EyRWrQoS
	aBytVA24JBDHNfHi4NJ4C8VbGp85G9J4RcDUkB8OduIwuT2cjbTMd1uPWN0dP4bP6GXidjJItHx
	0tbBPqy1eMYMgQBxHtduSpYoJ0LmcFbi/o2W406cXbhyUPF5U+8LxREj8qrFeQU2TPPGMBngoCx
	a+gzWOUKn1AA8yiIpAOHMD2eJm1EjAT0VLrhUHvQbhgxv8T1OeJlI5c8oGFXKiG1cozrCJPtYNY
	UHgLWKU1E/smvUGB9rZFy8Zs30nINoeydE+VyCs+jTgfXWSInm09kYKqF6NOKW8Iu06lyjitRR4
	5qVAEqzGLA7QUAlW1JV/uUWVkYUbeEBSVFUVA/YXe+nObXpHluKws4p1TXVdr+YBq3fQf5rukVM
	0NSvK7cCD6iuPFh0gaZpP6bJzjEylcZijZH7GTTZPG6zBXeUAYDwy1g4UjDRDGilmWynGcNuwtD
	2OPZrUP3e/+pgIBxvHWCoCSFAESXnVns16XaXkRIDoB6YzQ==
X-Received: by 2002:a05:7300:80c5:b0:389:9ebd:5538 with SMTP id 5a478bee46e88-38a53bcaf7emr821408eec.0.1797365160363;
        Tue, 15 Dec 2026 12:06:00 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:2222:bbe6:49b5:495e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm1643921eec.19.2026.12.15.12.05.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:05:59 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>
Subject: [PATCH iproute2 0/9] tc: small fixes
Date: Tue, 15 Dec 2026 12:05:49 -0800
Message-ID: <20261215200559.1930298-1-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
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

Thanks for the reviews Stephen and Hangbin.

Here's another batch of these minor improvements, this time targeting
iproute2.

Nine small corrections to tc. Each was seen with plain commands, which
are in the commit messages. No patch depends on another, so any of them
can be dropped.

1. ematch: a match that ends the command line is rejected.
2. filter, chain: "get" on a block is refused with "Must specify filter
   parent".
3. flower: -j prints only the low 32 bits of a pfcp seid.
4. actions: a failed get or delete prints a second, wrong error.
5. police: rate with avrate is refused and nothing says why.
6. tbf: a burst of 4 GiB or more at a rate above 34.4 Gbit is installed
   too large.
7. red, gred, choke, sfq: "probability 1" installs a smaller
   probability.
8. filter: "show" with a pref above 65535 lists the filters of another
   pref.
9. basic, cgroup, matchall: "handle 1junk" is taken as 1 and "handle
   foo" as 0.

Patch 8 turns an exit status of 0 into an error: show now refuses such
a pref, as add, change, replace, del and get do. Patch 2 makes a
command work that is refused today.

Patch 9 refuses handles that are accepted today. It is last so that
it can be dropped if the stricter check is not wanted.

I have testsuite tests for patches 2, 3, 4, 5, 8 and 9: 53 rows fail
before these patches and none after. I can send them as a separate
series if they are wanted. Patches 1, 6 and 7 were tested by hand; the
results are below the line in each. Tested on x86-64.

Dave Seddon (9):
  tc: ematch: accept a match that ends the command line
  tc: filter: do not ask for a parent in get on a block
  tc: flower: print the whole pfcp seid in JSON
  tc: actions: stop after a failed get or delete
  tc: police: say why rate with avrate is refused
  tc: tbf: compute the burst time from the 64-bit rate
  tc: red: send max_P 0xffffffff for a probability of 1
  tc: filter: refuse a pref above 65535 in show
  tc: refuse a handle that is not a number for basic, cgroup and
    matchall

 tc/f_basic.c    | 5 +----
 tc/f_cgroup.c   | 6 +-----
 tc/f_flower.c   | 2 +-
 tc/f_matchall.c | 5 +----
 tc/m_action.c   | 4 ++--
 tc/m_ematch.c   | 6 ++++--
 tc/m_ematch.h   | 1 +
 tc/m_police.c   | 4 +++-
 tc/q_choke.c    | 2 +-
 tc/q_gred.c     | 2 +-
 tc/q_red.c      | 2 +-
 tc/q_sfq.c      | 2 +-
 tc/q_tbf.c      | 2 +-
 tc/tc_filter.c  | 4 ++--
 tc/tc_red.c     | 8 ++++++++
 tc/tc_red.h     | 1 +
 16 files changed, 30 insertions(+), 26 deletions(-)

-- 
2.56.0

