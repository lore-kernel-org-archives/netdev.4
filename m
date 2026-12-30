Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660077;
	b=HIvxkA7NnWJq7fB6DbnIsXprYU6zPsCYD4RQ5x2wMX14jUJ4qNQyOulzs+kSx/F886xy
	 Vkfjfyv+rbn5FP2flHbLPi/+GZ9KQUTk0+04GRrVMms0AjLrEltr8Ihzbn7RlrC24Tt8Z
	 4bRmsc9J2+NNne6b8KxHt0Bk92TmXeSZ+yNpElIbgZtIKsDAA/EaczemLD+qzAk2ou1FR
	 kl4MkIFpUQYMWw03BzxfEAXXBfNNa3MPa5cF0xzY827rO5kaDiwSkWbJcv994pWjGvTJG
	 sIE8r28PJAb9ozGGJItwO6ewF8+hir0IlgJZCTa6Qn6Bk439UP669+V65JhastGjTQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bSkzA6j9TW3+o/XBeHfg2Z7ohPoQAvkYlyFd5G7j8nQ=;
	b=c1rLNn7/4k2hOXAD2bga6x1bSW6ilNLynCZiDtgBd/toccQltrWSC23NpQdELL9/OYh6
	 bOPTtaVzdxvrM1CQ6Z41jZpwjZqqZf6D7Bi5Cb2h05uRhhaEVoMcOLjaqqpQEvhtYTkeL
	 QTRv5/MSgIAANr+5o8qtMpZ3nZrxcdngiocZ27txsTW++C610km7BGWQuE6z2PeIL9YFo
	 O6+Wg7JoVMPVGTXygvwXVBMDEC5kl1iCSgxShEn3+UOV6+q+4Nht9jLoHnVNUTQxrAKLd
	 3Dh1o7n9Rr+ZoOt3/GnZXvDTfcPZUhpBKseL/03lhp7uW1rM7bTMorVNR3+SnSoZtdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xd0p1ILz;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC767606A683
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 19:47:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC767606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xd0p1ILz
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f157907a7dso2713733f8f.2
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 11:47:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660075; x=1799264875; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bSkzA6j9TW3+o/XBeHfg2Z7ohPoQAvkYlyFd5G7j8nQ=;
        b=xd0p1ILzQniqsfmjJmQI2Wb2SRzayIXedzrUkPajsUHjqIdZDpqoM/vfYOM9As8zcW
         r8qcQvSB1I7NjBF1wM9Hr9z00scLF7hFgAaLJsJqOe/c+8JgonuGtIUK+Buxr4aYqaY8
         UMrk4OCQus9x6pRuFCRx0HgAuAOtngKmXTMua4YSU5plns2Ei1r6dkcWBCH/om+DhhiJ
         cjYKzUWR9rCsXYGUay2wonEEkQlW2eXVhhLb8gEyO4GSAR4ssPEnputx+wA277SBIWvc
         WCwVV9/DOi+GrwsH28pYdZz++7dQS50wzzuOeHfmUoKOQl5XhnPEsIlUlKMBtC+CG1gV
         xFBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660075; x=1799264875;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bSkzA6j9TW3+o/XBeHfg2Z7ohPoQAvkYlyFd5G7j8nQ=;
        b=tXs3ZPwXwjxoAHzvLXW/hBJPWwWJvkn1i2sv8IYqD2o+1qDZ/lSYWsIlG5l/bH/rnj
         Lz8nVV1T1zKCPRa+BsHLISFdRQ4nMJOUvujNtRjMOCSJUtl7ng1hcR8T7Z2eIAR0rZMF
         dXBnne15LxCiInTld8+fjkDO9DrnJ0/SFlxzLQREsIDixwyZLaIzJ2610drD5lxndLl/
         kbfhYakrNFbANwKaC0xUgC5OOY1hyb/3wLjtWIdjz02zh9QMU8hm61o+KHLO3TISIocQ
         gw7pBWobwVRfZ7YuchyFIaHZyg9SvwExGYNVPf9ZfzxpcWfVC4xypUHAEhhC/nqgMXhP
         bPmQ==
X-Gm-Message-State: AB4q+uGJvJoScsweiqD970GDWjnsu3/myRwA7h4ZuTRMe/b+M5WLgvj+
	t47V1ZVGbQM2IF/PpoFU7eKCKuhhfmzfXsZtwoxmwbcBuRE8A83d/1obvtMmtohy3u4=
X-Gm-Gg: AZFdTZffpFCN9PKeuxtdtrQ6nBOZ0zrfRTyrnYEO1+HJBDAZAH1gDJYIw2RveNPZLzC
	dio/xIYhi7QQ5JRaHhNm5dFVh7nfimQ9uhbdxcEw1eNipGg0KEd31/haAtXKS4o8GV5Wh8tfat6
	aI6BForiCRmmFkfEQUmrx15/SmG/n/WB5eZow2L5zTzcgsUFqtz38weTok5vFtb7VN0hYe1H9lF
	0qdXLVYfbvVxZCCWmaQAW0gyvILRnktCcXXCZzcRrY/HZHnbdGyl+ljuAm6j4GFJu5rBcCl9AHi
	LZpW1S97Ic6Ksc1aR+Tse5OhIidLvXW7SuPGCvJytKCD9gxKasl83siGy+d6uk0ksHWjy8Dipvk
	P0mn1tVxi/IdM4rWDlmTFWdTp8kwcG/RIrs1VYVm/ttN7pcIaL6JSnFE1EwV9rrhwP9J8LhFdiK
	i2gcO53cnVQrzOJXbn98+39oU6PHo+WtCAc69QstrG5mCjEmp//jxa+RqCwoonerAWRJJbZOlQt
	9sJGRr736ugCVSY4vqM25nXTPPDXx8cGJAn6ln42z6q0TKWXOA24xaYm4GfUHTqeSocSPQHNneo
	xGE8n0kH5arUOfFwk5hgk2jjREbiVf0hnEyuw7s7E/iKXsWUUlfp6EBptZqkgdW/ZcyIWYLysEr
	kq220o5gfHSt65zqTVhC+Pc7/b5UHVFr6CjarDddmvqHzy4wCwuuSJRjCkC19I93q1Q==
X-Received: by 2002:a5d:5345:0:b0:4ef:8e1d:4cda with SMTP id ffacd0b85a97d-4f00e1e65efmr29643139f8f.51.1798660075027;
        Wed, 30 Dec 2026 11:47:55 -0800 (PST)
Received: from nixos ([2a0d:e487:6ef:7157:76c6:b8a2:cffe:8619])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8a077ccsm59248468f8f.26.2026.12.30.11.47.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:47:54 -0800 (PST)
From: Titouan Ameline de Cadeville <titouan.ameline@gmail.com>
To: netdev@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	keyrings@vger.kernel.org,
	David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: linux-kernel@vger.kernel.org,
	Wang Lei <wang840925@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Benjamin Coddington <bcodding@hammerspace.com>,
	Steve French <stfrench@microsoft.com>,
	Thorsten Blum <blum@kernel.org>,
	BINAND Nicolas <nibi8z@proton.me>,
	Titouan Ameline de Cadeville <titouan.ameline@gmail.com>
Subject: [PATCH v3 0/2] keys: reject userspace-created dns_resolver and id_resolver keys
Date: Wed, 30 Dec 2026 20:47:41 +0100
Message-ID: <20261230194743.427843-1-titouan.ameline@gmail.com>
X-Mailer: git-send-email 2.51.2
In-Reply-To: <20261229001646.338502-1-titouan.ameline@gmail.com>
References: <20261229001646.338502-1-titouan.ameline@gmail.com>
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

These two key types run /sbin/request-key for a description chosen by the caller that have no ->vet_description() to restrict who may create the key.

For dns_resolver this lets an unprivileged task in an empty network namespace have a name resolved in init_net and read it back with keyctl().
There was the same fix pattern in 3da1fdf4efbc.

changes in v3:
- shortened commit messages
- publish cache credentials before registering the key type so the new vet_description cant observe a NULL cache during module load

Titouan Ameline de Cadeville (2):
  keys, dns: reject dns_resolver keys not requested by the kernel
  NFSv4: reject id_resolver keys not requested by the idmapper

 fs/nfs/nfs4idmap.c         | 18 ++++++++++++++----
 net/dns_resolver/dns_key.c | 18 ++++++++++++++----
 2 files changed, 28 insertions(+), 8 deletions(-)

-- 
2.51.2

