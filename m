Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364724;
	b=mXPBI+kIuY6n88gCr9Uv9CGw8nq0FmELVRSsHGLNykb/y5kSDhMr/3BCXwHstd5ZtPJg
	 JEGVSphQEol/Sge8ES/cXbtfqbuw0Rc1asIsLRlWBeSaMdwBfzpcsXAh6oDSglh6OzTy9
	 7RXDR/IrOhIYLO385HnMvG45AOveLa+16nnNA/4qPY0MCuJKRTlPYMLx5gb8kWYeKoQyi
	 V2Xvy0wHNwO/8zvgNfK3VwY+QwV/0ShXYVQGVa0zZBc7K3/1SdcMLblQaakEatKdG9FSb
	 RYy56ZqE5FJhMJ7WKrwJlQMIb7Uigtds2yWbk03v3QTIr0JI0h4JkFaft8jjxI8A8aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=I4r4hSSVQw/bb9oOKBUMWebEmWbGXFXsG4Cf3jIn6vk=;
	b=pk1XBKlO/DdpWPujxtS6osyGcxbfKq8uTFBz1pwUa3YJIDaQ3SbeffzczBAe+So0Ql3Y
	 T1KNWZIcTI8GZ7rWCzDvvh+7XXZHKq4xI9OijfIWgHzBEP9UTTB09bkDm2IKxxLomhm8J
	 4QtGGTarcJcTnEJxyHXFCs3AxRvJe/oZhr9HPfZlUsq4cAak6n0ZJZjrPkTyR8axoS/qi
	 B4p0QaIXI1TiAF8jTBowzg/1LLcRzntjnnWKJ+gzOq7TLvWJ5OrlAbcsn+JjfcJfwyx7r
	 ap5Jl6pEMynvk0TNqRsxqz/qqW9IUmsmL1fq7F5sIfN7tbLpklZximgJ9pxdneyPLog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oIQMxXYQ;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF5FE606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 06:12:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF5FE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oIQMxXYQ
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b589050416so511904c88.0
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 22:12:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364723; x=1796969523; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=I4r4hSSVQw/bb9oOKBUMWebEmWbGXFXsG4Cf3jIn6vk=;
        b=oIQMxXYQahueNtaFhhOYYychQQOGkfCVh6OyB99Q3Y7WKpn9Myi+jJBLy9iyhDP5c5
         EA1OcwSMvY/qUtSShQWYfGtztkCyGpzNEZapMJuj8tuq0OpnsAqfQ8TqBpKbumfK/PLO
         iWlUqPu5VI9nGr28J8IKZLRFdMbD1ZKQvdqJbNxp2UVUEtuQ84sdjoM+s8ymnyU++nhK
         WGjj777tlGHwGm2WqFj3cV3hCpsRqXcX6zlKERUC23bmlcTJ9QB+BjGfsDAop+9KIJRx
         nvp1vSZd7NUrRaxc4aHIwCdGCQIDU0Cn/NEQ2IQt5nJHw/MeYzjI51TdbqVkK7iQ5hSz
         R6aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364723; x=1796969523;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I4r4hSSVQw/bb9oOKBUMWebEmWbGXFXsG4Cf3jIn6vk=;
        b=o+jsPfcVQ/MqSdNRnX7aPCA8O7NyCmTJtDpIQ9b0JtGZyhQZxwgUyO5crIBbWbuRAK
         oTOtYN0J8IcU1oCvLwz2KqeDeTVwhERBVSRW/bfDd1wH6pYxzZeb2cxKVg3kNf8vBmsw
         HR+LjVPYPWOjcSvw92ZjPasPK47Optc/XmMwVmoU6npAFthf7zmxBrL5T+iU6ibcQrvv
         gFmhTN46mtUgXEI0rUFL6oQ9y+NNgvWz1Oi0sBe9JJk5QBqbfK4lwC2NmOiNAeZF0ky4
         EHNgoWY0mgvsm2s9y6EIHb/42i357ZgjM1UTfhUcKsjiIcNWGRRaxvEGgYorVEXaXoui
         SzXQ==
X-Forwarded-Encrypted: i=1; AL+hErESEAZH+Jw54IHk7czBhZp04uPftaLUvHlGYoaEw0ErrYZNR9tMmTZGdWJJ/fUDh0RoepJYW5w=@vger.kernel.org
X-Gm-Message-State: APuU4Z8F184z3dp7caGyURPmLLEx/x5XkQFV8s8PkHtUrbFjO1ElpQ9f
	5ZwMgSoH4lnon01/x8T451BK2Gm6IqjIj5Sn1GPr7Vr+IBoUuLIBfLn8
X-Gm-Gg: AZFdTZezCKZpRXoGXOANrZ/ZK5kkZ+NmxeBPYfRN7b5j4/gZKo/o9W7Vx5NOb5gpoLS
	MRU2Tm+Vhx6LtWoglMy6DjwOluKIaI3fAlDDndYzKtxjyHI3n40yjjYsnGQx8BzDI2YHVsUfthD
	Xci4Iwx4GfDMew31E0I1W50gUCmthcG5OzrjhklvlSvdNUYflcCXAhj7w0VGs/bmdDFLBqanuwT
	yOCxNt2PpD1HqJFR1bPllMmt4ZhlHKG49BUH8LAF/3kV4Dqnrqiy+FyDCMNEogbtIqn963dFIde
	Hd6xYvEsKSw4G3bGn/ArWj8NjMw8X9fpY7sOWYFLv0kT84h19PiIT9aRkOjVgUgOByGHM1CplXl
	GvQfiwZ3Y8SulW3DjF2N2TiyiZDIlHZeGZBV9xSXJjkpHKaHfZTz5w+zzsXvfapEyhmGw3WZOLA
	ks4J3w+FHp5D4t9h3rdL+V4EbCuiYN/BzUOoWzscsrUhdyrs9yKcOjCYHxeQgGrKVJ4OOr35boZ
	xA1k1NbpfuFOjhBUnzYZaLDMLmxUfrmjt6RGueyxkjT7Qei14o428eidJ2q4ZYRKdcQbPdVxy39
	px2Eljmg7qUmmavGlN/HEHSwLT+L2FYDC7Lny8Sw/q0xSffcEx7UWzYGDbYSZpsUgg==
X-Received: by 2002:a05:701b:451a:10b0:136:c443:80e5 with SMTP id a92af1059eb24-1b5d70ced0cmr1044087c88.6.1796364722657;
        Thu, 03 Dec 2026 22:12:02 -0800 (PST)
Received: from cps-manycore-1 ([147.46.174.222])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm4721668c88.0.2026.12.03.22.11.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:12:02 -0800 (PST)
From: Sechang Lim <rhkrqnwk98@gmail.com>
To: bpf@vger.kernel.org,
	netdev@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	martin.lau@linux.dev,
	john.fastabend@gmail.com,
	jakub@cloudflare.com,
	jiayuan.chen@linux.dev,
	sd@queasysnail.net,
	kuba@kernel.org,
	edumazet@kernel.org,
	ncardwell@google.com,
	kuniyu@google.com,
	pabeni@redhat.com,
	davem@davemloft.net,
	horms@kernel.org,
	willemb@google.com,
	eddyz87@gmail.com,
	memxor@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev
Subject: [PATCH bpf v2 0/2] bpf, sockmap: Reject a ULP on a socket with a psock
Date: Fri,  4 Dec 2026 06:11:00 +0000
Message-ID: <20261204061110.1929596-1-rhkrqnwk98@gmail.com>
X-Mailer: git-send-email 2.56.1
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

A TLS ULP on a socket in a sockmap can make close() spin forever.
Reject the ULP on such sockets and update the selftest.

Changes in v2:
- Reject the ULP in __tcp_set_ulp() instead of keeping the TLS proto.
- Add the selftest patch.

v1: https://lore.kernel.org/bpf/20261130055650.686483-1-rhkrqnwk98@gmail.com/

Sechang Lim (2):
  bpf, sockmap: Reject a ULP on a socket with a psock
  selftests/bpf: Expect TCP_ULP to fail on a socket in a sockmap

 include/net/tcp.h                             |  5 ----
 net/ipv4/tcp_bpf.c                            | 16 ++--------
 net/ipv4/tcp_ulp.c                            | 29 +++++++++++-------
 net/tls/tls_main.c                            | 30 -------------------
 .../selftests/bpf/prog_tests/sockmap_ktls.c   | 14 +--------
 5 files changed, 22 insertions(+), 72 deletions(-)

-- 
2.56.1

