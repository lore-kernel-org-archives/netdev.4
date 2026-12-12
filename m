Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797108109;
	b=ZbWYKIodjsiq73vwI2TVpG9Xqupz0C2/EnsKFr/qdNcrE4qou9KOJVm7vckU4/b3gIse
	 lxetJxiSv9kT+XigUQovzvCX/0arYikigr/Op0/BHmwZcBqkNnhzXweUnE42i0UE8v6jT
	 YLNzEH3ydKvlAwQgS85JWhurynFnNeO/m/PB7+V8pG9r6tWKTg/2NokyLQfDxJt3gA8ip
	 AwbGz59EuCRvaSAboP7WdN8QBFps14qxSKq2B1J7jlT36LALEbTfel2pqWG+Y3ohzALt9
	 0X1XGl5Y8jhx5e01hM2BwjU4hKUEmw293aApv1DkbqC6yoDCjuL9EfKOYv1KWHOXHKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797108109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+0l2ySHPcNpWOWTlzDfp58YBTe91bmz80qvz0w32Wug=;
	b=NhdZKCNxp/ztUYWD2GXz6u8VN+uJXBkNADG8XMhVO7RKesuWBLG1eHGdUchRp0tnvhe3
	 DHBERswXF+RnL0WqXs9gHJh6DI0lThgT/xHHkmQCN6HyYD1v+9cs/0Porst5MVuCCpF8/
	 BF9y9Rj+L+VaTmRv0xerA8cHyMgcGfHKGQb1NRHEO2NTKhLE3oMuQe67BVU11K6M+/8NR
	 ps8+L/xlVMRIRzBIZNIdmaog2K7+Cr1FUlCpxMv4WoDR7EKekVBAwEJmxyw1mAFTb5jl+
	 9nnUiEZuvLVSXwmJ08htL5o8LQtjsyFYkeYu2SPu2wc2pQQXVrxg7QShpPWXHuo7Lzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E8PRA2Zk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83F91606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 20:41:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83F91606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E8PRA2Zk
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55e785b41fso190860066b.2
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 12:41:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797108108; cv=none;
        d=google.com; s=arc-20260327;
        b=RsETSzbbMudw5R315NInQ3eQEbYfn0m4v/p5LlP4pnaY7tsZGJ6jufUSaNiHVL0Hg5
         ivumFHAtEGTmrI37TjdU222GyarAN7ondaaAjzkN4eZ1u19upvlk3xDzZ572m96h8pNG
         k9SFh9kMbAVtOzH9Ien3Uki2dXbIt0Hg+Gv9d11obsUzhorKKhNZZkD2xuOLFAOwuJEj
         lDYhdSJEbPDNf/82OUAPPqWEXt9rO12To38JW/1vtBcT+cx3i0R6lBnlY1L55+H3XMG1
         LNudJND/yPJKpOL0g+K8FY2wMLCtPrWpfr8NLejlywbHIRtMXXJm42aMxRsHWfoNxZlG
         7hyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+0l2ySHPcNpWOWTlzDfp58YBTe91bmz80qvz0w32Wug=;
        fh=Di0PkrWFqNRygqs6Yy/qJvSx8pg1boq0Hkjm2f3KUmI=;
        b=NAUH24SVhoDZcR1R3I/ErkDi8j30d0wa6S4g2fd7dP4OX0Hy6xzvPV+StmP1w9tBC0
         OcIoxIGbnxe6quvf1qcb9IKCfY4kWTsL99Aru6QV5zfQL4Y7yUfH4LPmyq/Ptjwevvtr
         ca9BVUuxPUnG9q3zb/WCvVaRL7jROlrcSYGTenZuy/0coDGxuPowir0RcaN++IWz2Y6a
         oIjN8KMtdwv5wOAbuKCdVZm2oQIjDorpNYY3VQ9gBhoPL8h+a8o9qhW1w2Nz2cXqgKQR
         NqbI9jO3TC84AdqGXyUk+6LlyARi3zFVS4JcENYK9Y3nSpWRJMtXWH4oy33QkUfmHgTk
         SIpQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797108108; x=1797712908; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+0l2ySHPcNpWOWTlzDfp58YBTe91bmz80qvz0w32Wug=;
        b=E8PRA2ZkvuQUrnsI/qbvocXvWP/0oVebl44cFkNW4QEiBHdEN6oJUbcovmo45cRP6O
         4B/fiCf1U4fTH/eS01jWO9e0f7Qn0ztj3k5U63qDy03Q5miYqSyoPgwje2Sg7VcP97WK
         UJ/EyUAxifiZz3cjiUggwD/84UZN2ETuqsCzWv6Kequ7xKPtYYPi9l9YucGtBw4KGM1c
         8lpeGV64njb+kH222y9zWp0+yYPre8R7YGMN5T4cOX5q7Njs4tgcQFKsKG0I+T9m6nv1
         pbMMQ2fHzMiV11hWtJpvSkyb7zaNnixuctiCs/PBu62rvfey9ndxqlJzm5ptU4I6pzpQ
         fwsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797108108; x=1797712908;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+0l2ySHPcNpWOWTlzDfp58YBTe91bmz80qvz0w32Wug=;
        b=y+OvTI0uYAsPbYdVcXkB9h/gMPPQK2aWuO0HoTzIJmNwLbCKZCNGeEE1R326tTFDou
         1w/lpfhepIjlQSMe9Arh/q1G/gbZn6tDyzF9JxkBpUJWRRWvxz4Cs4uqT2fIcqesypAo
         HeMf9OFGaw6oucI1IsCo6lvEbBz/z9DarMOlP+fKkHj3MlNs3IyIkBzCg1X3mxI13NGa
         frrcI7ZVy7tqQQliL16RgbvN+D0gvmC/AEH2/bPr91ytQjd6KiYvkGKoma0n7YU/hGjK
         nmv/aoPwnPZQ4rbJqb2D5GJjktufre9CYr1uHYgFRHnnNNH+bGdBJznpt29jRDT1l7xc
         3lfg==
X-Forwarded-Encrypted: i=1; AL+hErFSxB5RikrjiFGvSTgYCahNvKsfJangylMLtEsQWHCnbJLAJrhQTXBI1Yg+5odws1YXZiSJRDU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJwegPn2B4jo2VbB5Bf3uPwtUEuqB/CBpTj9gO4NByoQysFTQZ
	XI3Tj1IQv2L4ZweWUDPCkfK3OsZE0h3B8h3hs5Y6pY/OM9QFWzZIxOFLo9ySePZPENt6rucyjap
	cllssJa2wnUbkJQz23crEd7tZCtUxZv8=
X-Gm-Gg: AZFdTZe6JXSzfp6hWujMyTox5UYUUedDxXfspJQdFswnWqoIZucpqzShO0g3QLbIlbw
	2fyEvznkeWow9IvAs+SvNddW1zOjECY70Z9GIZazl4Y9s8jsxLDMYsP9CS0yvpbs574ls7fksgL
	QsOufAxPgGhPl7k+z/CdVKPEVpuC1pdOC29zSck3P1wyBDr/nwcu2qzVYe61wXdXT8+NTczFhVt
	EvfC6bAKZpBrHU0i+DrZsZdRWJZOn5aW/bIGNuO5fjyjq3v/MKqTmECS+rTSJ92+lr7rasN1Kqd
	quXjx7J3FO6cyeTmS4zJu9zCJ33FRlg2dSMANYbYTCZoWCgwazKtY1AX5kL8owc/oApjuyBKdZ6
	EwCe5KA6q4VQTAH22HmUOfqcXJ5n22EpjnjFGNHIOTOzfCKJ6r8d9Jk8p/4gd7Ban1N9JiIwZO4
	gY3Ytnbvet+gM+Y+AvEJ6DkNEldn/2Ii7ZOI1T9q1claTFhc7edC27vdaL7LD8BTfAX5Wy6UApy
	E94S4eTHwKat1WPgzonS12J2QywCz59DVWGuzW6
X-Received: by 2002:a17:906:7307:b0:c55:53cc:a873 with SMTP id
 a640c23a62f3a-c55edd724efmr181139066b.38.1797108107724; Sat, 12 Dec 2026
 12:41:47 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208103007.26866-1-dennylin0707@gmail.com>
In-Reply-To: <20261208103007.26866-1-dennylin0707@gmail.com>
From: Dmitry Safonov <0x7f454c46@gmail.com>
Date: Sat, 12 Dec 2026 20:41:36 +0000
X-Gm-Features: Aa3M54q6y-iCLGSQR5oB6eJjcAlBvlVXG0pLYYSV8uomleCsVv0vloUkPaESz_Q
Message-ID: <CAJwJo6au-1+qW2fwCvApSU3Qz8mu3p3ZpOYd1D58WOouTvNayA@mail.gmail.com>
Subject: Re: [PATCH net-next v2] selftests: net: tcp_ao: test listen socket
 RST to a v4-mapped peer
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	davem@davemloft.net, willemb@google.com, horms@kernel.org, shuah@kernel.org, 
	dsahern@kernel.org, rastislav.szabo@isovalent.com, netdev@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 8 Dec 2026 at 10:30, Hungyu Lin <dennylin0707@gmail.com> wrote:
>
> Test that a dual-stack listen socket replies with a signed RST to an
> IPv4 segment from a peer whose key was added with a v4-mapped address.
>
> Commit ef3e21c61baa ("net/tcp-ao: fix reset key lookup for IPv4 segments
> on IPv6 listeners") fixed the key lookup for this RST, and a selftest
> was suggested in its review [1].
>
> The server kills the accepted socket without sending a FIN or a RST, so
> the data that the client sends next reaches the listen socket, which
> replies with a RST. That RST is signed without the ISNs of the
> connection and the client drops it as a bad segment, so the test checks
> the OutRsts counter on the server, and on the client the bad segment
> counters of the socket and a tcp_ao_mismatch event. The case runs after
> the netstat checks, as those expect no bad segments. In the _ipv4 build
> the listen socket is an AF_INET6 one bound to :: and the key is added
> for the v4-mapped address of the client.
>
> Let __test_listen_socket() take the family from the address, and let
> test_cmp_getsockopt_setsockopt() compare a v4-mapped key address with
> the AF_INET address that getsockopt() returns for it.
>
> Without the fix, rst_ipv4 fails:
>
>   not ok 15 listen RST: Counter ao.netns_ao_bad was expected to increase 0 => 0
>   not ok 16 listen RST: OutRsts counter did not increase: 3 <= 3
>   not ok 17 Some trace events were expected, but didn't occur
>
> Link: https://lore.kernel.org/all/CAL4WiiovxhEi8G4W9F7faF9COPTaUcjo_1VF2ObJpbUB0i1ibw@mail.gmail.com/ [1]
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>

Thanks for adding the test!
Acked-by: Dmitry Safonov <0x7f454c46@gmail.com>

Thanks,
             Dmitry
