Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145116;
	b=kFIT2CMS8N08x2okU9nidQcPifeZ5FkHUYUrnzJd1LI+sUAJ/oTBk5QcBSUkRiVwwQKh
	 08hpn/n3P5Fs+yAITuTFbIIsJvOzTeGgv19Ef8TwKyEQkOZorxuVFNB9YLEN/fye2QI9R
	 iZFTIaycW73YfjcTN1yQgofXF65egP954gpOWWEjD9bIJg/t5YSZuzRvZyvFhQbEMQZfk
	 WZI5Vs1jnxcda6L4ppXhtDpk8KZzfSfd/ACuglLvwdxrZZ9oscByx1w3qV/cYdzWsUWty
	 IpxX5baYGFO05Y2l6rGGWFIXGhpq8QmZIdLI9WY4aPb1mY8Ol4YvWyyxRUm/GWYbBkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=VkF3hjhvjxxTRRImvvH/jVTlppfTVpd/IMxnsBzDy58=;
	b=nukPsgkzGRgFXE8RFH3C33TYb2asKOqGfDAO+ob+rxqkpWZgcG/RsmXrmGqAPnVA5OW/
	 q/4MLefXRvfK/TMVtaHn1YUvzLt6CzZa3EqbJRnOffs3gPYik/i2yKYWBzBK6iOtcrkKT
	 CF/A3zG6QAfakrbAxCN4vtPBIfG+9yRDpSMAXnKyPhcWdYuoTFcBdoQdQ8zlqqAU7TY2v
	 kcY5md+GCcRbzOT/K2Wl3fRcfCk873TEnlf/p4YZHPMYLvEQ3HIx+A4gVEWAiB3PbNDhA
	 W5J8/yABr4nnWntgGobgPKMPiLGxNyXoDm3WYQI1SnKhYyTvqcs5KrRXka4Pap2i/QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b="OG/P8B8U";
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D15606A320
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 20:45:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41D15606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=OG/P8B8U
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-9247e3ea98cso26709296d6.1
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 12:45:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798145115; x=1798749915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VkF3hjhvjxxTRRImvvH/jVTlppfTVpd/IMxnsBzDy58=;
        b=OG/P8B8UG2I+kj+YJjxRI8MHpJuF5jgN46Diw3xCTIbrglGi319RZSlHpCga9vyOnM
         ibNOmGG6louoMKzCSSmfhXswImcADDxHYW3sd/kSSY5YO7iZwFukAIToSew98v6Zl1yl
         iEEiLmBC9wghZGSLoRSorJP6WJWWlS5GaSv7o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145115; x=1798749915;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VkF3hjhvjxxTRRImvvH/jVTlppfTVpd/IMxnsBzDy58=;
        b=qXgBoaRsfb2x5/6B3EnRaxeF2fURCbCy5CVApbB5I1F1PlLfiorD5ZXtltXXMJStZ3
         aisi7Gx+NKJ4W5gDqvrw/cb+b35W8Yn8AapUcxoaJXNgHV9xP7fDJI56bzS02HVt22QV
         ++BYRVvMtJTJ0+t9Q3clTk03Xb5/7z8F0iJBP/IeGAF1Z91udI97iagM+gUVV2hEoaS/
         KIn9JrqADJlAwyePzVfsQ6Lx2FS+0IEerirkWKF7CE7vnYjs+Pz+meOnpdbCQYnYPdYb
         wndd4fxEDDkLkHRc7ND8uZ4qRt00WxkC4xBnoIn5tHkpvoVmATqc9gDYvcgvqYDitxzw
         oMvA==
X-Gm-Message-State: AB4q+uHmA0Cs7782eudsczV7p7pl2BnQgvYWRpLSsTow1OZTSaJLSMEM
	3vzFdnBDhQF4ITxWlD2kYvEtiEAPx8fZsb4+ahemqo9hHn6dKCwSGGT3RFpJsrPbWMmY2oHbsoT
	4CXI5ZQ==
X-Gm-Gg: AZFdTZcyr+QDhfiV68sNRoPB4qgFO04GfgI9EQ1v/DIM1so+iIS3Hfi/BMoJVw3QITD
	LBjke7kYDzrtfAWh4rOQIAhhygdCxxXtowco3m8Tbq56gnt0mY+Jt8b/3JZT4eidQ1rvWO1xkEg
	gV4yf+lmPyJk8BE+D72W6XjtY01CmAoo83K2kc3WYHBvpHeWndEH9QlwBdOd9uFvS/wpBUM1Ldb
	2Z3pS0FFk5/5Ys3m2hKHI6v0myNIJmfRW3uob5cFgvs8hS38GpniKNhtCOip8Y0CSzhS710R10B
	+ycMu9slRxcjbMVCzyLRnPdBP3zXvjAIe06R/W6RbZYICoPuFGopj4h9ubmCSqCBeuMljVAdvc9
	7aibjJicu2TUy/lQHxUBAz+ad5GO91HBMyByLqj7a6/zRb/Ay4CG0F4b6txKwXuFAzMkXos2ndR
	LszeDhQmuqYn00V482+LtdmK2YAWneE6oN3bQYJpvGnUVSP5pmcgcPoNLZTlXTXsapKNwbt7io7
	pEyPjByRar4gPkQjRLcvrKVBGSRmTBwssoikzmPESJtsZXhA4rBZWFzu0zo6wUeDDUy/N2quA8Y
	gtJ1v/1xtDx428/Le3gHRYaHBgLzvSlrZgs2llJh/1IltZHnS/QFRMbOlcZYX5CA2CeaHodvJJ7
	3gMGjdebDaBAzP1QXTnmjB4HKqc7lkdMKt1mfiHlFkPlZHueRCXA+r+TTfHLfhnvS/BlVxXwx5C
	U4AsHCb6cdh5FmbQPywecU9Os0/ysfJjxpMX7oVBIqzso=
X-Received: by 2002:a05:6214:cc1:b0:924:88d2:14f9 with SMTP id 6a1803df08f44-9249fd7ff4amr176273606d6.29.1798145115187;
        Thu, 24 Dec 2026 12:45:15 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-926608ba563sm9567666d6.11.2026.12.24.12.45.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:45:14 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Victor Nogueira <victor@mojatatu.com>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	stable@vger.kernel.org,
	syzbot+00f5a4ef4bcb8f4d19f1@syzkaller.appspotmail.com,
	Sashiko <sashiko-bot@kernel.org>,
	Kyle Zeng <kylebot@openai.com>
Subject: [PATCH net 0/2] net/sched: fix qdisc destroy-time timer and backlog races
Date: Thu, 24 Dec 2026 15:44:55 -0500
Message-ID: <SER-QDTR.v1.r0.20261224151213@mojatatu.com>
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

This series fixes two races in the qdisc destroy-time teardown path that
become reachable after commit 47e8dbb6e763 ("net/sched: do not reset queues
in graft operations").

Patch 1/2 serialises the SFQ perturbation rehash with reset using a private
per-qdisc lock: the timer runs sfq_rehash() while the destroy-time reset
walks the same slot lists and frees the same skbs. The timer takes the root
lock and then perturb_lock; sfq_reset() takes perturb_lock alone on the
destroy path, so the ordering is always root lock -> perturb_lock and the
lists cannot be corrupted.

The other autonomous qdisc timers (RED, PIE, FQ-PIE and DualPI2) only read
and write scalar probability and timestamp state of a qdisc that is being
freed, not pointers or packet lists. Their destroy-time reset races are
pre-existing scalar data races and are left out of this stable regression
series (they can be handled separately as hardening).

Patch 2/2 prevents qdisc_tree_reduce_backlog() from following a numeric
parent handle after the parent hierarchy has been unlinked or replaced. It
requires the parent class leaf to still point back to the child, and
reduces a purged child before repointing its parent leaf in
qdisc_replace(), prio_tune() and multiq_tune().

The HTB-offload live-leaf-move race is a separate pre-existing offload-only
issue (Fixes: d03b195b5aa0), left as a separate follow-up; the SFQ private
lock covers the other two HTB-offload reset findings for SFQ.

The destroy-time timer/reset corruption was reported by syzbot and by
Sashiko (nipa) in its review of Kyle Zeng's earlier series:
https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261030042312.74363-1-kylebot%40openai.com
https://syzkaller.appspot.com/bug?extid=00f5a4ef4bcb8f4d19f1
Sashiko (gemini) reported the detached-child backlog walk in its review of
Eric Dumazet's earlier posting:
https://sashiko.dev/#/patchset/20261106161455.2412769-1-edumazet%40kernel.org

Kyle Zeng authored the earlier combined series and Eric Dumazet posted the
withdrawn tree-lock patch; the patches carry their links.

Patch 1/2 was verified with a KASAN A/B reproducer for the SFQ perturb
rehash/reset corruption; patch 2/2 with a KASAN A/B reproducer for the
detached-parent backlog lookup and parent-accounting regression tests.
Both patches were run through the qdisc tdc category.
