Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928528;
	b=gmALfdcCVK3cUD4N+T0+6+V+DaVIJbh7EQtm6vLxb8KiNyFQrdywn0notQIM9UXojxwe
	 oTFpDwkf2m0uuSa1ksxeHIJrrNGC3bd3c3kqWgVLbAm9KzL/IVB5ZUNz/2OK+GgXPkPMR
	 F+1IQa7de7NkbDbq0JP/T3d2s5OnCC3XYuXYhcuKuIhZf10pzcaLmifK/OD9y24xhzecN
	 3v2sNvXxL+uJjshQtf7mrQuQFF5B7VNIOyiArN4E13dJlZtm2+GX8SHUrbEZ/M0kdqJK7
	 A0ut4ZdXdFAsB+ZoPTm6LTC2scKPAHJiXQ444CMAVLy08KrG6Ws28UyIjzQ6l7Rhq4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8hrwW7gTJFr0Slxhv/kKzEsN08JNVQpqvaL3rL9W6m4=;
	b=InmBgrR4xqd4UQlq5CD+97y8l5IKSlPwRUXrmss/T25w3Z444F0+0j43x+N3ekav39Et
	 R1sZTFAVr00fKIP5YZ1FrF4j/G/9FCc4z3sBeX/wdBEE6kM3Tx6HdnaWoKHoMl/lKzNmO
	 TKBgYXVViY9lKCmoitkvMgh8hpoqyp5AMOuKqR8igzDFvrdPHb42pDM7mAqHCXzxzmUHn
	 efROcqQXh2y6YJinzIq6MSD8k7Z7py9BJPxh0ZYjiI0xd7evJ2rJS02bhjsJ7YRWLkzCv
	 i8GD3pYoH3VJY/KwNjYM/e4HMABUjmkGMVMPPowso+cUc/1QyGRwl1KwBPctV9PLYEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=GUtoxZHN;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 650DE606A33C
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 18:48:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 650DE606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=GUtoxZHN
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b439e37813so56205a91.3
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 10:48:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796928527; x=1797533327; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8hrwW7gTJFr0Slxhv/kKzEsN08JNVQpqvaL3rL9W6m4=;
        b=GUtoxZHNmvfb6n8nPMbnkrJ1CZmVi0RgjRTtD2I8ENMVkMcndFf+q7rd++QQDQsmYb
         4PsHGOm6MnCiSFG+NWtaAZ0sVqxsbVZCMWjYd2reCczFenBuKgd8tm1CN54ZhnDiA4mr
         boEnuC1B1FzBbh0NET7IR1qqlFsCTrYo5DY6cT9cZaeXKx3BCOvlIv6CChTJiCPaFxMd
         pwnt8vgxkqzRtSiuWlho+060f44Neaw37i/jEfIFlSLyJKzg8OHFsiMt0FzQbqY1UlSa
         dOu7Hq3GGGf2TA0gw2pyukjS/4qE7zG5ik4hkeOZN0RCW1xGDlflfyxax5r9WKOfYUwb
         R7IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928527; x=1797533327;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8hrwW7gTJFr0Slxhv/kKzEsN08JNVQpqvaL3rL9W6m4=;
        b=zl5O2x75TZFs7QQ1fpqpB9caN9ubZ6DRXmcZeTDXjcwWMZVITT7Y7Gf06YUf8VQddi
         T2GtZ1w9GyfwGlQmTg34/sZOBeCwSs+y680lKpH+JtVDFmTx9oUhY+E6H4JqlvTiEXZE
         qRjPh6qmJfYNyFMgRugdJungRQaVeMTi914yTVKyfhQTPQCqQaK4AeeO6Y6lODfQ4ebU
         qD+XFD4fXInh3vfWq3B6J7WDyI6ljIR5S2ZX1WaKwzjL7EIq1Aji8maIx+EhWNb24jxT
         GD+QNLQOar9l6T/U0svVeJImHhv43k4l8So27Aeozq8ur8dKfqVKJsUus1JGwWrV68oD
         3Ibw==
X-Gm-Message-State: AB4q+uFz+AkxF+o6V7LFP8mbM6yPbXia++m+1E+VTmFV456S8EQfeFFi
	KON4HG0gMRJQGkKS0CERh7kowOnrKq7hlHDqSwLgXwpvDGURddume0jW/omnErAze9+oaWBcCeh
	5sD+sOpr/6WDB/5Qr7fMacwTP5OMQhI+FP9A1
X-Gm-Gg: AZFdTZdFTIGrucPAnGrImYpaBmG95sHj50OECmWDgUxajAq1zgyyRVfdWNLpyWegrWa
	Ud/o1k32rl7y4CRG8AwfQBVbqmkVFQRptpWZ13bijg/XllPUIHwCAMchw8uvRSD7DHku5rw1JGt
	gaOzNNb3f+iRUY/tuf4DVrq+3C1sepVRIHezPbDXNiHM2FAVpQFziGtv1J8UQSzpXhNW51TTPes
	FqMux5+a+BQW0FuHI532U2ofss2A23vW0ObTiqNFumA/IluYfP6VoxpwnAQhI9fdyFOj+OQzRzo
	XpfYNGv2dAffcQNcEXjW0yHKK/0MrGaAG+aD/07fayTGU6C2HAwcLYe1lfHlAapwM5MJ5ZCY2Vu
	g9ba7j/ZCg5bZ7Zr44XBfib9xxj5a4hH/2CA=
X-Received: by 2002:a17:90b:528b:b0:3b0:bd53:8e5d with SMTP id 98e67ed59e1d1-3b86f71b2e4mr6047188a91.58.1796928526611;
        Thu, 10 Dec 2026 10:48:46 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([208.88.159.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8b9985566sm52592a91.4.2026.12.10.10.48.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:48:46 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [10.17.2.234])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id EAB91400B7;
	Thu, 10 Dec 2026 11:48:45 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id E4DE0DCE176; Thu, 10 Dec 2026 11:48:45 -0700 (MST)
From: Rishikesh Jethwani <rjethwani@purestorage.com>
To: netdev@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	John Fastabend <john.fastabend@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Willem de Bruijn <willemb@google.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Joe Damato <joe@dama.to>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Rishikesh Jethwani <rjethwani@purestorage.com>
Subject: [PATCH net v5 0/8] tls: device: don't put offload plaintext on the wire
Date: Thu, 10 Dec 2026 11:46:49 -0700
Message-ID: <20261210184843.1791918-1-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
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

On TX, skb->decrypted marks data that still needs device crypto.
Patches 1-3 make that mark reliable and act on it:

  1. Keep TLS offload data out of unmarked skbs in
     tcp_sendmsg_locked(). A send() racing with setsockopt(TLS_TX)
     could get past the write queue fence and leave the next TLS
     records in an unmarked skb.
  2. Make kTLS software fallback encrypt only marked skbs and clear the
     mark on its output. A second pass at a bond slave then leaves the
     ciphertext alone.
  3. Require the mark for NIC TLS offload so the NIC does not encrypt
     fallback output from an upper device a second time.

Patch 2 depends on patch 1 and on commit 7a4b2f431908 ("net: don't
fragment decrypted skbs"), already in net. Without them, TLS records
can reach the fallback unmarked and leave in the clear.

Patches 4-8 add the regression tests
and the helpers they need, and patch 6 documents in the README the
dedicated port its bond tests need. The tests use the bond and macvlan
options added to drivers/net/hw/config.

We found the bond issue by manual inspection. Sashiko raised the
upper-device case during review, and we confirmed it by inspecting the
TX path. Chris Mason's review bots found the setsockopt() race and
reproduced it with a module that makes veth claim TLS offload.

On two mlx5 hosts with TLS 1.2 AES-GCM-128, before the fixes the idle
bond-bounce and macvlan tests returned mismatched echoes and the
in-flight bond bounce made the peer fail decryption with EBADMSG. All
three passed with the series. Plaintext exposure is inferred from the
code, not a wire capture. On the same hosts, a single run of patch 8's
race failed 22 times in 30 without patch 1 and passed 25 times in 25
with the series, so the test runs it five times. PSP and other drivers
were checked by inspection only.

Backport 7a4b2f431908 and patches 1-3 together, in order. Patch 2
needs fc6d80eb5044, already in 5.10.y, 5.15.y and 6.1.y. Patch 3
relies on patch 2 clearing the mark on fallback output, so do not
split them. Before v6.5, TLS offload data goes through
do_tcp_sendpages(), so patch 1 needs the same check there, and the PSP
condition goes away where PSP does not exist. Before v6.10, check
skb->decrypted under CONFIG_TLS_DEVICE. Before v6.5, the TLS offload
helper takes a socket, so patch 3 must check the skb at its callers.

Changes in v5:
- Add patch 1: a send() racing with setsockopt(TLS_TX) could put TLS
  records in an unmarked skb, which patch 2 then sent in the clear
  (Chris Mason), and patch 8 to test it.
- Drop v4 patch 3, the start marker bypass removal. It changed no
  behavior, its warning could be triggered by the same race, and a
  cleanup belongs in net-next.
- Patch 4: also reap a command still running when an exception aborts
  its bkg() context, with SIGKILL after the timeout and without resuming
  it, so that TimeoutExpired no longer replaces the exception.

Changes in v4:
- Rebase on net and drop v3 patches 1 and 9. The fragmentation fix
  (7a4b2f431908) is now in net; patch 1 lists it as a stable
  prerequisite.
- Document which skbs bypass NIC TLS offload after patch 2.
- Keep ordinary background commands in the runner's process group so
  they still receive its signals. Give the bond link-up worker its own
  group so the test can stop it and its child on timeout or interruption.
- Require a dedicated port for the bond tests. Restore the configured
  addresses and check peer reachability from each one instead of
  replaying host routes.
- Cap the client's RTO only for the in-flight bounce. Skip that case if
  TCP_RTO_MAX_MS is unavailable.

Changes in v3:
- Add patch 1: IP fragmentation can strip the mark before TX
  validation, so patch 2 needs it, also in stable.
- Patch 2 (v2 1/3): code unchanged apart from comments. Say how the
  bug was found, and correct the stable prerequisite to 5.10.x.
- Add patch 3: the NIC re-encrypting fallback output from an upper
  device (Sashiko).
- Add patch 4: remove the start marker bypass that patch 2 makes
  unreachable.
- Replace v2 2/3 with patches 5 and 6: kill the whole process group
  of a command that times out or fails to report ready, not only the
  direct child (Sashiko), and add the bkg() timeout as its own patch.
- Patch 7 (v2 3/3): wait for slave and bond carrier and for the peer
  after a bounce (Sashiko); check IPv4 before building the bond
  (Sashiko); fix the -T help text (Sashiko); verify that the NIC's
  routes come back on cleanup; run the bond tests last.
- Add patches 8 and 9: tests for the upper device reroute and the
  fragmentation fixes.
- Add this cover letter.

v2: https://lore.kernel.org/netdev/20261119191341.4089157-1-rjethwani@purestorage.com/
v3: https://lore.kernel.org/netdev/20261204235642.36653-1-rjethwani@purestorage.com/
v4: https://lore.kernel.org/netdev/20261209030310.1207320-1-rjethwani@purestorage.com/

Rishikesh Jethwani (8):
  tcp: don't add TLS offload data to an unmarked skb
  tls: device: keep tls_sw_fallback() from encrypting its own output
  tls: device: don't let the NIC encrypt fallback output again
  selftests: net: py: reap commands that fail to report ready
  selftests: net: py: add a timeout argument to bkg()
  selftests: net: add TLS offload over bond tests
  selftests: net: test TLS fallback after rerouting to an upper device
  selftests: net: test TLS_TX racing with a blocked send()

 Documentation/networking/tls-offload.rst      |   4 +
 include/net/tls.h                             |   3 +-
 net/ipv4/tcp.c                                |   8 +-
 net/tls/tls_device.c                          |   4 +-
 net/tls/tls_device_fallback.c                 |   6 +
 .../testing/selftests/drivers/net/README.rst  |   9 +
 .../testing/selftests/drivers/net/hw/Makefile |   2 +
 tools/testing/selftests/drivers/net/hw/config |   2 +
 .../selftests/drivers/net/hw/tls_hw_offload.c | 478 +++++++++++-
 .../drivers/net/hw/tls_hw_offload.py          | 681 +++++++++++++++++-
 tools/testing/selftests/net/lib/py/utils.py   |  82 ++-
 11 files changed, 1228 insertions(+), 51 deletions(-)

-- 
2.50.1

