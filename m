Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796571819;
	b=Wv5knpb88tIAropc8lgEy29GhvILNzfVCqSChGhQzNuRW1LWTMPp0b4MFMlN03SzGY8u
	 uuXjNj3RRW6SvKh40ibRCUiqx8R6XTVU0fTwOlVH05R9B40Mqro6pfLdGzwAHCjmPbQfd
	 cpZbe7agzWfgzx9ANFuVZ1UCcta2swDVp8f3Ddg67KvIj44lzxPXyRrLf6sozvC3FgG8m
	 07e6aSN7oWgKXbDc4WdQNoExFWJbPW/2wu5NZwrIroRgsr2DNYtwW4QtUUNC77b/ZvoSz
	 KR205qQ0tU3NsJIJxedTt6elB3HeIW/k2nZzoLK5NesknZOOtoiGFIwVqhZS4Vy790Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796571819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jp+zDCUBgrxRzOVnzN0SLQYI68pEW0JFfkekHBZF/Ak=;
	b=i5BWG5Cj0OH9NK8tWeOMbSAvqKgoRphR53Ycf+2Nhcb05Lfdu55ZXjoBDmSwdmO8zpK0
	 dxXRsdQ66s4NyAeV94Sdt/shJLaAT0dlkU6c89Fhik0GQu8elg4Kd0hz3rzpJX4STwWx0
	 cyvlNwyaRV0cFVHkkhHmFmzXce1x8S7VDl+ehgQEANXienHYH6tCR80hsMkDWjn1BfYG9
	 +6gCFYVfrGJRPiDwY1Ab9y1OsmlasRFmbbb9w6JMC1UtFwXSL42grICftlxHsqwfxr4lQ
	 PSERi2ifj3SV0s67qDya3UVbOCG4x9x5uCvXpSqoC9UP14EjX0byyBqyHmsCuz9EPZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=Q6gzEyCf;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E3EF606A321
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 15:43:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E3EF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=Q6gzEyCf
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so1381702a91.2
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 07:43:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796571818; x=1797176618; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jp+zDCUBgrxRzOVnzN0SLQYI68pEW0JFfkekHBZF/Ak=;
        b=Q6gzEyCfqqVj9+zqmY2NzeGY7M2mP+r69kbKbP31atHzKo4i2oL0aaY48lCBjaKJ9D
         eEIykRMEfCHx5T20SbK44EMCYJrhkIHNAl9Y2OaEQA+a8mmHockqbmBqQbDKDBptvjw8
         hojTvvm/0f+US+ZzK7e9oVajEjvTupNErBvzuGWA2aHGKqrhddegqEaM/6tuIsmvNmR4
         4bmdpMB4mElXqA2ntyxC/nJyatXkhoFAiI2K6q+uoNQ5gD7zAjKVNZIyB6hgo/jG4imf
         nLJlluZZPYo8uXRP2BhdjJGovq77y6nf5bDyro+vLrJqR6GMhZQtoKZLFt2hXpFNT/NJ
         6png==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796571818; x=1797176618;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jp+zDCUBgrxRzOVnzN0SLQYI68pEW0JFfkekHBZF/Ak=;
        b=NJVwsIh31eOxr0dGHFRtTxo+HhQP7CzFqNa2MkpC8Ib8swkhTMrc8yr0sfgM+Qc+49
         J8YqRPEQgt+PV5mq0aoSEsDQnEVlCMO7k7s/v66/klcEZZZCtHCYyXZJzTclYy7IXuWA
         peHt3br/BJcFShDadofM57MsgxXMWkqxDNcbWZU3YwdHbxmEC02SjF9Qm72MQE22FHDE
         7RKX3ecFoeUT6lmiXUzi+pAp+gwL7jS67v53Mpx037XDSHBM7V8lqVoILTY4coc7QX+u
         xNkjyEJaGZ/yLo2UJToU6eUzH9Ta/ofOmAznrw+de06aQhykbV7PCNh6okflogJg7Kvy
         CjwQ==
X-Gm-Message-State: AB4q+uF3Jmg5ZU98S4mCX7w1+bl0Cu0k5j7qIk0xHCot6TFN4DAW9+bb
	KZZ0ufF8TATYlKYe44+sRgkUY7Gij5EtRU4iIfTT5fVjGwitetyF4Cxhyktx/p3HfYkgsqVqWVE
	chPQ6+5pvoVDhPppvOK4hVx3L2NpCvkAYTPdp
X-Gm-Gg: AZFdTZezOl1MrkcNuwgCQO97zNjEwQYPjWBwSIJsU8bOOZ4pLgmoPJMIYA+h5P45u3e
	Gg6FBam2PjmaUBCZ8LfpI8arL9/exNkQkgjOQnVXXBefyZi77K0rPulK8Gtg1gruSjQFiAMJlRQ
	ertYp9lCaLm+qZWdbpHxUqg7qIXwUxnSPZMUwpnjPcTUKQ81q3rf2+loViA5XCBfXqyHdDlypAk
	Qarfr0Vi9Y+lklHlC4Wyqi3ezI4zhdim8KHp7OvF/9HUz4VGj5/ziWrkr4jxhmUFEazfg62oO14
	QI040xN7lHOkeuF/fydfv6DrvZWhN8ytORWjmS9kEkWzzBFgmSwWODSKhZsvbi4qwY95lBU9c4p
	e6PSOKcdubAy5MkoBMZm8H1GnhDYq/xM6xt8KWpU=
X-Received: by 2002:a17:90b:4b86:b0:3ac:96a3:77d5 with SMTP id 98e67ed59e1d1-3b5e06392f9mr6622780a91.36.1796571817634;
        Sun, 06 Dec 2026 07:43:37 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b6166d6b8asm1607377a91.2.2026.12.06.07.43.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:43:37 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id D9B2934067E;
	Sun,  6 Dec 2026 07:43:35 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Tim Menninger <tmenninger@everpuredata.com>
Subject: [PATCH net] selftests: fib_nexthops: Reset rc before the no valid neighbor tests
Date: Sun,  6 Dec 2026 15:43:25 +0000
Message-ID: <20261206154325.791727-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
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

The "Multipath selection with no valid neighbor" tests in
ipv4_mpath_select() and ipv6_mpath_select() don't set rc themselves,
so they report the result of the test before them. Reset rc first.

Fixes: c7e95bbda822 ("selftests: net: Add test cases for nexthop groups with invalid neighbors")
Signed-off-by: Tim Menninger <tmenninger@everpuredata.com>
---
 tools/testing/selftests/net/fib_nexthops.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/testing/selftests/net/fib_nexthops.sh b/tools/testing/selftests/net/fib_nexthops.sh
index adbec51917eb..264ac202d188 100755
--- a/tools/testing/selftests/net/fib_nexthops.sh
+++ b/tools/testing/selftests/net/fib_nexthops.sh
@@ -814,6 +814,7 @@ ipv4_mpath_select()
 	done
 	log_test $rc 0 "Use valid neighbor during multipath selection"
 
+	rc=0
 	run_cmd "$IP neigh add 172.16.1.2 dev veth1 nud incomplete"
 	run_cmd "$IP neigh add 172.16.2.2 dev veth3 nud incomplete"
 	run_cmd "$IP route get 172.16.101.1"
@@ -867,6 +868,7 @@ ipv6_mpath_select()
 	done
 	log_test $rc 0 "Use valid neighbor during multipath selection"
 
+	rc=0
 	run_cmd "$IP neigh add 2001:db8:91::2 dev veth1 nud incomplete"
 	run_cmd "$IP neigh add 2001:db8:92::2 dev veth3 nud incomplete"
 	run_cmd "$IP route get 2001:db8:101::1"
-- 
2.53.0

