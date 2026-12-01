Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160870;
	b=taO/dGeDmeO7SkV6JuLTi3ZcDIbX/wZlRxD95Xj7Y5Q0+LIG2u3ZcgjCxIcoKmyYrwRD
	 Kq8UB70kQ4FwKDFRP+CXLtjLks+7KEgojauZQI/HFpNvXUwSf0x146N0J6HgU1D0TDJwH
	 oGZtxPFs9FC2xjssiq4p8m5M43/u9NIEWvCc9XIDsSxFbB7liJXpfAWNPLpLTaGNVIUBK
	 2v6Jd9qG07N+vBZYXhDfLCMB7qsgHXxdmKddFkOgYMptKedaJ9qkF3zQ5DCY9nc1IjjHu
	 3hxD0huJXdhdsxklhSxa/tBplbKw0vC+CT8cDHJk9Jg9novc9pEk9CJBXR4VpD3vQBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vv8Jb8FNN1vY7UDr8OKDK2Pszq9WbuPJ+zhBjXrSVRM=;
	b=bSb8LtXj7wMNR9RRlpemwtwDueEDK/xwm7MQAEEquaGZGVjvsTL7xGWZpOOgGjPWSYFF
	 VKfqHmFjgJ8SWdYYnbKqNNy5xMXjuWl7DW8Mm1Pwc90hTD5YkxFv6Brlk+PZEDMuH5e2c
	 11XV5bH7BnuFPI9rV8dOcJP/WeIgHCTsYC5O0DC2zhWUJ5IrmcCnLA5GxZvGCTBWKJSNl
	 B3rYslM1uH21o1QKXfTFoLne2LO16E93Mqe1NbJTjPzu3l5kLVY+WRy6G6teqv7JR3BBP
	 penA8h5XVVAg6D11RSSrBiz9M4VmTifmGWqDFBl3rrMi2c8PWoWvnvM1Q57GFaV9How==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xe8qmkeJ;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71510606A32C
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 21:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71510606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xe8qmkeJ
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48e3b22e971so6339167f8f.0
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 13:34:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160869; x=1796765669; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vv8Jb8FNN1vY7UDr8OKDK2Pszq9WbuPJ+zhBjXrSVRM=;
        b=xe8qmkeJeY5Jh0IzPUwaDxFzGwzsd5hLoi7uMz3er9yoqPvlf67I3xq8wi0xZ10tiQ
         x+FJS9nWmzHijOrEH+WF8Jk5rZoT7C+I5FB2m54Ie+LHh1zIhuRMDkv/j3qipyvqBYHk
         x13G7y5E/Jai0c4lrz1sQnzzmDYYAJyvZvQT1y091ZwoHXTstPUwoVDf9TUDJvkEiUAH
         BJLzgCifG8WsTvQOx5B31kLhHDUwJnz1mXoYU6ZrnlwC4F1Fe39uLUQWTb62VQbSD+kC
         hy1JTZ4y/d9Y16LxsCpqqjeZuZ16OCP6EevR+f/3adsdiwgQrNyGdP93Q4V/zOzmP/tk
         zyUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160869; x=1796765669;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vv8Jb8FNN1vY7UDr8OKDK2Pszq9WbuPJ+zhBjXrSVRM=;
        b=VsXafGj/0e5sV0gwG2INqb4WLBp3naj8HQxragvY91yB9zyFy0a3bHP5VWePdApkn2
         phPaCXU05yjOmVrTt2qIP1U7gil/9VTU4wXKmOJ7Fi60i7haB1WGljdbV4fG6Eq2ceiU
         SGpH2xwUPmhwYzPgncnyqHp62WVOh0kkKTyF7WNDtRDwygCml6Z3Ik1BJUtnTQZwaexP
         vady4ZdIAuCaE1UxEmqE0AYTw2zeV4Fj2fDBrMHBjqNQOX0MvkvQeBK5tEKyqvf7ZDcU
         RAsEQ2hhuxs4lXKm7V+8e4WQHYEnl3o0eWqHRT8kQN1rmQIStCWDpsj4JIzqDS2L7pou
         rcVg==
X-Forwarded-Encrypted: i=1; AL+hErGxlQJCZQBHKm6F2f86GsREKB3kjoonMTXxzua229dUmEzNf0HCi2BIsw3JwEXtGWC2UpMFz2o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/T/D/VH4V9nhTXvZPqPxfQubOZuFcLgXEm/ifMmkANrC0KMZ65
	Gf6h7qNBpYbENqYdrKYnpuatDk/ufeX2e1BYCvKxrhLVQe3dbZ5kAFmk
X-Gm-Gg: AZFdTZdbMIdqE3xTYfUzDHDKynV4uSQSZ6yPZbwGL+WMgC487wrLbFULPIXliCi7r7W
	aWooC8oRhOVm23iuH8jvIy5WHXrgOCZEoe3qMHRoE6S2Wzej7ffVI2p0VS+WrvE3m0w6XQ7Jtu+
	+th/k7F7rg3X86fMBEA2EWHrzWSX98W2wKkff5mxJjbRFpebUBQWi/e0WmOd4xA6mi3sm561ysp
	gkvJNMHD/9RblB/EBbGpBYg9R1IhD+plQ1f5Se5Ho7y5bDwZNoLwCoMOTWm/bVp4Ov0wQqmhsC9
	vBBYkCBal41b9sdLb85EOfMfMccvpNc+v3QEHG3y1Xgom7npqlEbB0dlzSrGf8pGo0CSqQfgtoo
	hoP2i23JREjMkrcGCSaZ/oGI1B8pNVauiVwGO81JeQddp/pdEpHJFQxeHuwjlJdinGzcuhYdD4S
	qZw5Hy7AUcMeMuUr+0a+DFNNZy/x9cwWI5qIiZoQxNrI1FdQBSC1Up1JWksVZ2o67zgZr9xVXUh
	Eu24w+W+vJha97ZsZgpyc0Poyp1oYMpJwJAOeeLHcD/Go97drJ7HVimGV6H14fNSCLOZ1NoTvsJ
	kvfeAoGhJCWz8mI2adRCgoIM3m+mm7yTGNK2
X-Received: by 2002:adf:e013:0:10b0:4a6:c3f:9d22 with SMTP id ffacd0b85a97d-4abb32a41fdmr52117525f8f.39.1796160868728;
        Tue, 01 Dec 2026 13:34:28 -0800 (PST)
Received: from localhost ([2a02:1210:8229:bc00:9511:142f:efae:66ff])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61f558sm75099624f8f.58.2026.12.01.13.34.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:34:27 -0800 (PST)
From: =?UTF-8?q?Bj=C3=B6rn=20B=C3=A4rtschi?= <linuxsatellite@gmail.com>
To: syzbot+5a8667f002726fc59f88@syzkaller.appspotmail.com
Cc: coreteam@netfilter.org,
	davem@davemloft.net,
	edumazet@google.com,
	fw@strlen.de,
	horms@kernel.org,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	pabeni@redhat.com,
	pablo@netfilter.org,
	phil@nwl.cc,
	syzkaller-bugs@googlegroups.com
Subject: Re: [syzbot] [netfilter?] kernel BUG in nf_ip6_checksum
Date: Tue,  1 Dec 2026 22:32:43 +0100
Message-ID: <20261201213251.1072561-1-linuxsatellite@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <6ab80da4.e548f532.1ca396.0032.GAE@google.com>
References: <6ab80da4.e548f532.1ca396.0032.GAE@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#syz fix: ipv6: do not let ipv6_find_hdr() return an offset past the packet end

The bad thoff passed to nf_ip6_checksum() comes from ipv6_find_hdr(),
which commit ee319bd3a0e9 fixed in v7.3-rc5 (as Pablo noted in the
synproxy patch thread). syzbot has not seen this crash since then.

I checked it with the C reproducer on v7.4-rc5 (CONFIG_DEBUG_NET=y):

- with ee319bd3a0e9 reverted, synproxy_tg6() is reached with thoff=1400
  for a 60-byte skb and skb_checksum() warns at net/core/skbuff.c:3627
  (the former BUG_ON became DEBUG_NET_WARN_ON_ONCE in 20ddd0fd2fcd),
  call trace nf_ip6_checksum <- synproxy_tg6 <- ip6t_do_table;
- with ee319bd3a0e9 applied, 3 of 3 runs are clean.

The synproxy hardening patch ("netfilter: synproxy: check TCP header
before verifying checksum") is unaffected by this; Pablo already
suggested it for nf-next.

The analysis was done with the help of an AI assistant (Claude); I
reviewed the results.

Björn
