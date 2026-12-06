Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599233;
	b=fMaWk0/FHjyZ+zAHWGUrYEWq0ERSRtR9nPqIi5Fzn1aIy9LYHUSvrr7Hr1dj7JZiRD1R
	 jMSDYGj2CbbHDE63d5UwOhDej7QEH5xp1vBzmj8No9015gInlsk7/5hEyzIaaBIK6OJcM
	 F1t95QmxlqYlMMgcfFGN3zJBrr/F82D02pLu41WEOKNZgCwhBFSv79p/b3pgcT5QQarG2
	 9iawHUxz/NPGC/YesZ0UPfi44kEfyCS5CLFMJjgPDvL2nZUClMa2tMtgmM7KV4AS8AKss
	 C2ux9EztWR51EVdUfPfLFfNWkG2yb834vFdntSWbq5ihgKbZmFzI6P8mh/LkSdC+kYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=81NUxr7YRpHm1wBJGxl2NiIwAwBe1QEIDtRrViuiZ1s=;
	b=eJJ+N/rkeAx88wUE48i4yTLYut+ztBaP+rScmyMhVD5NWHLa82RJ8RLypRnAo4qXF1UG
	 Ms1SCZvpneJN/0mBPm0I19c/52FeZoiFvlhd3166kxGcaR28kYw8gPcidmYvxeNMJz6+x
	 44Ike8naSyounrMRp9hrhRVnWz/Z+Gveaez902KIWm3QL8jWv+6RqR5zXKwoYc+uMJ6Tw
	 nYxV6hCS7FO3oF2IngI/eNPNDgj1ztHz0NbqMqcNKr+kMntghGN1pRFL/7bbvaQJ06kc0
	 SMQ/G8qYoYkYM9/cNM0F9K1JMxstqjKfg/x6DibXlJJ5zuimWMfqMpto+7r1oPZys/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A8N+UZ4g;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1040606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 23:20:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1040606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A8N+UZ4g
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so2049814f8f.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 15:20:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796599231; x=1797204031; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=81NUxr7YRpHm1wBJGxl2NiIwAwBe1QEIDtRrViuiZ1s=;
        b=A8N+UZ4g9lyV7Wta59iJu4A87Gj7JeSCM23Eg6zLhd0ykUCFrB2DC5MdzUumvOihK7
         dI/RJcy8LDeg1DF47sjZwnjR8HhmurKv4FU2BPX2TTmKArlweJExwU2Y86qgIu/moHN2
         DHuxQ+U7nGB7BlZT1SW1xY3hTonjoIyTU+dm+YTcWdVB6+aSBswvn2PyS2+qRxdZmun3
         p0MjS2GqYhoae4MQcgmp264Gkv6x5vuCa8U6qiSnwMr0Xn5rfQJCex/15Kmy2ODzTjTX
         3fheJTEtdcYoD39ymYq66UrPC0ZFOjcDm/STwltbhZxAbqI+BdRZ1Wnbu51YtOp41Ca6
         GeIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796599231; x=1797204031;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=81NUxr7YRpHm1wBJGxl2NiIwAwBe1QEIDtRrViuiZ1s=;
        b=o7bDYGKd7OOs3K2gU/SwQiwSVdL/OvnA4tTxRVSqsw5k+q8ttxFox9xAoEax8gE6zf
         piFwpyOGwtM07WuyBLHOwGlHLSmLax7tCtVGAmSl4oBZD16C5Qbh1hDMQvtlzT644uJi
         dNOaTPx+yVjr+BNyBSSE896yI6oQf+MdhgR48zVD2S6XlkpOl9YZ15pkzRYMNGeD2G0W
         rY4fHgPUmtj43NgkDWQoe8BXpmOX2r1lnL4cTVRf13Dp9Ho9hFk95f2ucQupnD0g7/FU
         8dKIfm8LDMJpCh6kF9vlh0heSihJ5escuA61IYbDfsANccGjx7/awTQe3b6T+onhm9qj
         oElQ==
X-Forwarded-Encrypted: i=1; AL+hErEEpYuDWxy9kOyZ0kVfRHj8nJqoPBpV4hMQKvcfyKKSdcDuFRo5YMWQw558do/2hnR8Pa3187g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNikkXuqjpwrtOM7/w6KkyjP1hNsxfWIdQLHSAn8pR5L3mQZhs
	Qs6lbmdSaVvpaGR5knSy22ZTSODdKhL2jE1LqBeRjjSmO0wqJrjpdLjG
X-Gm-Gg: AZFdTZdBVGzdJwsNyl8CKLE52EdTT68WfzQvLunsMEeuNZ79AqAvSRiPOZ83/jMui2G
	dXqm9PDikSk/tr+qY24Ub0hCKzyXRag/Mi2g6cuJgJJTdE7NbecaGGma5hYWDmvPlVm6j5MvtVu
	qjW5YfiZUQARa3VpHkAO7G0uvkhY6HWcq2YjPyzkwNEnIC9+EZRoscQk8w1+2sgGo0aV8Ei+stY
	KnYwrwoan75xnKMQndMVs1n/30r/ix1YIBlfJ+JhlCIaU90BPkUV/vPGNNpFmGXQKtQKkj+JH2T
	aQnA6WXeYj7dup/qomoEQEaJhFyLaufvxiqU+RzePNS3fdShR49ewnv0hHLYwia5YziSjkruXWy
	NrY3OOam9Y1Dpi1V33iyTRwC63S3vSQ6kWIMznLAgkiabLnOtPScTJ+lyglfT9Xp0b/PmkvXwf6
	N/LaR7rUnPwp65DSchLg3dZxBuJ94XvRyzdnyNtVIg11Mob8r/Blz+x7bJ7GUs9vMQfO3ki6Xe+
	6zGIx8vvatHj2nbtVNRgLQbPT6UZGulNyTiHFzPrUsQJDhNjjGVUm67F+eRDYMLMt9kKYW792aj
	cZAIBIBG9A/JINQnfEdQFNAJrP6up+di65SHxz17uo9XJYvqf9WTR+QjJJFBi4NseFhM6ItZjbV
	zpfp+D4/qReIjxUSZDU4=
X-Received: by 2002:a05:6000:480f:b0:4a7:557:fc0 with SMTP id ffacd0b85a97d-4d1ead4f94emr18615614f8f.32.1796599231162;
        Sun, 06 Dec 2026 15:20:31 -0800 (PST)
Received: from MacBookPro.tailc5ff58.ts.net ([2001:16a2:c07c:a4b0:dc25:5564:238b:b0d0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm19219294f8f.32.2026.12.06.15.20.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 15:20:30 -0800 (PST)
From: Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: jmaloy@redhat.com,
	tung.quang.nguyen@est.tech,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	tipc-discussion@lists.sourceforge.net
Subject: Re: [PATCH net] tipc: fix skb leak of inner messages in tipc_link_input()
Date: Mon,  7 Dec 2026 02:20:27 +0300
Message-ID: <20261206232027.99886-1-mohammed.saad.alquraini@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <179659846339.3307.6141765519009535126@kernel.org>
References: <20261206230206.89095-1-mohammed.saad.alquraini@gmail.com> <179659846339.3307.6141765519009535126@kernel.org>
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

On Sun, 06 Dec 2026 23:07:43 +0000, netdev-bot+sinfo@kernel.org wrote:
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

Found by an LLM-based code analysis tool, then confirmed by manual
code inspection.

>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

The bundle case was triggered at runtime. The fragment case was found
by code inspection only; I did not trigger it.

Test kernel: 5dff0c81e94c, arm64 QEMU, CONFIG_TIPC=y,
CONFIG_TIPC_MEDIA_UDP=y, CONFIG_DEBUG_KMEMLEAK=y. A correctly working
node never sends these messages, so I used test-only instrumentation
that is not part of the patch:

1. A debugfs hook that builds bundles of 60 inner messages with user
   MSG_BUNDLER and passes them to tipc_link_input(). 200 bundles
   leaked all 12,000 inner skbs: skbuff_fclone_cache went from 0 to
   12,012 objects and stayed there after 60 s idle. The same run with
   data inner messages delivered all 12,000 and leaked nothing.
   kmemleak record from a run of this hook (tipc_leaktest_write() is
   the hook):

   unreferenced object 0xfff0000001ceae00 (size 424):
     comm "init", pid 1, jiffies 4294892425
     backtrace (crc 8a338ab0):
       kmemleak_alloc+0x30/0x38
       kmem_cache_alloc_node_noprof+0x1a0/0x294
       __alloc_skb+0x18c/0x25c
       tipc_buf_acquire+0x20/0x5c
       tipc_msg_extract+0xc4/0x120
       tipc_link_input+0xc8/0x274
       tipc_leaktest_write+0x154/0x240
       full_proxy_write+0x68/0xa0
       vfs_write+0xb8/0x378
       ksys_write+0x58/0xe0
       __arm64_sys_write+0x14/0x1c

2. Two network namespaces over veth with UDP bearers and an
   established link, the sending node modified to set the user of
   bundled inner messages to MSG_BUNDLER before transmit. The receiver
   got 29 bundles carrying 2,851 inner messages. After 60 s idle,
   kmemleak still reported 5,500 unreferenced objects with
   tipc_msg_extract() in the allocation backtrace, and
   skbuff_fclone_cache stayed at 2,912 objects. The link stayed up.

With the patch applied, the same two tests give no kmemleak reports
from tipc_msg_extract(), skbuff_fclone_cache ends at 28 (test 1) and
140 (test 2) objects, data inner messages are still delivered, and the
link stays up.
