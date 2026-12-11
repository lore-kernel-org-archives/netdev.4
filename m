Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980758;
	b=cB3l54b5WXFbRXk+im8I2816r0xBOrEhhEdyXFv+Q2lHrMG9G0TQFJ7YewlrgkpQFmDz
	 uYFkM7XuqTwEVF09pMnzTkjAICg3FrzxKkxMzV/K8e7NKOlF4hUSeLT20j09V3QxLpWOU
	 XxwBm4tZrv9LuTtiHTrXkedLFAQVkEXlr0Yins/udWLMjsYjTSRizQLr+JupUcr3Piu43
	 2NtWgBgtIOY9idSUmQRSfGWaU35dgGEXljDJh8ZFqzPbx1OtcSl9isPZBJXbuLKdyUaBV
	 mVdfMP4R2z2MqRF4USL81J8iZ8EZTK9ZgYpgJ9H6fjPQQVyJvRQTIRdXM7ELoPUlP+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FkrmiBS3+MpwAy0n77s6HzvhR1pR6PkShEOO99K6iv0=;
	b=2RXWCKLTJFSdDy6jqRggMwrUKOlwRuYkJ7YULJpnJv4+EIU/5l7r82JI5k0G8+hG1SmJ
	 mtthed053iEJVcG+8b2K/AOF/c0hw6kMTk/izpy5M5zd8JiGIhGCt5UpWAG3cNPf82acN
	 e7evtBLjXjBvfHvyWWYH/0H0D/4sSiGEEtNyGIL4c2kNBFWgQzSxBmLZbKuGVWrMTUCh7
	 ri8C0ERFEGhoG7royRKSJh7Dg4Lq03U/h4Jgm0zu/8eXdIP2FYc5LFWONAiw0pl6eB5b3
	 tzg0TnYhKKB1HaKPmBvVi/a34Cfgxvdeh/ap5MYIFANglujXUV11vLvPzM3SBYGaMQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ft3mje6O;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BE3C606A330
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 09:19:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BE3C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ft3mje6O
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c55b2b09e44so117382266b.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 01:19:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796980756; x=1797585556; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FkrmiBS3+MpwAy0n77s6HzvhR1pR6PkShEOO99K6iv0=;
        b=Ft3mje6OqOXwOUOQj7Zl6f3EHDmD1/HGawdHuUUiMK5ub8vKiFefVW+RRuVr9yylL9
         aEAJnYkvdQ/JudJvkAOGb9HEO7TIJhXg0ocZ26XxWQuJBRDy11mXVFW8N52Lvf9jhrmS
         umG8Nz97fWXC8+4to0Mjak5m5LhFjtv9n0Ozf8fJggou/yvNjQUod48Qvvdvkpz22BqN
         O5KOL01J3su9TbK5K0AFGMiEVNq9n6BmLYrnDOGCKVjmbQioc+IYOg9Dx+cZI6rUkB8v
         +Nc9O0m/DRaWldN9Z3e9T8ojfaw1FCoSarDfi+BgljzAtX9Uxa138Dr5HtDrlEPFcjxS
         0TSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980756; x=1797585556;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FkrmiBS3+MpwAy0n77s6HzvhR1pR6PkShEOO99K6iv0=;
        b=c63Mu7fy2E6jM/x1R8OxyszSMsHPcjvZVQpYqZgiaG8opiOIagp1QP02FJZ39WQ1hr
         POIDNqSVWsVBPw5hxvGp5R9e0/tnhcMy6dR3Jg3qAnKjts6dwAuNSo8nLOPJwJe6visD
         5pMFgQSpqTyeWWOQ9PGfc5eaUKLxGD0CIgftVVKgd/ykDJQnYySW5b83rC0oB8J5txZn
         7c6RHhjBwhPr1ub4fiUA/Z8xyQHD4rQivq7yt3aWArQA4Cqqr6jdUVBsFOPg6ytpJPKE
         hy6Og5w5+I/tcia+IC6/ATK8fxmNQZNcwQCE1eiaYfbArD5mnAIg3Q+24Ly3YBWB8/b4
         3e+A==
X-Forwarded-Encrypted: i=1; AL+hErE/wasGIFEwDX4es5hhtMjjAytedWR99d3iLoA7U9Hqm4M2Inhqt0nPDXmI8L/rLtQYAwtycak=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXiBetGL/A+tyyoicQLhf2Eg1LdGmsy+Avy1mlO/n9SHF7gBUd
	YfkFyw7/Rf6tCIhSYPMkaVbcG0KtvaDoB8lCNlVEK6+YhzJEWyA9pi+3
X-Gm-Gg: AZFdTZdG/MLwkKdAnakEJK0ZMIb4DsUCxQct8YWdRPNlqzuwdhEi5S84jMfdJuws/Mo
	j1WRhrvJWjY5MhbbxsTZxem7asSOr00dXbcyIY5u0axeBvjtAVbEg9EEkq+oiTBy40eAuLa3FGC
	RA91Go8upCEbpxRa/OTI09MlE24LjyJcd512eUt4GJB9JUlONWafwwognuUYODhgtJ3V+6YxU7f
	W9C4CXGNLeA25efWPDIYgNrMmIbdAAWcHjCeDPDpEEdAMIC4Ewfkz8fw3aM+h3X7SPnhCveYlcz
	ZFJHbHCMeBF5f0zJzS55buCgiXEW3MJ6ISqw8wAFAYpM+YFoqUXD3HClJAiRQWCaSsmmdrn5uz+
	yM5qTPSlRpK4zsGfbe2NRl7+E1kRvOfRT6vcPU6oAAs4Mi+rH5DsCk6WKFZ4pNXn665g26KES1P
	YXNjIKd4rt/TLk0cqzh35ngcad4Wl92wGkHpjXcqMoyTIUjBVifoYelg+Ijw0Tjzpv4QnMI1EoE
	3+Wx8MEPEYYin/LmYOP6wc5h4eDcE3mePXYxKlaKwDC9fHGF2UUCbIt18kboFLyROTPbPM9T9Jc
	6ufRKgbuWDcU1cyOq7KMUr/kdp/kVe6wl5Abu9/2OHQV//S/
X-Received: by 2002:a17:907:9611:b0:c50:5cd7:2901 with SMTP id a640c23a62f3a-c55d114ce3bmr146882966b.23.1796980755750;
        Fri, 11 Dec 2026 01:19:15 -0800 (PST)
Received: from Air-pasichndev ([188.163.8.107])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc812dsm60074866b.77.2026.12.11.01.19.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 01:19:15 -0800 (PST)
From: Andrii Pasichnyk <apasichnik9@gmail.com>
To: "Jason A . Donenfeld" <Jason@zx2c4.com>
Cc: wireguard@lists.zx2c4.com,
	netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v4 0/3] wireguard: two fixes for peer removal, and a selftest
Date: Fri, 11 Dec 2026 11:19:11 +0200
Message-ID: <20261211091914.20358-1-apasichnik9@gmail.com>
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

Removing a peer while its receive queue is busy can leave packets on
the per-peer receive queue. Each of them holds a keypair and a peer
reference, so the peer and the keypair are never freed, their key
material is never zeroed, and the peer stays in index_hashtable. Patch 1
frees what is left.

Patch 2 closes a window that the Sashiko review of v3 pointed out: the
peer's transmit_packet_work can still be running when
peer_remove_after_dead() drops its reference, and the worker reads the
peer after its own last put. I have not reproduced this one.

Patch 3 adds the test Jason asked for in the v1 thread to netns.sh. It
covers patch 1 only.

Tested on mainline b3b75d4f18c4 (7.4-rc6+) with the WireGuard selftest
VM (x86_64 KVM):

  all three, 4 vCPUs:                       pass
  all three, NR_CPUS=1:                     pass
  all three, NR_CPUS=1, 200 removals:       pass, nothing leaked
  all three, NR_CPUS=1, DEBUG_KERNEL=yes:   pass
  all three, 4 vCPUs, DEBUG_KERNEL=yes:     pass
  patch 3 only, NR_CPUS=1:                  fail, 4 peers and 4 keypairs
                                            "merely created"

The DEBUG_KERNEL runs (KASAN, kmemleak, lockdep) reported nothing, but
the flood is slow there and few packets are queued at the removals, so
they say little about the leak itself. No run exercises the window
patch 2 closes.

Changes in v4:
- Patch 1: the comment and the commit message no longer claim that
  tx_queue entries keep the peer alive, which was wrong. The commit
  message mentions the key material and the index_hashtable entry that
  a leaked peer leaves behind. It also corrects how the bug was found:
  by an LLM review of the removal path, then checked by hand and on the
  router, not first hit on the router as v3 and my reply to the v2
  thread said.
- Patch 2: new, flush transmit_packet_work before the final put.
- Patch 3: the comment above the loop says that the leak is only caught
  reliably with NR_CPUS=1.
- Rebased on mainline b3b75d4f18c4.

v3: https://lore.kernel.org/netdev/20261127102243.49405-1-apasichnik9@gmail.com/
v2: https://lore.kernel.org/netdev/20261126094722.73025-1-apasichnik9@gmail.com/
v1: https://lore.kernel.org/netdev/20261003201625.4572-1-apasichnik9@gmail.com/

Andrii Pasichnyk (3):
  wireguard: peer: free packets left on the receive queue on removal
  wireguard: peer: wait for transmit_packet_work on removal
  wireguard: selftests: remove a peer under load

 drivers/net/wireguard/peer.c                  | 31 +++++++++++++++++--
 tools/testing/selftests/wireguard/netns.sh    | 16 ++++++++++
 .../selftests/wireguard/qemu/kernel.config    |  2 +-
 3 files changed, 46 insertions(+), 3 deletions(-)


base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
-- 
2.43.0

