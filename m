Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796018220;
	b=kvOA5MBE3kHbdlt9zI4i0yi4Z+KEDiaJwb6rmTYRFKAqDZC3i11UTDCvMFaZOYpQf4B0
	 mVgOwokl/5z5b8YClRen05yZpSZsM0ONdQSFom0tG3rYuDrbZsgDHAyeLQS0o9fRcYD8e
	 pmQvsqmfOISqYAIdnQMkD2SoRB8oFWhHhewe1dmSsuVGTd8Q4iASlIwws0hDJ7w8sMHRs
	 paZDI49fV4TWAAsN6hc5Xdp47LJBSYclZWtf2wvdPNorpDMMcvn76IOphK7oBY3+VWPw4
	 L8TNjDInlge65+mq4DSyliIw+ywNQkrAa0Hjgq412+3XVCw2On4/pBbpHFUjKVH8TCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=p3jBaGB/LnoWv0SbOFYL1021eSjb0LqxkKMeHGLWTdE=;
	b=jMgzqQdJxeVK4KG6K2f9p6TAFXHtX1buY++4QikPKTv+sUvw9SD3O6BDJNnZ3eGxgjmA
	 yWBSgm5eP2rlftEsEcEJkUYxDpCgev+6Skn1Z9XsdRUX3lHchQJkp6DXOjZRfnbHJ3K0Q
	 KQK9BNvPs64IPj/2SP5RxAQOg+KY7EQj1VNJqWZpyOMWfztip9R+xG0CQrxrNRQpcRGWH
	 pDxV+MKbeGvLk6Xx5hHMXg4D3iCR6wWnf9asbGDjviZAJajoDRal4NvhnsnGgJp+n5RkE
	 PX3Ujyelhqwh2uKKlols9RqxJc284q1IfT9D647SqjYhYUlA8tb1DNygvPEyTdfgvzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5+oSs1y;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6849A606A334
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 05:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6849A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5+oSs1y
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f04b676219so53712315ad.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 21:57:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796018219; x=1796623019; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p3jBaGB/LnoWv0SbOFYL1021eSjb0LqxkKMeHGLWTdE=;
        b=t5+oSs1ynQwok4ZGxMDftpJx7ib1JRkJX/Zrb93bvYk5+1PNklaorgTGknngVcOwx7
         5n+aFbtvBTghAn0YULZCDkcHVrhh2WUf4h0ACaZwWiXV97A1LQNEhRVuagjTZY4eeJjN
         AbRgUnSn6fWn2wNYX9b9x+9iBSFqMcJdeJjmrPQW4+8MjTIqrybUuqj0a1FIJZhnbSeS
         J1o0uIC1IT99worM5akHuhvUlJFb6kYgLvVjlb2G4GJm1eysrwWbXr9cvF3QPV+ijA2i
         lJuOY3GsI0X+GulICpYCGj02m7Fs9WiTIXPvPurerZRXcpGRuDdcmYUiummMUTiHWcTM
         zxrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796018219; x=1796623019;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p3jBaGB/LnoWv0SbOFYL1021eSjb0LqxkKMeHGLWTdE=;
        b=lo5DKGBixTBi+lGf978eeWuHpU/SAnfixDyStgJ5fQ0odPmdt5z7a8a3/DbK2yDEse
         4n032sP1a9D8i5wheAoIR2Ra8UhnTGxehqcTXkVGWm/C1L5vrpNPADlsT6M9C2vwl5C/
         waoQEGmj8AJgx4Cycc8HLHvkeIBsdjwiH/AN36lqsqw+tYYhB3s3EVNLoJbuzLUqbvmJ
         4fJpF1qkoAhNGAhIexdsMDSBXA0x2ZB/aLd/c6c239xbtwkP9y713fcnc7B6cdFNvB6n
         RMD3q3nUWzt2GgTyMGSzAJ0QpY2gOz2Ri6wosHqCyzkJIDNnlndMGGayL5KQWI2vKP0Y
         pIiA==
X-Gm-Message-State: APuU4Z+iPc4O8C4t1wi14GjibfoXXmCBGAb9jc6EMLjBcR6hRxRDb3JP
	m5RuRMgK1kJqtTYa4ccY91RRa59Z5AWCCf2unH7AGMovkfzIMAYLaQcF
X-Gm-Gg: AZFdTZe9PCl3w5GbX3Y9u0XJxgxVUPMlEYdzd5Bm9WE3A1X55+2KL5nKVUPnGEp1cMc
	EkyTUC3ssDl5Q1dPslssRxE58ezcusUISiFkTTy/h+aqxvj1RPl4sCA7MloAF9fRzwTSYtRtZdV
	6nFwEOq3QrGG57eAcTldTVTFFNi6w8Pt3+0ZsBIUZwxQeVlD8UuqlGwUMVOAf1slrqgJ49Xn3uO
	6J+MDE0EX+oemuSJ5NsGmQOVxyoTZ8aOmoICnnI/4nrqF7wnoJhydqriNAqD7E48OoGLb6mKxPK
	gIY8HSnbNkDNVHEffxIJv2kP22mgdd/yn39P/yrEJBYtf6YelQKlNLKw1CiqVjcP89WHXWkRuzM
	IhcDOtDaJO9UXz60+T7Gd+3F74Wo60W0LePbYX58NUR7Yy5waiUfaH3vV2lpgrKNAhWVrU4klDW
	Oz2YQDJs1bj7PUQXw2AhM1CxHMOUHDPr+EqeK1d9AiHen4sCvfGvf8wyRJjrqRo5IFXFOVRpxNb
	UQ/cChGfYiyawxg+Zp0ShXkf0AY1uTmFPbqoP21XcaYf4T9RZ5XNds2oTdvXxdzb5npXdu0GvPi
	Z8jQdhU9bDJPhaYLQCyySBKR11Qnyej2QAZUwZKdMJwstzBYTf3d2X3wuMPCuLho
X-Received: by 2002:a17:902:e542:b0:2e9:3dd2:a90c with SMTP id d9443c01a7336-2f03f15617dmr327841435ad.20.1796018219493;
        Sun, 29 Nov 2026 21:56:59 -0800 (PST)
Received: from cps-manycore-1 ([147.46.174.222])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c1f2csm160323635ad.22.2026.11.29.21.56.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:56:59 -0800 (PST)
From: Sechang Lim <rhkrqnwk98@gmail.com>
To: bpf@vger.kernel.org
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	ncardwell@google.com,
	kuniyu@google.com,
	john.fastabend@gmail.com,
	jakub@cloudflare.com,
	jiayuan.chen@linux.dev,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org
Subject: [PATCH bpf] bpf, sockmap: Don't replace a ULP's sk_prot when leaving a sockmap
Date: Mon, 30 Nov 2026 05:56:46 +0000
Message-ID: <20261130055650.686483-1-rhkrqnwk98@gmail.com>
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

A socket can get the TLS ULP after it was added to a sockmap. If the
map has an sk_skb program, removing the socket from it calls
tcp_bpf_update_proto() with restore=false, which puts a tcp_bpf proto
in sk->sk_prot over the TLS one.

When the psock is dropped, the restore path sees the ULP and only calls
tcp_update_ulp(), which updates the TLS context but leaves sk->sk_prot
alone. close() then enters sock_map_close() with no psock, reads
sock_map_close() again from sk->sk_prot->close and retries forever. The
task can't be killed and the socket is never freed.

Don't replace sk->sk_prot when a ULP is installed.

Fixes: e34a07c0ae39 ("sock: redo the psock vs ULP protection check")
Signed-off-by: Sechang Lim <rhkrqnwk98@gmail.com>
---
 net/ipv4/tcp_bpf.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/ipv4/tcp_bpf.c b/net/ipv4/tcp_bpf.c
index 788ce08eef4d..035894e5d923 100644
--- a/net/ipv4/tcp_bpf.c
+++ b/net/ipv4/tcp_bpf.c
@@ -810,6 +810,9 @@ int tcp_bpf_update_proto(struct sock *sk, struct sk_psock *psock, bool restore)
 		return 0;
 	}
 
+	if (inet_csk_has_ulp(sk))
+		return -EINVAL;
+
 	if (sk->sk_family == AF_INET6) {
 		if (tcp_bpf_assert_proto_ops(psock->sk_proto))
 			return -EINVAL;
-- 
2.56.1

