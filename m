Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551006;
	b=lhxYNgk+74p+DuHJkAdwvX30IEQmYMdCsAiReoAy+/BpAgo6hyY1h6Eqx62zlsz4rOs/
	 X1gWTl0z+jqnrHYnGy16LvQ8ZI5fXvudxvZRfBrYFfE19UPfQqIGMwILz9oULUA2lnGwu
	 D1CFBjb54rRieWr6C/0WyPk+6vSDzj4sdI1TbPtc/+er77/FSmRDQtCQTq36L448Obfg4
	 Exnp3lGfjKIRtnoIH4WRGbKUxbRbL/VBjl1L93mjRvfxPCioQLlf4yYpA++ZJsbMaIURj
	 rUKYhHofzJ1zQUZHIf3N8lbYgAN1ydGNcU/j20cgLQfeBheTkLVxyQw4fOz5mYeiO/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Cc:In-Reply-To:References;
	bh=k1bN6R6NnJLHErOUAHSMfH7fVzo0qa3d/FsSP6iX5zc=;
	b=2A/xRGGgsPgzc3IB1arIExtaTyX/2sdqflXZz2jt13IOmbkjy+Xp5qlqOXh6kiiT2pwj
	 EYrxQWm8NUPSU62s8NCZKeSjSUKNLQX8dtG+d/U0JdrFpGWzZCE3TaEsRCjQoqGzO4DEs
	 26vSnSb2qWt5zrezOpls6DQew0h9TT2+9doR4QoI0Pl+5pn1PkePWUClx7sGSQqEyGKYp
	 1VVp8WKtxwgPCo/9/O7f41x7bBQw5F5NXQi/URMGBWc59p4y8V6WO2FXzuVDgXyIXSl5J
	 fVLZBQ8wHsv9m8q3jhqLtxCRIZfznEUVzC2+RcUO3nOaz6gHespH+nR+mKXYWQz74iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VWUdZJj8;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24122606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 09:56:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24122606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VWUdZJj8
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c516a192844so321506866b.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 01:56:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551004; x=1797155804; darn=vger.kernel.org;
        h=references:in-reply-to:cc:content-transfer-encoding:content-type
         :mime-version:message-id:date:subject:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k1bN6R6NnJLHErOUAHSMfH7fVzo0qa3d/FsSP6iX5zc=;
        b=VWUdZJj86gFgAB2zs18fcCIlgYFlvTPfwpr4aZEzdQSMmEXrsdbH/jZmVhVnMRRn81
         W1NLrO3lqKTai3pFGKRtr5lHUKYAKYmefBdWEjiS3Bo7SGwhQ8dOOgJsTa6nhF6vbYYQ
         +xSMNXxwhh4eIDWxUn6S9CLrDthP/4VcAJJyoc/mRoxqxXzgCxBOBpg/PgmV6p4b2eTv
         uiFLP24QEMwYcrt7FyataRu9YTnKgvSZmO66aQoWLyTtSGTih4cMjWTizN6iyJ+ny1Bm
         6LzV+LtAtjVPB5viUuUOKkzi6iw6xiGYQE65KQ0NqwXalmBBbeAJz/xeJpDWem3N1ZRY
         uhgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551004; x=1797155804;
        h=references:in-reply-to:cc:content-transfer-encoding:content-type
         :mime-version:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k1bN6R6NnJLHErOUAHSMfH7fVzo0qa3d/FsSP6iX5zc=;
        b=a8EPAJguf+OqcPVBcaAZo/gZXetqvV3Rawb8Vif3R1i7sB2eefKG0sUckn/UTnPyVf
         dyN0Iu0sGVy/k74Zp0pbOPhQULcAQko8Sc7tR3ZOJJM/S80Y11TDOR/7aF6uHtjtBMlI
         f10XOrDQ0ztDHtJDg2ZABVml+iSJBmawLDpGAHGVY+Ugmn2QLqdZjKp136ZUQLPGKlsF
         uE3yIMhhVFBdoYCBjdxZCPIt5hGKSOAHdyisxjBH+x0FVor32RFVE7LNpLlhIi/4apqO
         x+O2TDZGxJRKlFlIhCcLb69KD+0wDesHoTskV5figmx7lkXI7VbhOqdPeA8o7i7XcWz5
         heIg==
X-Forwarded-Encrypted: i=1; AL+hErHAQ2mEEqFkX45yE5A9FGw7nLT7D5j/LnDPzo3tHoQ0VTu5GpCVCtBu0V6dur2SieSAXLMfj7k=@vger.kernel.org
X-Gm-Message-State: APuU4Z8UrsXjUFTMCczDttGPBqtd42BpVCs9VmNdnVOGpZZ354I8oCbQ
	4YS7HfzGJAzjuuJ6kLa1iWDqA50KskOZVi9JZfa8oz7xsYpNMIaG+bO3FHHE9KcyW28=
X-Gm-Gg: AZFdTZecCmmCAXpej6QS21M9OZUKipNz3t3hCFCNZe4tSE9KmDx7HN7tWQfJotymlRq
	h2FQuZBf9SKXHZooUOwYfUcQ4kZuW2uC6ldh24Asr9RAPpgEuZ0M08w8maNzmgH2p9OUPS+1lgC
	laWCUithrdXjgSY+MumWZIWzG6f5v/UOv6Aw9tdncEu64vmkL6VpHIFJysUNBk39wZxvhpJ/uEo
	v46x+USDU6uOjYiyIuUzNk7NEzAMrbJ23DswefGeALYAkm/lZeuT+IxUmGBGrf2JrPFJ7AtA1Pg
	Jpbfj8mCCvv5wHhtNLQQacvu5D9OFiDexFl2JfiL6tTukSOKijLyd/2ZtD6CLDIDxyHYixfLp2R
	3ujYZ5ZkGBSDXCu2MBMa9bBvm2sCJyfqSG/D9M4WBOEbSRjpVbZgZtH+XhNUfsL+fMJA9rD8jdO
	GT3kVVo7MpX/Nl7oWlGYF2Cet1QOCBvlECZwHnaKnwirE/Z2ZiaAGKPkH3L8oXoay1rxvJP+wQr
	shejuKWtpXbVECOMoV/W8zqy/L0gof9V2EB03mv5rrrnf+8xFqccRs5k8tCKmZ2XlsUMCc0QUqd
	GTtgqhHl6v7FipzHHYmz
X-Received: by 2002:a17:907:969e:b0:c40:33d:f06f with SMTP id a640c23a62f3a-c526255977fmr451167266b.39.1796551004385;
        Sun, 06 Dec 2026 01:56:44 -0800 (PST)
Received: from gmail.com ([79.137.174.228])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5536c7e210sm120699966b.73.2026.12.06.01.56.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 01:56:43 -0800 (PST)
From: Alexander Lopintsev <cldlss@gmail.com>
To: netdev-bot+sashiko@kernel.org
Subject: Re: [PATCH net] iavf: restore queues after failed VF reset
Date: Sun, 06 Dec 2026 12:56:18 +0300
Message-ID: <179655097811.61544.12479042302913018291.iavf-reply@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com, intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
In-Reply-To: <179637402858.3146.6755658258482535238@kernel.org>
References: <20261203083936.79920-1-cldlss@gmail.com> <179637402858.3146.6755658258482535238@kernel.org>

Hi,

Thanks for the review. I have prepared v2 with the following changes:

- Reconcile the current primary/UC/MC filters only on the registered
  recovery path, with address-list locking kept out of early disable_vf.
  Preserve pending DEL for acknowledged filters, cancel stale unsent ADD
  and rearm current additions even after a local ADD-send failure.
- Classify the complete current address set before any allocation can
  fail. Check primary/UC/MC preparation before allocating queue resources;
  an error leaves the adapter DOWN for the existing watchdog to retry.
- Retry an idle DOWN interface which retains IFF_UP, including a restart
  skipped before resume attaches it. Publish resume reset intent under
  RTNL and the netdev lock so finish-config cannot start queues ahead of it.
- Give partial traffic-IRQ request unwind one owner and skip unused
  vectors, so the shared queue-start path can be retried safely.
- Clarify that the old dev_close() path required administrative reopening;
  this change adds automatic restart after successful reinitialization.

The VLAN/cloud-filter lifetime issue and the missing address-list lock in
iavf_clear_mac_filters() also exist in the baseline. This patch remains
limited to queue recovery and its UC/MC replay, without promising complete
VLAN/ADq/FDIR restoration or changing the old close path.

The final source passes 39 source-extracted C checks on current-net and
the matching Ubuntu backport, including ASan/UBSan, plus the prior ten
finish-config checks. These use kernel API, PF and allocator stubs; they
do not prove real allocation-failure, early-probe or PM/locking behavior.
Current-net iavf builds pass under x86 allmodconfig and allyesconfig with
W=1 and -Werror for iavf_main.c. These are driver builds; the current net
kernel was not booted.

Hardware A/B of the final Ubuntu 7.0.0-38-generic backport passed: v2
recovered after one injected post-reset Admin Queue -53 while the baseline
remained without carrier for the 30-second observation window. IFF_UP was
preserved; normal ring-resize resets passed for both. The clean corrected
module then ran for 14h52m under normal traffic, with zero errors/drops
and no new iavf or kernel warning messages. Kernel networking selftests
and lockdep have not been run. The original PF reset trigger is unknown.

Test sources and lab-only hook:
https://github.com/alopintsev/iavf-recovery

pw-bot: cr
