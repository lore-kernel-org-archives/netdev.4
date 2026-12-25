Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798191597;
	b=fL6P6z6z7G4dTkbLHgDS0aaXo2zwrFFqUNumLpDAYjOWbkS+gS0UrdqaftZUP5+9DQ8/
	 WkR8ZmFQBwWcJevAMiD/3hLBZiaU1pekEbqZI2bueH1iTktSxvI/v9ZMLXk+MOuSeM3Jg
	 FA3PCJL7LBo7mh1WBVbA59vDhZ1tAsV7R0mSdurhYTf9pBsArhlOInYnKk2Ch3AEc1bb0
	 Cyaa7L1e5+cd9kM5VMyUblBoc27mR6/r0sMAxqbbbiShLGHebaA/ArlUHwQXGQ96Z2z26
	 fzqcOeOFHfONxCNwRxqCtbD6s4zEjmBCBF7qJleiI2LkRdNf1488ynj4XL+qfUiW14g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798191597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ZNii6OojchNs4Vwu2IFXQ0H4z3OnuR6GNmkSE1eUB+M=;
	b=1ezL01JQtih47TM9yMgAIsAAAsiHLRRM5DUDEkpdro1qPJ/C3iu9I6HVCJZguwjOjqOY
	 x29cKVaxFCZOKYhGzQI2ofHSTX3fVqkY3Mh4BdTX1ITjE+NDNNltftznB8fDWSpQGxmgY
	 aV3IRE0fb/ocIr+mDZTfIm4ZNFlrjWjX0I6K6lkhAiXQMub5WqpO9ddqzL0MYN2bZevz0
	 E8MwNqDi51pQsNYkFN8kWXv803hEjINYQdFGjbYsluJx/JS1aw7rTBw3pBw7xoXpq2pMV
	 awzTWFXpLCE7Xt4X99O0cTveYSSs+zF92OarrhoiGKUwrdk5vCPThNe1gtzAmTmUTAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L627XNxT;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEEA4606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 09:39:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEEA4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L627XNxT
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso2010951b3a.1
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 01:39:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798191596; x=1798796396; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZNii6OojchNs4Vwu2IFXQ0H4z3OnuR6GNmkSE1eUB+M=;
        b=L627XNxTH+OUCe1kP2A/+BOR4OZHfvVNNfcocrT9Pkm2NeVSeH5793tLH9OYioBEK8
         oYQgH8B1IGMPmhb+mAcqkeYAvR1Rs9afM+CBmGMSotqCfA/rnoQl3hD+rZ9HupBZohrX
         cl+ee2W0rGfKQAthK0TJ6s2aNzMQuIbSx8T6rDvsw5Sucmig/LhpJRrkOSp934o8cO1N
         8uIqozIUTc+ApUFOA4CHdcxbmnsrPt5x00kmxxJ5G1Krn01MLOcuXSrqnWPr5SHtwqwX
         9JynUYtSZnMXwrciXAK/ii0jUAtZS/baxeWfYYlzHCsX28B6uYWEDeqztUy/XUIIRuym
         X57w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798191596; x=1798796396;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZNii6OojchNs4Vwu2IFXQ0H4z3OnuR6GNmkSE1eUB+M=;
        b=OWFJ4Qbb35jx2JazTLDRxq23d+/irsqOrfIuuPoXeFV8yZ59FKUVe2t0mGCbpQJfZ+
         HaW4JfkZbrVC5RNhYOC1a29dhyDNqCYHvJEYdlhKxw696lPlM6/ht5d/eQ8lgj++SYpk
         a35bvsVHn5P79FDt1fy97uwmgTP378qAWghridTJJ/H4BhzXUsg8gdhcE+uQ9rAinaEg
         346Uz3VZb3ZS4neO126KIi+vdJAIjQXUA/KOSSuymGgdaGLjrdiUamHs6TsYpIkqDrm1
         7W3fCqX+onKgMZNKN3pD/z0FiERobjVoG6eRA7mDlQfGId+TzUvjv1KZIJl3/Y0fn63k
         0eYA==
X-Gm-Message-State: AB4q+uFFRdRJou9s1+Bmt9QcDqwWAgceYSD7zRBZoKamlkvp6rKRhJxA
	lRuGvXsr4CJzgHdAgoo/p2ri56ALH+kD7oBqcBMV64MmbrImEQA2jBTaotOqI+B+pBTFOw==
X-Gm-Gg: AZFdTZcIvcqqMw0Vdm1iWKEVJs3/ygoWBl4P2VdIn7ooUSCQ+0GIWnSnKwK7UdYc1wx
	KNK58BZhc8VcBOcva3LDjoDmx7SRvmgC6uXxAsuNtonojZjntrQepkBkQLHjoYHjOy3HYuozOk1
	X2QBm53WjsK7k6k+gee9pGvKgUOuyHCzpih3RRzH8Dzg3ht8zVCc+BamAx6rbszT8AE2GGFN4O4
	cNk/5xSMforrd4A1U5Vaxl8iC+XUQjKO+DvYOXg2riqqUpdjgmBCNNhjAaPDS19dXKT67BTR4kN
	I1BQBqpChxOo0Hd6WKYVKz9GHmc9mEjq9zAWU7YxxsBGkjpieTvYgrYcQmKb4OVNkq89xKKdV5e
	PIlVokLzQjEI3mo2YR/H/zKc/4/JbuGKFSrKd6ZE4NBYYN+A99m+mtu/Lex5jNO3E/tGgE5hLk2
	kW1fC0g5vpSEorkybln5kO+8f2WMYxUVJnuNb3Jm9ccwvKr/qAsoTS80/Uf5xdR/dGBVd1mVs3n
	ridhbS9uM8y3Y7nOgQACEoRQlV1oOEIeDFN2gGbEh9tcsF7YsZwwneWvs0uZoZOp6w7k+Q4rU+w
	9416aEw1uhulB52pZQVdwaLa3WMKrkMyJvvA+maVn3yq6Dt+a5rLuQbFyq8dVMaC2feZz4Ufboy
	YfCTysuDyF8+V9nJqEv9ZgyR+cYllCQdBOQVw4UufhxBBNg9zPK+2ew7JsURMFvY6aEUv8esH6P
	MfKpjfbnJwgEJas624SMe0BziReAYePHLBrJqmNSUehE8=
X-Received: by 2002:a17:90b:4d05:b0:3a4:7195:ecba with SMTP id 98e67ed59e1d1-3bbbb4892f7mr5440611a91.20.1798191596107;
        Fri, 25 Dec 2026 01:39:56 -0800 (PST)
Received: from DESKTOP-4GB49L2 ([124.70.231.58])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm29682041a91.10.2026.12.25.01.39.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:39:55 -0800 (PST)
From: Qipeng Ding <goodmandqp@gmail.com>
To: netdev@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org
Subject: [PATCH net] selftests: net: udpgro_bench: use IPv6 arguments for TCP
Date: Fri, 25 Dec 2026 17:39:24 +0800
Message-ID: <20261225093925.1144-1-goodmandqp@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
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

udpgro_bench.sh runs TCP, UDP GSO and UDP GSO with GRO benchmarks for
each address family. The IPv6 block passes ipv4_args to run_tcp(),
repeating the IPv4 TCP run and omitting the IPv6 TCP baseline.

Pass ipv6_args to run_tcp() in the IPv6 block.

Run the original and fixed zero-argument scripts with a stubbed
namespace driver recording the arguments. Only the fourth of the six
calls changes, from the IPv4 to the IPv6 TCP command. The other five
calls are unchanged. This checks dispatch, not benchmark performance;
the actual network benchmark was not run.

The issue was identified during data-driven white-box reconciliation
of structured protocol data with open-source code using AI. ChatGPT
assisted with source review, the fix, the changelog and the isolated
dispatch test.

Fixes: e87f53b4fab7 ("selftests: add some benchmark for UDP GRO")
Signed-off-by: Qipeng Ding <goodmandqp@gmail.com>
---
 tools/testing/selftests/net/udpgro_bench.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/net/udpgro_bench.sh b/tools/testing/selftests/net/udpgro_bench.sh
index 54fa482..2efc1cd 100755
--- a/tools/testing/selftests/net/udpgro_bench.sh
+++ b/tools/testing/selftests/net/udpgro_bench.sh
@@ -79,7 +79,7 @@ run_all() {
 	run_udp "${ipv4_args}"
 
 	echo "ipv6"
-	run_tcp "${ipv4_args}"
+	run_tcp "${ipv6_args}"
 	run_udp "${ipv6_args}"
 }
 
-- 
2.55.0.windows.3

