Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655668;
	b=mobg/XM4HvqMeSuhEAiukr80uHTMw/GcusDlOcaKzxrFlBK93kmpy46cBSpAv5D+JTW+
	 dEDtVB2jCevzETCNzM30PAqFnJdAjLmQzOw1BqHRNrC2wzah0CikcJLFrHZ2AZu7ejxj0
	 FgywVrIY54pf36YcpREdIYURT6Ztj4Id9QjDOyk8tTvYhWuhglOYVWGDynJhrCqTPX55p
	 Sql/WO3KyTZfvX6WFDmpyEwundknPFfOAZ6DMCZDb6pyIkCHvVXoWD/O7wGls1UHVOt1R
	 1BnveiYaHDBlaequg/1H1L0xhlscN7WqyzxBOlnuJRjjXQ2GMPkfiuncyNQSuJn5g7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=663jbswjo8xnidY+UYuI3OboMAa2Wju50/l2lPeTvI8=;
	b=MYarUrdk3ilTDWahiSrMPzZFnp4m6TqJarjCWYnxlnon+77OYMPhtiEoXYw3FtBYqJGC
	 SYW/7FLNNKhu53VYJKWFg5vHzSKfvUZPVMj287kjbBBvZEnFsdANi2Pfr8BwdKEk7mTSD
	 QhCkgDvmOq2ZNFwkOpNKmw7FZM1fCz42Z22LE4xBM2otJk7f9quBhwHA/JZB1klA+YaHo
	 HRkEz9rmDPJ+5mGxm9twkXXwbVlOP0la2Q3PS9Ybn+v8UgercgohWg13qlMD1MebKUz85
	 6L+3BT60Y0NCTe/s5/CWqxg4eaJCAI4yPhN1K7CMpYYlPduJZIm9/5iEpwqCdFQBDCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vjq6pJV1;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 272B1606A331
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 04:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 272B1606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vjq6pJV1
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b9893509f3so798434a91.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 20:47:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797655667; x=1798260467; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=663jbswjo8xnidY+UYuI3OboMAa2Wju50/l2lPeTvI8=;
        b=Vjq6pJV132CvJ4uOhqUbks2s0jxzl7plUZwz8gY7U9c8N8T4o6cV/jjA88Eg8+dTEP
         KD/FZTifFdImeDKqzIhsae6KVm3EoPg5gpAq/r3iDt0k0KjjWtbr+cO59HEXFlQuo4m+
         k74uZns3HkEgS5eIz4cbqvbEtgUOaSj6ZgKPWcT3vvAdQKP4b3VX2N7zSAtj//F18ceG
         cFPjf44VI5ZI5VsDCJl8s4omto0MxhhsTl/5Tg2SlJSu7vq+IzAFwAE3Td+hNEEK9aFV
         AeduNkENdDcLf2QYDXbTY0N+fEZ75X7f4QV3F65WC+jkOhJkhMfpLrXtWGtB+/1ZoOJS
         I3Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655667; x=1798260467;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=663jbswjo8xnidY+UYuI3OboMAa2Wju50/l2lPeTvI8=;
        b=fLOVB2s+Z3jaSqoByznmpx/FmTAR2TuWJgUNGjlH9BcUdv8oSdBC+AH+OQozXUODvI
         VFYcOwp/HniOgcOJm56qpaVhHEKn4tYPduCUZmYyHmXWkgLAYew6SLeDsu54BD7BwgHr
         LpkqoT1q+oTfWWuB8ZhE8b6aTJyF5XRpV9jZsgIVd0cnnJXBAbCCKc5uLno1vztCFlEc
         6D/avfXyqD3JymbP/v92eAfQcnyuCrvfLcUmFY7FP8HrM0gtfUsXzOxvTLyaFJvy2PUv
         CUHeQJfh+PIGEINVZAk17WjQNvEi5u5b13ctUR1RB5lFEmreQEhcHOjYkHqsCGstGfM0
         yWMA==
X-Forwarded-Encrypted: i=1; AL+hErHtgNJRti4ZAWxQrcqbDaAX0RNBCETg09ekzBUJnpQtBdmwFYqEdfvfAnzJlSR5beI2dZi2kbw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvxWb3Kb3QfZDVzIckf3fa9u8gqfwQx+Dm1WkE+tNpmWFeXPbG
	LJ53U9FHcT/8Bs/BXqBXBdLzed7+mJWb7PL2XMqpFuAupQk/U9z0LPCh
X-Gm-Gg: AZFdTZcmaWWf0hpvSUa6TGFTarWcCBvP3/e1V8ZhVcT8QoU1PN/wLXuOIyiyZq4BXr9
	1wdCX7+4iX58S5j+OBABeBvH0HFQ5n6VnD7Wwcf2ZKUtVKeNPsM/pNioRpfukO23GTB+HqMCYGI
	PBFPd/zgOSwW63XjuCkrAb1GOj8uTok8X18Z86V9DbnYUUNb5ifuSUMmIpyOFs4cImZu78ZYWV3
	ah13MgKY1caWoXCwe+fb/JZFD9ZQZwnV4Ee8XwvSM8W9NQwsKd8WfGxE7Itf13QVo8OBWsTjfiJ
	M1SVZk4w76qvcgXCMP3l0mryUrwzN065kXUN6YSGgClnfTOmoU4D8LW+lPNG/TJTBxIWeVCv2mQ
	70ZcV4U2AmdHiNWSxBophDF7FtI2CVT8VKOtvzeP/Ap87U7LCemYUggtyo9hJHcHUadApMjMolI
	D5m/ssRim70JObeMYS51oHnm2GiXNE2gsK3xlr4ulq3mRe3AqfuK5z1n2dJ01+t4WgJYbuRmVhH
	mfBZ1qeX8lX8ogHbX5OkeOD+w0IhFrJawt6ts0lA3iJUba49XV2/wmIz+uiRTLg9gOtUVr3ZI64
	9a/7kLRE4O7e0LV7JOigHe7qUwJd1jHRAIAH5RkuNZtjzcVdG8seogXv66St
X-Received: by 2002:a17:90b:35c7:b0:3b9:4bf6:4d6e with SMTP id 98e67ed59e1d1-3b9b4492330mr531376a91.63.1797655667436;
        Fri, 18 Dec 2026 20:47:47 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d156767sm505872a12.21.2026.12.18.20.47.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:47:47 -0800 (PST)
From: l1za0.sec@gmail.com
To: marcelo.leitner@gmail.com,
	lucien.xin@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: horms@kernel.org,
	linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] sctp: include the last complete chunk header in OOTB scan
Date: Sat, 19 Dec 2026 12:47:38 +0800
Message-Id: <20261219044738.3926117-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

The out-of-the-blue chunk scan stops when exactly one chunk header
remains. A final four-byte COOKIE ACK or SHUTDOWN ACK is consequently
missed and the packet may receive the wrong response.

Continue when a complete header remains, while still excluding a
truncated header.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 0ead60804b64 ("sctp: properly validate chunk size in sctp_sf_ootb()")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 net/sctp/sm_statefuns.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/sctp/sm_statefuns.c b/net/sctp/sm_statefuns.c
index 6a4205d..c319a6e 100644
--- a/net/sctp/sm_statefuns.c
+++ b/net/sctp/sm_statefuns.c
@@ -3799,7 +3799,7 @@ enum sctp_disposition sctp_sf_ootb(struct net *net,
 		}
 
 		ch = (struct sctp_chunkhdr *)ch_end;
-	} while (ch_end + sizeof(*ch) < skb_tail_pointer(skb));
+	} while (ch_end + sizeof(*ch) <= skb_tail_pointer(skb));
 
 	if (ootb_shut_ack)
 		return sctp_sf_shut_8_4_5(net, ep, asoc, type, arg, commands);
base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
