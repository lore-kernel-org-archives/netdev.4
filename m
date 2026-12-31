Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798690476;
	b=qASCIZiFIShGsKqnzkel7wS5sLhe7UcXuGJcigVQKYfdySd5MZSpoVkHaOfmnQHGwTJ+
	 4qknJUU5Z7kq1KbAVrwcZlBqFX/fZgZiAqw8C9ELW1F56j8m99VNsvnKPyi11I8lQeQ88
	 OUKD7IZ1VBM1z298Jtl5xzCPkveNxK90RSy3I0yiUbHLrXYWK/7HHo2gRebJksj80re1y
	 b7Lqpby9LujD+fm+L3DNnw9WVZ+aZIHS1vJwetEjXi2PnqPcxKabv13IoAGSmvm3C9D2U
	 5IFNwEBxWoh8RJbgPPgC4LbukE52Yu0CE6JnL4BKJiWcMJaYs9uIMANgpZB0rED3CYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798690476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=AiaKqBTdIcpbPXJqDKVXZRtsHiOAcqZpKvrcV99MPH4=;
	b=sYnFQRnptMYeGFZOQ2RVet2hQBHMu0ZLocWVkCT2qd5Kc0KAwI+y7zahPvV8JcTeP2Ip
	 tuP1wgdtUnxzUskD7UslV6TcJ+Br/d5QKNBus5CXdOOTfgkrRPbAU+v41G1Z/ajpP5LF6
	 Yrxv/YqR0VM0fLYWooxmN7LCjjjY5Q1wk5L99JlKalOkrCe3E1IOUyNJZK1STxOAbsuFA
	 WovDvDnZNIAlxjj7Wb7gY4Vav4TIfEglhKLWE6n6ij0CvdbDsVkr+ibL6W9InoUf7LEhE
	 VIHlFhM0lIH4D1IMwh4G416tRl5Bhs7tVXx+lXFElklfQ+ThBCCT0/dEH2sBpwbV7Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H+C17bZM;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A79FC606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 04:14:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A79FC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H+C17bZM
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b7e7436bbeso64562357b3.2
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 20:14:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798690475; x=1799295275; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AiaKqBTdIcpbPXJqDKVXZRtsHiOAcqZpKvrcV99MPH4=;
        b=H+C17bZMl/EQJdEwQuidirw7bqWlfVRnpmPv9C+lRIrTOz2rmqNUskhhgtB4Ff7qrO
         VQ3Jh1XoHFEUI5Rd5wXUf+wlv+YwV/mojZYsvHgHNthbeP9W5IMkZQIaVRuwWpU1OE1r
         sXGarVjNfLTQK9tyDA0jJqL5ZUbwutINxHymgE3gKHH0GrOd1H3CQ0bB0fnpQqvKJZl4
         TvjlrXzKi80MF6FOz5uCBgkaPJ14V24DKEXzTPvHV0DnqP3cbVjy2m31H0zC5jYZJpR9
         GEz8HHk/JPqgq8Tqr8iqA22iocnlJktpwgNjgY3k0GRz4RVYy46EsvV/Tbvrjsz9m+Xg
         19Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798690475; x=1799295275;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AiaKqBTdIcpbPXJqDKVXZRtsHiOAcqZpKvrcV99MPH4=;
        b=cw9WA416U1X1TbDH7styfupagyU1i8E8YwmxsCm6oYDKKX6j7zvd0ExLRR/PWFIrih
         pwTiYAbcLQ6Mfr5xwg23aHTV5FhN0W6nmMXfUaV1dIKtWhtuTdKWThvIqCya4Y3wloxl
         dNN4mN04yLeKZAvGprMb0YQU8x5KbkTbS8zsoccDZO84h8M7cU3sJTempWODwiNpAAWI
         Ih1QlNRNYGItKTFeOZ4/HKL59xwKh0PZDU6/Gz8Rey5cIxQCXFEXBGqFvpa0WvB4J04R
         pLfAive9FQ0vl5ng53OLyfNMlf6qF6FalWRmM9nT2Te0NIntF60Bm60PlAh34rAZo2mh
         7JuQ==
X-Gm-Message-State: AB4q+uHrAuyXQO75wG8TW/8hs/LE4z19bEjwzdd3BngdXuDr26mqEd9H
	lrc8c+TIZpT/wdOKbtq+7nSu+1mxJ0elLqEDW7gprK9axPENwmhRLlDb9zAETZNN1GGbCA==
X-Gm-Gg: AZFdTZekNU9ityp1rksfs8VLFgD2nGXEpowkX0fd7g9PPYTB/vJ3fGLvA+i9Kfx1mCA
	xMhvyXBwdFLwmD00qo0NAuGX3NGxIUezDuNvWwwjiWg9mocqOzEptstfmXUbcFYeXdgd2PKWuLP
	RjKqZaXkinaEJQem1LbLYKkWjqrGKkKQUpzTgyEfPHdglXSyHLa5WLIfpQLhopc7UDvdmPJnsmy
	uSoGHcjzTm4qkO7HE6KaLbH6PskXThn4WTcLr8c1rpfnogMvNYLgtJQblDrHBfex0dwtXcJycqp
	L3l6zglVEdslfPoNxThkudI8neSa69vzVNedASPqQ+RFCorg0W4nUB0Za2AeCks1W2dh/h4HbMc
	F+2rA2J1tQqwRxPC1HDij5Qsa8Ar6jg6j2rHEi7Usay+Y0UbjwiwWKzXPPpEKJX8CZKNZ6VL455
	/z7GARnxxve/W8+E1LT9eWpyEfMgFjZNGA3+UE1GXCZXZpQgtxg04mv2pvdk9wABgXsuItXihz5
	NvpxRDKkElx1+auu6oXkxrIKgzShApDA3Ndz1PQLJPqTpDs17fNwFubT1+Ge1uXSrIBG9t57En1
	C0m99TInObnymOefkNK4osOdVnWXXBgr5bJzLZQb+gdKayUeq5wPqsQfUYUlo7QYvIEWMzLusQQ
	=
X-Received: by 2002:a05:690e:4513:20b0:680:1799:4888 with SMTP id 956f58d0204a3-6820e99aab0mr4603202d50.14.1798690474643;
        Wed, 30 Dec 2026 20:14:34 -0800 (PST)
Received: from VPN-156-211.vpn.usf.edu ([2607:fe50:0:f802::4046])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94d6818sm16646864d50.16.2026.12.30.20.14.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 20:14:34 -0800 (PST)
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
To: netdev@vger.kernel.org
Cc: edumazet@kernel.org,
	ncardwell@google.com,
	kuniyu@google.com,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	hkchu@google.com,
	Juan Agustin Niccolini <juanagusnicco@gmail.com>
Subject: [PATCH net v2 0/2] tcp: fix two tcp_mem bypasses
Date: Wed, 30 Dec 2026 23:14:25 -0500
Message-ID: <20261231041427.10745-1-juanagusnicco@gmail.com>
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

tcp_data_queue() and tcp_fastopen_add_skb() accept an skb above tcp_mem[2]
no matter how much memory it holds and both are remotely reachable. Patch
1 fixes the first one, which is reachable with default settings. Patch 2
fixes the second one, which needs Fast Open.

I found both during an LLM-based audit.

v1: https://lore.kernel.org/netdev/20261227210458.69889-1-juanagusnicco@gmail.com/

Juan Agustin Niccolini (2):
  tcp: condense reassembled skbs
  tcp: fastopen: do not queue SYN data above tcp_mem[2]

 net/ipv4/tcp_fastopen.c |  6 +++++
 net/ipv4/tcp_input.c    | 54 +++++++++++++++++++++++++++++++++++++++++
 2 files changed, 60 insertions(+)


base-commit: c7e9456f54e0ca943a63b627386add955565b9fb
-- 
2.53.0

