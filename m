Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429029;
	b=QtLCO5tXznFqRrqOHugHcTfPkdmY1k57nB34vBEUye01Uhol1HnRW2f9tZsyec2L85eS
	 VsDSJ4ouZ0bQDSBzFw7XxDdr7iqw/RTX7aRXHAADzyc5TRKACTGRMAESc661pa1XnjADR
	 h2iX69F6hPyhErDsHltbf79m+ibK8tByscXNqLHo/sI/zBNJQWxvPyKyq1xixd0GtSbhW
	 6W1H9VT4JuaDruVjGgvq2mYWxYHjfjWUdomRyxqgwazPbtOHMW4JPfjXJg4KIaiR6dXTQ
	 1pOrunuIC65fLgAmrj9mqrf6Z/w/7mPu7b4MmAfk/95XwHJuNaB2MW5qyS9ZBKG4Aiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k4UB4KiJWqnpRf7gSiDoa3iOlHZ7IZ7AGJhzywvwJLI=;
	b=igFL6lYAn2C1VY5hYrONY40MNvqITZtO+I6Zij2eGUzSYzSQvZj+GvacAWaiwR46ZUVs
	 XUXAGuHwljNdNJmDMBBiRPfedzmWya98caIwbsh8bl69Yi5d40WDQ66D9r0XdFRU03mUd
	 /P5qlpuG7qbP/6srCP88QLVgYutS4IzrotvjvHir8IDTWB2p4c81NNdiEviw9CkJLUBoA
	 RTyonIos84lJXOtsywYheOjydobUioTpN2TSzb82qpni5X38hUi9AZS+SRKZMOY1aI+el
	 mYG6WX7nt3hEG/vKjvMNJkGINOt7OjGYLOuFCwsP9bKFyZV4GtkSM6LDqzSPisW7wXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ormDRhX+;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 357AD606A321
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:50:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 357AD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ormDRhX+
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-382afece6d8so479278eec.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 05:50:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429028; x=1798033828; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k4UB4KiJWqnpRf7gSiDoa3iOlHZ7IZ7AGJhzywvwJLI=;
        b=ormDRhX+gyqpkCfu8slmtGLsl60deBNyhn+jwOjCxFnXxd07/8fBdpX+mw0Dg7vfLB
         +FPvNKJR0oI9rO7/SC4TGKAV3FhDKjxT/vszB/4Gwb915Vz5L0fux1rrBIGP+ZBVdzxe
         g88kzc97UG/+zuB1BnMOuues9fdhqy4aHz1ZLQMddnTtREaK1Ga5dIb2135h0kS/ZOiL
         /8/Qu53YMaQ/eXik/Qq3xS8f0vQZAhhGxl6RDFfyis/id06N/8Gz3vy8jYLEnBxgzxo3
         lYAnv7l6SvgPhv0Xh7IvY652Qqj7wLsrfrkmXUrSR2cj0sLknADf0uOc4vjIcZM7sMj+
         Gp4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429028; x=1798033828;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k4UB4KiJWqnpRf7gSiDoa3iOlHZ7IZ7AGJhzywvwJLI=;
        b=DQr4JzZj8U7cMBb6EgQoZ6FJMuR0MYGbQAoEOwgloFcpeQeYz26rjyVJkCyx+FACJ9
         bJUfKJKfGky4HRhAKZVFT/0sggomiJZy17pYwimFufbTzqebkwH68Bn+9ODMv9DY+VcV
         cv6HGOLTyQFUGUxQta8xEccseaChxpio0Ppoifleaf75kQX8qDxI6ksvpJtpFdrhQY/X
         sSUPPQQpJOC3Pj8RiKJwAuh6dWxIa+iJEaHxUazgPXAjBaKQScsRM2Ut4R6JQrF4OXtB
         djzV8CWKU4vn3CdSNQgwGTEZiC1GVYLJUw6FtOaCTsUYeRud6CjrQYwMEm1yIvwI+BTA
         5qug==
X-Gm-Message-State: AB4q+uHUAzzr6PNGK2XG9FyxHfZpJwaeubn3rIw0vdf+qsqLjK0Y8okL
	NMAm/b3YJu88QBXRdSmpUAk1b5G5TP24QrIc7TVnx+MPEfjdT6bDY+zLkxzkfU2a30k=
X-Gm-Gg: AZFdTZefQeBkbMmiEtYhEFOxaLz3TWCgwhDM2ByaR0t0x8dVEuxzq8CrHthoRiJQawJ
	bJPhB+ssNWBmgmpYF1Kham9um4RqE2c8LL9/j9Yxiie9KKEHAmCDDbVV6gB6qL0/k0cDm9Kc4sK
	0R/h6hwHUR58fJQW7PyVJjz2omOAwtWRWnDUpWdEofR9WGzSk+ggetH/chutwMVh29YLEfUUXbA
	3CdHDg2YYnWcwsYrRyLmv053Diz0Ye6ymShrXjcyDAfhh5dZwMmZFny6kmlo28+qM8zgCcafpsO
	/9TjHy9soWOhN72RY0GaAi+xpajvQLmsQ+TzhqOAX017sSmP/bezWMNlwu0YWI/dCC+87qtM2jc
	GnDc9NWy19ubfldD66XXaAly4fudP4RDTd87TCo+/9rMH9a9btFDMwpqPnEMXLDhAMxXgLKs2hA
	/qtIwkC29rnYuvp75/6KTzWXspmpjHd5ANnW2T7zV/pmxOvYk9OWVL8nNIh+Yt87tPA26ia7wFD
	PdvAEixIgusnXzeTzU+05I7EhAE1VwQwMMgKpc+QbVewcmlLi7TB2yrhTKudIeb1Qanr6fpMmGP
	9Pwyyugt81OSs+NlDvv4d+5/aK1Jwscpsb82bQAorLf+6Dd4q/3ssA==
X-Received: by 2002:a05:7300:53d1:b0:38a:41c3:a969 with SMTP id 5a478bee46e88-38a542fbcbemr3523724eec.19.1797429028103;
        Wed, 16 Dec 2026 05:50:28 -0800 (PST)
Received: from DESKTOP-6D59KGG ([2605:52c0:2:6740:be24:11ff:fed5:81ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm11785499eec.24.2026.12.16.05.50.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:50:27 -0800 (PST)
From: Zhou Qiuyue <n0ps1edzz@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	davem@davemloft.net,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	ipsec@lists.linux.dev
Subject: [PATCH net v3 1/5] net: core: wait for late dst device RCU readers
Date: Wed, 16 Dec 2026 21:50:13 +0800
Message-ID: <20261216135017.742-2-n0ps1edzz@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261216135017.742-1-n0ps1edzz@gmail.com>
References: <20261216135017.742-1-n0ps1edzz@gmail.com>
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

Route flushing replaces each dst device pointer with the blackhole device
and drops the old device reference.  Readers which started before that
replacement can still be using the old pointer when
netdev_wait_allrefs_any() observes the unregistering device's final
reference.

Wait for those readers after the reference count reaches one and before
removing the device from the todo list.  Recheck the reference count
because a reference can be acquired while the grace period runs.

This placement addresses the v2 review: the earlier grace period ran before
the final dst callbacks and therefore could not cover these readers.

OpenAI Codex analyzed the public v2 feedback and helped prepare this v3
revision.  The author directed that their DCO sign-off be added.

The five-patch series builds in a W=1 kernel.  A targeted QEMU test passed
100 iterations of IPv4, IPv6, XFRM, and device-unregister churn paths.

Fixes: ca6854799069 ("ipv4: Batch rt_flush_dev() in netdev_run_todo().")
Fixes: f12d2907992d ("ipv6: Batch rt6_uncached_list_flush_dev() in netdev_run_todo().")
Link: https://lore-kernel.gnuweeb.org/netdev/179584815675.3135.5910244068046256837@kernel.org/
Signed-off-by: Zhou Qiuyue <n0ps1edzz@gmail.com>
---
 net/core/dev.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/core/dev.c b/net/core/dev.c
index 4697b81..7c40554 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -12064,6 +12064,9 @@ void netdev_run_todo(void)
 		struct net *net;
 
 		dev = netdev_wait_allrefs_any(&list);
+		synchronize_net();
+		if (unlikely(netdev_refcnt_read(dev) != 1))
+			continue;
 		list_del(&dev->todo_list);
 		net = dev_net(dev);
 
-- 
2.56.1.windows.1

