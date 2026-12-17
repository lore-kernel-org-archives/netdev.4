Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797476757;
	b=ezN4rgYQGfjWwSqYGytrP7vZP1JqKwrd5lE3MFf/yn2G3owkGE9Yjg3kHIS+zrYb5kl+
	 1Ssn5WqHiBAJe9guWNWTHUOBO9CDMm38w3uDHYWfJLzsRwJdtrzGQUnJKls7lw2ywvF1l
	 lU4/9PWfei5lYtT5hWNBVPoRwtnDQSf7oTLIf3WxVRHxkT5bj2KQLu0NcBDh1zkbQ857F
	 7yhv1Z9T6aosEK6MswOPt8AUGyWoyczZsfwnfExsYfaDXPQwm58T18kJS0xUhcC1kUZpl
	 YUY0F76/geMEl5MeSW/XRzC/LGpGFmeyGSfmyQ6/HfbU7a5XiTP9LnqH6AXECOlKcsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=7WRKwjp5QIwmtVY1gElUFCVgkKukjHr73SDDvWONu7o=;
	b=rYa8dm5etIlmuubsbATM7r7wAoy/fAY5XuOLpC6ZLME61xhnb6tvWlCJxsKlrn68isrd
	 ntlVGwgYjtC4Lq89w2cPrnoU5H97W+DjFUiXapLOzkQizN8oHUqNwTUQ1RXbRdpwFYz6/
	 J83/zFDVRSYUSqHPVxA0lw4/NzTlDQl9PvXlzW+3flcYxINMbfIcu7vvF0fWoACM1Ptfz
	 OZzsNZrDXx+MG/fcxEUiXxaZDTM5Y+5Se+te+T+xLrEUWc/As5NZyBzvjO1EJa04rofaa
	 DQxSRZhwK9A6qqeJ04IAL6Kqi20PGo0RBdXT1HddxVAPT4Pc3xkqiM0m5fkOEDs/aAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jKJl0V9G;
	arc=none smtp.remote-ip=209.85.160.200
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8BC5606A322
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 03:05:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8BC5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jKJl0V9G
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d7544d113so7400521cf.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 19:05:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797476755; x=1798081555; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7WRKwjp5QIwmtVY1gElUFCVgkKukjHr73SDDvWONu7o=;
        b=jKJl0V9GpQNrH54QSpMF7MclwF3ioqYbS+/xvuQAxZEfkNgRuO4wTi7027fZUhMhin
         BlXO6mk+jOZHzNYUv2I0viK/pNKS/6Mc1JM6Z8Ynjor15KepfnO9CaULYtSxbaAzjTCL
         XncTqgY0nlxY57wNO/GYG2yIyeHNnM2/GRRtcSi5e0CIyIfivSw/2gq3eBvfhW6hF8PP
         982cPtatWy+Hyj1ZI2LkanlgfoaQmRjL9QOXZ/IuaHkDXLFBYfYNlezOdXrnhFK+zOOm
         n/sWoMRMJ8hUJs0ZzkKPX7oYezyiRlN6ZK3StP5Ii0lAA5/encslPl5z0/WW5Bs+CMP+
         SZzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797476755; x=1798081555;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7WRKwjp5QIwmtVY1gElUFCVgkKukjHr73SDDvWONu7o=;
        b=v9KuCsFrMGc4+NwT027D52TYwBT86cBsree+t/FjuYMFwwzPdx3WW8EWmUYz1FRZkj
         QzEr5XvlUl/dW/omI2qRz8FfokC2WgN9RTGGSSN9FPeiuW2bRfgUjn9THCZfTlHEylI8
         A6WuGem2BU1oANIJQvXI7eoyCY3xilena99ReN6cdo9oYK7yna5uF+tI4rcdnhJC522W
         xt8tg5CfpTVJoCWQ1Ix596+KnizQwrUdTpYlZI0t3sOqRVPSNLV/nmNBscn9AGzcshNB
         UyJOD6+FgdBXHvOmwRburCEq4PVMXmkN4druxWH6Ui7pCwmMy3hOogAgbm8Wkm2NYzLU
         GIzw==
X-Gm-Message-State: AB4q+uEyY0J9HeAdaCwDLAjgXq5SZBCltdnDj7R3yK3QX4qRFYakStn9
	B3QfuS/R9vPrD8mDtolWUcaFf78KKLdPrLSRAxgSkEHSKQlFJjzQrJrgKe8n8eNG7rdNzFQnltR
	oXJ1yO5SHwg==
X-Received: from qvc22.prod.google.com ([2002:a05:6214:8116:b0:91f:1004:2b9c])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:64f:b0:560:33d4:46fd
 with SMTP id d75a77b69052e-5605084cc02mr6283181cf.3.1797476755446; Wed, 16
 Dec 2026 19:05:55 -0800 (PST)
Date: Wed, 16 Dec 2026 22:05:54 -0500
In-Reply-To: <20261211-gro-tc-meta-v2-1-f658c62d6606@certik.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211-gro-tc-meta-v2-1-f658c62d6606@certik.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217030554.760758-1-willemb@google.com>
Subject: Re: [PATCH net v2] net: gro: preserve TC CT and MRU metadata
From: Willem de Bruijn <willemb@google.com>
To: dickson.wu@certik.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, jhs@mojatatu.com, 
	jiri@resnulli.us
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026 20:46:00 +0000, Dickson Wu wrote:
> GRO and traffic control share skb->cb. The change that added
> qdisc_skb_cb.pkt_segs placed tc_skb_cb.mru at bytes 38-39, where GRO
> stores inner_network_offset. It also moved the post_ct bits into byte
> 30, where GRO stores flow and checksum flags. The CT bits already
> overlapped GRO state before that change; MRU also overlapped GRO's
> checksum at bytes 34-35 on the older layout.
>
> An encapsulated packet can leave GRO with a nonzero inner offset. If
> it reaches a root qdisc without a TC miniq reset, a mirred redirect
> can treat that offset as a fragment MRU while act_ct is registered.
> This drops encapsulated traffic. A burst can emit skb_warn_bad_offload
> and panic with panic_on_warn=1. A chain miss after an earlier CT NAT
> pass can export inherited NAT bits even when its classifier runs no CT
> action. TCP's tx.delivered byte can also appear as post_ct at a root
> flower qdisc before a CT action.
>
> Move GRO's network offsets into the old proto/pad space, its flags to
> bytes 40-43, and proto to bytes 44-45. Reserve bytes 28-31 and 36-39
> for TC metadata. Keep the leading GRO union 16 bytes on 32-bit builds
> and assert the offsets and TC non-overlap at build time. GRO normal,
> held and elided paths then leave valid TC status, zone and MRU
> untouched, without adding stores at the stack handoff.
>
> Preserving byte 30 also preserves NAT result bits across a redirect
> through another device's GRO. A later non-NAT ct action must not
> inherit NAT history from a previous classifier invocation. Clear the
> SNAT and DNAT results at the start of each miniq pass, alongside
> post_ct and MRU, and when ct clear discards conntrack state. Keep NAT
> results set earlier in the same classifier invocation, including
> across goto chains.
>
> A RED mark qevent can return its skb to a child qdisc. Mark the start
> of each classifier invocation without clearing incoming CT metadata,
> so a qevent with no CT action preserves that status for its child.
> The first CT action in the invocation clears inherited post_ct and
> NAT results; later CT actions retain results from the same invocation.
> Export CT fields on a chain miss only when that invocation executed CT,
> while preserving the existing MRU export.
>
> TCP-owned data may occupy post_ct's control-block byte even after GRO.
> Record whether CT produced the control-block status in a separate skb
> header bit. Flower and chain-miss exports require that bit before using
> post_ct, NAT results or zone. New packets start with it clear, skb copies
> retain it, and a new miniq pass or CT clear resets it.
>
> Kernels with the pre-b2a38f6df9da layout, including 6.12.y, need a
> separate fix for the MRU/checksum overlap introduced by 386f0cffae46.
> This GRO relocation applies to the post-b2a38f6df9da layout only.
>
> An unprivileged user with a user namespace can construct the veth and
> qdisc chain that triggers the packet loss when act_ct is registered.
> A reproducer is available on request.
>
> Fixes: b2a38f6df9da ("net_sched: make room for (struct qdisc_skb_cb)->pkt_segs")
> Signed-off-by: Dickson Wu <dickson.wu@certik.com>

This patch introduces new kernel-doc warnings, which causes the NIPA
kdoc gate check to fail and blocks the remaining CI tests from running.
Please fix them (check locally with "./scripts/kernel-doc -Wall -none
<files>" or see "New warnings added:" at the end of the log below) and
resend as v3.

  https://netdev-ctrl.bots.linux.dev/logs/build/1240459/15081832/kdoc/summary

-- 
pw-bot: cr
