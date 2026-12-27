Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798405510;
	b=5LqsHjCOINd8edsnrV7osM3bXz5/eLQf2BbRvGcKtY+P/cyAZfw5On9X07yteAZGVFIG
	 rLb5x/OiKLkApIltaFJqhBgmOOzEZwUN3bQHRFVtceI7CHA/Sk2BD17z7BpSB/4/XlOZ2
	 ljVNIqtqUzrbv9o5B+oQKfrz+Qub+bfDR4I/q40am1xhJ4GCKfyvPkfGRC8qsZ3gmwBrj
	 CQWyfvsoHBhjU24v+xzpYJRe8JjbWIbTWfkuyVyu1xlIli0cTOukOsh6esEZL/nuBErFZ
	 0czpSV/MM/u9h3HnUAUUy913SeB+fQk/uQq6An0u8o2n4zDyoNDn0Iyp3delUwmHxWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798405510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=boQM70/AuveYs3C7a2l8m5WUBbZnr1MH5o7acZ5XwR0=;
	b=WEHFaOApiMyRFNH3OXMa0rP0M8rP10JTc6mJvjfG+PzISWdC7eShP8Xpf2RvKXJ5W7Re
	 tY96PeKHtBnoilTvBzU7E2Je/ad1WD53v6IVkZx04vFi7DqFrDT60gn7BhRFV9yI47yMF
	 0H1C+9JoeO6MBGsBgFpoC31s136/fPYfz/ejFm/uUKg/nCxpV+AgWgyA/CqzeKzxdSZas
	 v1TrhhlXztN6kI0pJwOAOYnnzMWbhEIcWoVX8O73cRbzCB+2EtjSD6Hs5dzZOnMjoRwgV
	 2A3gZs846+Af88X+2kPZ2mdsLYOggXjuLgu/1ClH8GfiHRRIULa1WDH+YuF7s12266g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oUQhAHf7;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74399606A31F
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 21:05:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74399606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oUQhAHf7
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b7ccbd5fb2so39786507b3.2
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 13:05:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798405509; x=1799010309; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=boQM70/AuveYs3C7a2l8m5WUBbZnr1MH5o7acZ5XwR0=;
        b=oUQhAHf79voDLjxNg53epRCXw7YjvR0tfRI6Orr6SXISiuYk7V4DQYax2Wvt/1aXbI
         FJ5l11oD2z47gmIJfbWebsBdL4hoaTrEi7x19A0Q9sD3cDlldDvyxe6ArU1rWxwzKcRV
         /u1q11sKOClJyibZI22cS5ojxUOe5GZRY4Ottwd34nhZd8zMvNzNQYki2l4THtYxxEM6
         GPyhgKdqMUoCZ/wzMx9xY83wsFPfpCeXlGS9of6i43cOR72mG8jcIMCV9AszVOHhIKhO
         iiSFYacTm1XZCNtrp6JgoiLE8RMg9tAvK0c2G5sKnHvbaoVyS2BEIDmQ5IqZus8NfeO2
         WHvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798405509; x=1799010309;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=boQM70/AuveYs3C7a2l8m5WUBbZnr1MH5o7acZ5XwR0=;
        b=Y2bv9bRsvXk4zRRQHoGmy6uQMJOJDteiE0Ld/h5FXV2jH6Ax+5XGMk4qUVOWY7V9qu
         krFqs8zgr1qcaW3nZz541J9N8Nv2eHNplDnG3hUgPuhpqGajTw04mwV+98EllTLTKOIQ
         wo4vaV+ZosNFGGF6tAiOhXBt77FDqmZNu4PLM2GoxGZqwn5g6n8VoZya4M7EZ3/q3h8F
         IgxMQuMD/rq64uEGuRBgZNWG5xTAHNaIEuTGcyutLEmH3z/RB2hSjKF6vOdr/+LFMzqc
         7vL6QmridwVrWUSRX/4z8z1m9A1yWBbY12IdV2SjOU6cNIGI8bTgIWc/qVUCpKhg9Eny
         NmsQ==
X-Gm-Message-State: AB4q+uGQSHi1f0kU9XIwKDHyg8aEQBcnVXsTS3EO59e6YHTtQ3Jk/pci
	ZcpNlYUtN9DS3nZkP5dB2srPFI2xUCKNC/G2DyEgt++v5fmaw5KdzjrVRVSvVG06Kj/+uQ==
X-Gm-Gg: AZFdTZdazTnApT3RogQ8sYWUN6RLZAgpkb5WDmJofZM129nu+EWHPIhmH1oTN3Ou6ls
	9qFlHdQ2HbuXLWpIiWb/rPsmVH/Yo4Kk05I7ZNwJQ/6FPnYMQER7J3hc2LRfnV1Szgp82cOxeE8
	wBuCX7a0Lvkw/74bxcxepZBBz706KjImeUbSWYilhDwD17064CWVSZl4tWfyPLjKpUHxyy+9aud
	VTy6cTND33xinS6mlGw6U17bJ5WzNA9ANS1lmefLdMP8nY8vOhc3hyvf10El/5NrhfkqWLN9Wj1
	gDoj8xZK1+eXBkZoC4bRtO9FTebXxsUPdPLc584npotkZ/GJ2OMwDBiqbwoKMboxuMN5cdvlkZd
	Jg8qHGTvEHMmT0JfH+taTQi4tPUuRYYiNK3Yo6zAFFW34ZmoDEiQvAlqQDvWSc4TUcC7sidCYxn
	iW3bscdrIZxP2le5lz/2LYlcQR2/YT7UmttMvLS3kRnmzQE/Ov2Ep+uyJKxIh5xo8nvUiJ2hn+x
	CSaQocM4d34mVawGreCBHTDFyudwxAzTVSjj1FEl0N8S5ieOT26L/zaHL+z8zmNJxDSSMxp0XZh
	4vScVWGKDWvhUBNsn2/1iJuC+T9FBp835LpcJozMDkXg/HZBtGAH6LnWte2HcWKQGil86b1kMrL
	UZhdRyQKKXtvTgQXKRta/
X-Received: by 2002:a05:690c:e1c9:10b0:8b4:c71b:e4f6 with SMTP id 00721157ae682-8b919099c91mr36303347b3.3.1798405509222;
        Sun, 27 Dec 2026 13:05:09 -0800 (PST)
Received: from VPN-156-211.vpn.usf.edu ([2607:fe50:0:f802::4046])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2d3fd4asm113343817b3.5.2026.12.27.13.05.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 13:05:08 -0800 (PST)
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
Subject: [PATCH net 0/2] tcp: fix two tcp_mem bypasses
Date: Sun, 27 Dec 2026 16:04:56 -0500
Message-ID: <20261227210458.69889-1-juanagusnicco@gmail.com>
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
no matter how much memory it holds and both are remotely exploitable. Patch
1 fixes the first one, which is reachable with default settings. Patch 2
fixes the second one, which needs Fast Open.

I found both during an LLM-based audit.

Juan Agustin Niccolini (2):
  tcp: condense reassembled skbs
  tcp: fastopen: do not queue SYN data that has a frag_list

 net/ipv4/tcp_fastopen.c |  6 +++-
 net/ipv4/tcp_input.c    | 52 +++++++++++++++++++++++++++++++++++++++++
 2 files changed, 57 insertions(+), 1 deletion(-)

base-commit: c7e9456f54e0ca943a63b627386add955565b9fb
-- 
2.53.0

