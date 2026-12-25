Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798224121;
	b=XWjn/aThbU+Q83gID708stNS1l4wwz7eB7WvOL25EYOAgyGKQuHb7glUv2UGLHCYKFGk
	 b9pXEiQp07nFH2hb2y8E2WJex0aNR/cNbMgx4E6Kptk86mUjUUGXexNTRFgmnxhrfZUVu
	 /wUIiJJT95/XVUuf4KEoOdl33jp9aD6L0Vl8s4y0ov/TmazsjUXcT5dMYeRLr7HDwJPMo
	 hhNTygRxYy3D6BYL2dgNkJ3k8kHiVZKdhbMb/m1z75/yF9c3XLOjBZJLWCQmnLoiWCB2S
	 bi/2lcs9WiY8QCTZ+lAVsPbznxrdM6nDOXLLdFas2Keygk/6X0rkM2oKM3rYZdtpRYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798224121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=3nRA1EctKpXeFzRoO3uBRZdU/REpA5LOpbylTYOl3NM=;
	b=aB9m2WM50ggoPqMu+hORRZT3gtPMqzK9J3tG858H4YlyaVV/RSdHrklvD+H3MUil/gTE
	 dRW3oSWywaMqLzWBb2TYWEBhtNPJIDcTM3teIAXawPNKuEq+d8Cv+33godItZV4ct57Mr
	 i9FbWwMq+zYten1vWJefF+qGMGhQaEIuQ2mdF57+IaELhxsmUL7OTNA/x9bFiPjIGe1NL
	 pt8+i44Z+GzPSQnNdGZgZq8OB1rCemukZN4JQHAhazJwb9wZUPXu6JzDxKhoZAOfPGCh+
	 lgXBIBOcCXkmGVLEbBa77mvwfCuh+ud4gSdGDhyW1dPpNQX/SJKpxF6ildYbeelFx4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0jE6penQ;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C79F606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 18:42:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C79F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0jE6penQ
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdd16d737bso30911925e9.3
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 10:42:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798224120; x=1798828920; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3nRA1EctKpXeFzRoO3uBRZdU/REpA5LOpbylTYOl3NM=;
        b=0jE6penQ9v50rFvsrD8qXqvWraQh6jLmOVYziehxaaJ08ATi6lizOVj/swgTvPRvaZ
         8xkSHk5I4BHZZ/ng/U7criAOXmCEcsj/LHgUBq3dC6qikttmCiCs9J8A+koBe1AtVF/f
         BRyWaqzNgbxuh3YasoSCBtT8v1i1tdNBVvHXYnIGlsOvNivMhXHj0T3ctyZ3YWUwFCnF
         m+2EtFgGXNKG/VLTT8isK64J4zgHk9ipT+hUOpa4Ldn5iAnI4wLpLdg7rm30GRdH27QN
         g8LdCCWMvPxv2MOPpX5mdCNyWQ873MgN6ztBpGzv40Z5rhxaU1xcZ6FUntl3vLxM8Qsl
         WfFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798224120; x=1798828920;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3nRA1EctKpXeFzRoO3uBRZdU/REpA5LOpbylTYOl3NM=;
        b=fTA806xuW207XMKvjmagoVRfBMTxhtJgKC8e68ihsS9Y+t/7o5SAtNe7tpB0V/9e+k
         p7uQmj2VP4D8f8KYRTk1tfGcNRLFRmjTGVAl9L2iKoEWtBgoMqZ/bMDf7WEAlPhfQzIk
         SZ+1HF4+18mX+v7aLIhcpsbYIwtDKK0fhKuIu3FQUrqMSfJPHWtUBzUqHEQZGsrGtvNR
         UE7yc4+4BgdsJ7s1lpuP8UNRmmOzeo/pgrLUwQKN6AWxtGSjrz/I5sr1BCZtZ+W2+Hbu
         WLesfLNnml6R2rImXKw8xcMe54CDK1H2NH/4w9qCixmQAQ27JTzwMJ+K2lImQzpt5OTE
         0PNg==
X-Gm-Message-State: AB4q+uHG0qs5Z8VJIs7bSnla8xjXtheAxYJlmBXCEoeP6IDmoRYoCegj
	sQLU4YnWW9lOY6VySwSlwsUBQ/peL/O/Xbqjd2Qddw/h0hBALbXhoNLmFMpk05A82IM=
X-Gm-Gg: AZFdTZdRMFvHa5Tmr+CZ/0U9Q32n0hfsZBVEbalZ3y0Lfb9wuC4cmF13NvWa/zvV0A5
	0HT4NV6BWMR7YjONyCI5D0bXI2nxnv6+kupCFmtSJ/SZvM0aGoMFArDLxGe0Z2Ok0Ces+ssUB3f
	+BjPwCJPsPdfKTvK7LX/ipCaytrWdE0ulJU5MW4IJ8EALvngIGJiru24oEMgKBbpNkwGG1HHnO1
	BaOvZgeMk/Rr2PS9gVEzMrkWjEe14x2v1xaP5WEqX8qCNTxFsHBw3yIvvV5O8ZhQJPs+x2E6U+h
	/8Q4AdUzChgM9zMcBNYri953vdjtRazN+wDoxyDz5QLlp5ize5qDR9JBNyUfHf+GRAaM4MSZsew
	6wAcFVEbFbfLjf8U2wBDRXG5WF3bELFWfeW/+5C04iKKzZfoHSAdtwK5ahI5g8eonBud4nmTwUG
	vioXqYkmPOD7lOv4OHgARlKezzdBIZ7Vh/Z1V+ODhq+TK1ADU1n3YFyCbJ3AYD3upaCFexw34Ee
	hizcwVl1Dr6zSTK3fyi6GVWngNo6Rutb7BROTAAbsY9qw0e4AVvO8NabW7Q3ebRR3eurD1ploZx
	6CL5PtJvih1ZU6hxfmwT/h/tVnRPP4r/w9pwvt23EkkYgwm0nKhlSImQiavn6GLKZcccHWWrCXn
	Nb1MzyK9uu/sm/KKYjXipW6sdQX8ih22Z92tdeXXJKoZwoveOoY714yw=
X-Received: by 2002:a05:600c:3f0d:b0:4bd:c97a:7e96 with SMTP id 5b1f17b1804b1-4bdcf8ba039mr179654345e9.30.1798224119555;
        Fri, 25 Dec 2026 10:41:59 -0800 (PST)
Received: from kube-dc-bastion.. (static.47.218.99.88.clients.your-server.de. [88.99.218.47])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134464036sm22541521f8f.10.2026.12.25.10.41.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:41:59 -0800 (PST)
From: Bohdan Tsap <bohdaq@gmail.com>
To: netdev@vger.kernel.org
Cc: john.fastabend@gmail.com,
	kuba@kernel.org,
	sd@queasysnail.net,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	dickson.wu@certik.com,
	linux-kselftest@vger.kernel.org,
	Bohdan Tsap <bohdaq@gmail.com>
Subject: [RFC net-next 0/2] tls: push pending open record on close
Date: Fri, 25 Dec 2026 19:41:41 +0100
Message-ID: <20261225184143.1976951-1-bohdaq@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Data queued with MSG_MORE is silently dropped when a kTLS socket is
closed without close_notify, while plain TCP sends it before the FIN.
The condition that pushed the open record on close was inverted in
2019 by 9354544cbccf ("net/tls: fix page double free on TX cleanup").
Patch 1 restores the push, patch 2 adds a selftest.

Posting as RFC because this changes behaviour that has been in place
for seven years. Questions:

 - Is restoring the push on close wanted, or is dropping the open
   record on close considered acceptable? If wanted, should it go to
   net with the Fixes tag instead?
 - shutdown(SHUT_WR) drops the open record the same way, since tls
   has no ->shutdown hook. Worth fixing in a follow-up?

Dickson Wu's "[PATCH net v6] tls: avoid blocking sends from workqueue
context" touches the same lines and keeps the open record dropped on
close as on base. The two conflict only in adjacent declarations in
tls_sk_proto_cleanup(). On top of v6, the open record becomes a normal
queued record, so in its no-waiter contexts an unsendable tail leads
to an abortive close rather than a FIN after silently dropped data.
I have not tested the two together; happy to rebase onto it.

Testing: reproducer and the tls selftest on net-next (the new test
fails before the fix; 978/978 after), on a KASAN, lockdep and kmemleak
kernel, including close() with a full send buffer, after a peer reset
and with SO_LINGER 0. Not tested: device offload (no hardware) and
async crypto. Written with an AI coding assistant, see the
Assisted-by trailers.

Bohdan Tsap (2):
  tls: push pending open record on close
  selftests: tls: check that close() sends data queued with MSG_MORE

 net/tls/tls_main.c                | 10 ++++++++--
 tools/testing/selftests/net/tls.c | 15 +++++++++++++++
 2 files changed, 23 insertions(+), 2 deletions(-)

-- 
2.43.0

