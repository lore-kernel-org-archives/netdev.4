Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796093072;
	b=sV1tF9GgquAS0NxVvJOOhGj67PQgx+hVSUFVbB1OHwQPjDvsIRc4cHku1RTDAnRjP9Dh
	 AE0RIvbBrK13+jR08OFeiVHlHDnzwgcTysvuBeDN9TRxgYFG+FhWFcfSFOehakyQ4kM+F
	 1EJOz9WaXgXp7ek2skePnxsvmAiDF4kA2kaJR+QxUvJLktjFNeJijvlAh2pUMprgBnXmw
	 yhLtnU0DIbLxd6hc5vYSGCNFcojLnAzNkU7hgmmVAqlGlLY+56D2migo4/wsvtCTkv568
	 ZkCoHBT1CttrRX/4rn/njjn36K3n909p4TN95B7g2IZrxaPbO04Ltz1M/N5emZwlb9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=a0JpcHIEfOFbXRpRSjKllhV8mPUYk38xoen/bmJCX6Q=;
	b=2aaEWc/z/H4qWVE7iWSpi5GDHkR/rIi7AYmDUKgo9gUVzF6hXO/DsH1a/gldkMC2qurN
	 /6TQO24ADdewCY2xprUpOVppWY+7GElQQl8n9TvFdc75bf/gA3M4MoLgLAKf8NzEFXWqm
	 HmRoq7Ga3LlIM87lt/thqS61Xa8tT3/3zb74Bq3LCc8VrsRv0zUwvZqGIXHQBhJttmisc
	 Ww6WHXADtXzBKO7vUufDANKyxRYd75C5u1JSEF6zSvqr1sm5QPsEZL+8ZYZ6Mv9xxDoGK
	 Zeiyjrc7BtO2FKUMJ0KmBr7mskTCqLI8yab/H7jS75Itky4HPhVXbv8lWODMnNmanaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZHUZKKv8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44BF7606A688
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 02:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44BF7606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZHUZKKv8
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8d9a1df134eso295212b3a.2
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 18:44:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796093071; cv=none;
        d=google.com; s=arc-20260327;
        b=XoiRoDr/h1h+lEH9jFbLlvya7wKFnTzgoI5/FMSbeVLBU4oDyKz9TizfLKdhsVdE+5
         2beolCGXbN0Tt5GuBTVDnxc2sUH63LR3PaeWHZmzONx1Q/HFJ2QZTC6IAKCoLDe1DSTZ
         6jLzyqr4PCzI2XaxuJQta1y2m5a90dS8CQWou5pfrBRayJMsW7njWDRGqq1grDfbhhyS
         Hiq6ty3lWpH4zaR1/kxUMtj2AWqKmuZFeqwXP4R0krL2qhsCB+sH4SNV0noJo+czeGtr
         rsO/X4x3JjxhJvVHY6XK6O9jtn5cAWszqayEvLLSU1dY1vlAW4rpDqOnulTAno7uQvgp
         Pm7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=a0JpcHIEfOFbXRpRSjKllhV8mPUYk38xoen/bmJCX6Q=;
        fh=w7qgHygMHYgyQS6LVZnzi7iaANK8xiLEF4qCvNG6AbY=;
        b=pl7hsI1auVdFw8R9q2Dlx+74hNFwxCd8Qs16dIUtRYontq/ATxGzDSxckw3KsUVu2K
         UgoANgildtNxpmEhQXdyx4lyeADwe7Y+JJzlEvGnKnPD/H/0DjKcGOKpCdIlqub9p2l6
         F3AIKLIgOk72zEpC/WCr6U0o8UUxw8TpIwum2eh/j1O92Jfi2HCkfyYHrAdCbwK/3Zb1
         krJKV2DGqrdNYrtiu1WOkA9oBsAHcRSvcB+WIBL2bj9KSYLbFwpRkHi9VbCfKiHlBnkk
         8oenLipXCCucqfODRjTKq24F+5RuFuFQ07pCN3lQ96TbQ9BgTpnWeOZfHrGwyeWHAAV0
         WDDw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796093071; x=1796697871; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a0JpcHIEfOFbXRpRSjKllhV8mPUYk38xoen/bmJCX6Q=;
        b=ZHUZKKv848f3JLk4R5CWcJSKKqV3X17NJ8pkxUxuoKjYk7+I0/VEYDuA1A4qs4W3EG
         VwcKqELMnwFQ8YOxADdBt1eI0Bsht8oGp75y5c2pmmpFRj7htefc8N5Z4OrSaDiVBna8
         W4e+vlL0YniJ5rqoafzFex4ZxERGYiI/VhP/6BxNqvC/78yRsyuWdkrsh+Zjg2M4vuCN
         5pKoyQMfNl38kAyD4KDIqM8r0KQMcAvl/Jbv2fW7uN1ap2Kpr6fdLgzX6tsUS6e6c5Jm
         3EhYVmuqJi43/u6/nuRUH2Hr/ZNfNgC7d8YeuhKhF+mWuMNJ1M+UMrgmIRzRG8yJzqq+
         p8bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796093071; x=1796697871;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a0JpcHIEfOFbXRpRSjKllhV8mPUYk38xoen/bmJCX6Q=;
        b=FnjAaSnjBNuulAD6lzLiMsrRsa7oiRN/bHg6jdA+1femrUQuS+1vgU4BeGglCYnEMf
         wcgY14/UvZnDqy8leGTh9yyl9D31aEGeqikhjLpQEON4CEL24oJzQ5VrLW6Hg/0kQG+2
         Fapk00ENGet7H6QLYSzn70oaUN6c7aZw+jo2nsLAGdH6mXEHUdG9IQfRahDBAkevfi3D
         OqV71qJl8Dnyqw0xLxh8h46FP6t0Xrdr6wvFi3VQezVtrUJSpBEi4HeQNaesi6V92i6A
         RwF62hZ4p67viQypAEn96l2F9asZV1GTzGJzr380vy1QZMWHRwQ6d6+dm2SnCVlqXx81
         f1Cg==
X-Forwarded-Encrypted: i=1; AL+hErFHhVpsc+PIIL5yRHAOeXsHeKFEW98mB1FB/ufyqKau+tTUANF4qRv+3UUhSjFOYn19oWQa5QA=@vger.kernel.org
X-Gm-Message-State: APuU4Z94sEoZt6GO5+m02q+VxqqwSIMUZEOAkF2gf6cPwFE9WUnpXx3J
	odgkDSAE7z3N5wZ5ct0JvnvfQc1dA+mFaRWV1Do1J1CfYFx0RpdLPj0bIvR4DXkXYD2XQMskoDu
	VHcrp8NpFh4/X3gQo9EToWDLStJn9XBg=
X-Gm-Gg: AZFdTZeqgEDDiKGETM9HRXOIgiwetOZFVi3rIEuJwAgXyxmcndInDOfgE8XzZTD09w/
	8yTKjgyJ2qUO+OuC7pNJbJl28bZqK683iBJEzIhQV6mtSJmst3RilJqwDgisqOgZzmRgEEtvCr9
	68qLkECusxVdJImxZTbcSQGk0OF+E485EIKcGlOjnAYMJXR66XSlRuF6OeQveX2qPmcwojHnh0r
	bP5nidC9sVpbF5c5JHJCBRByN4+ehqr1vq34xIZ96dmRx63mnr4qYVfqWMoWuMKuNbF7n3vdv0e
	xVdHbJi06X5u812OXSt7JkJAeIx7cpZ1TFd7lQMsck4GQ1hvP9W2vqmFtpV+weeEOphsieCVp+1
	ZRnieu5RczGgEKDXhQU+gSi03iKOyIgkVfCVppYh3NPXNftjRnkjzKedgga7c3P5kN4KB3oQQoJ
	TylsfBJ23xoaXiDpyBUhPg/Ytts3R1M7e2tXgBzZDjgs1gwfCO1Ltqs3M=
X-Received: by 2002:a05:6a00:4207:b0:88d:8074:1a7f with SMTP id
 d2e1a72fcca58-8c87bac53d5mr29443553b3a.12.1796093071562; Mon, 30 Nov 2026
 18:44:31 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130022102.31794-1-zhaoxinyuan24@mails.ucas.ac.cn>
In-Reply-To: <20261130022102.31794-1-zhaoxinyuan24@mails.ucas.ac.cn>
From: Xin Long <lucien.xin@gmail.com>
Date: Mon, 30 Nov 2026 21:44:19 -0500
X-Gm-Features: Aa3M54oDVfHCiBHAdVLquq9gYDjernPv5hSSIHz1VJ8kAku29NRbY1YJ-4a7Jnk
Message-ID: <CADvbK_cvH4Jn1B2G6HG1Eur5po75j2Y9dG9D65BYwpOfZE6VZQ@mail.gmail.com>
Subject: Re: [BUG] sctp: WARNING in skb_trim() on partially pulled SCTP GSO skb
To: Xinyuan Zhao <zhaoxinyuan24@mails.ucas.ac.cn>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 9:21=E2=80=AFPM Xinyuan Zhao
<zhaoxinyuan24@mails.ucas.ac.cn> wrote:
>
> Hi Marcelo, Xin, and netdev maintainers,
>
> While fuzzing Linux 7.4.0-rc3 (upstream commit 4405c18) on x86_64 with
> syzkaller, we hit a reproducible WARNING in skb_trim()
> (include/linux/skbuff.h:3346, WARN_ON(skb_is_nonlinear(skb))) called from
> sctp_ulpevent_make_rcvmsg() (net/sctp/ulpevent.c:728). We verified both
> torvalds/linux master (7.4.0-rc4) and linux-next, and the affected code
> paths remain unchanged.
>
> Summary / Root Cause Analysis
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D
>
> An SCTP GSO skb whose "cover letter" head_skb has been partially pulled
> (e.g., by a TC/TCX ingress eBPF program calling bpf_skb_pull_data())
> bypasses both skb_linearize() in sctp_rcv() and the frag_list switch in
> sctp_inq_pop(), resulting in a nonlinear skb reaching skb_trim():
>
> 1. In sctp_rcv() (net/sctp/input.c:101, 120):
>
>      bool is_gso =3D skb_is_gso(skb) && skb_is_gso_sctp(skb);
>      ...
>      if (((!is_gso || skb_cloned(skb)) && skb_linearize(skb)) ||
>          !pskb_may_pull(skb, sizeof(struct sctphdr)))
>              goto discard_it;
>
>    When is_gso is true and the skb is not cloned, sctp_rcv() skips
>    skb_linearize(skb), leaving skb_shinfo(skb)->frag_list attached.
>
> 2. In sctp_inq_pop() (net/sctp/inqueue.c:167-184):
>
>      if (skb_is_gso(chunk->skb) && skb_is_gso_sctp(chunk->skb)) {
>              if (skb_shinfo(chunk->skb)->frag_list)
>                      chunk->head_skb =3D chunk->skb;
>
>              /* skbs with "cover letter" */
>              if (chunk->head_skb && chunk->skb->data_len =3D=3D chunk->sk=
b->len) {
>                      ...
>                      chunk->skb =3D skb_shinfo(chunk->skb)->frag_list;
>              }
>      }
>
>    This assumes a GSO head_skb ("cover letter") always has zero linear
>    payload bytes remaining (data_len =3D=3D len) after pulling IP and SCT=
P
>    headers. However, if an ingress hook (such as a TC/TCX BPF program
>    calling bpf_skb_pull_data(skb, 2048)) pulls bytes from frag_list[0]
>    into head_skb's linear area beforehand, head_skb ends up with
>    0 < data_len < len. Consequently, data_len =3D=3D len is false, and
>    chunk->skb remains the nonlinear head_skb.
>
> 3. sctp_inq_pop() parses the first DATA chunk from head_skb and passes
>    this nonlinear chunk->skb to sctp_ulpevent_make_rcvmsg()
>    (net/sctp/ulpevent.c:728):
>
>      skb_trim(skb, chunk->chunk_end - padding - skb->data);
>
>    Because skb_is_nonlinear(skb) is true, __skb_set_length()
>    (include/linux/skbuff.h:3346) triggers WARN_ON(skb_is_nonlinear(skb))
>    and returns early without trimming skb->len, leaving the cloned skb
>    untrimmed when queued to the socket receive queue (and crashing
>    systems running with panic_on_warn=3D1).
>
> Possible Fix
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> In sctp_rcv(), if an SCTP GSO skb has linear payload data alongside
> frag_list (or cannot be treated as a clean "cover letter" skb where
> skb->data_len =3D=3D skb->len after pulling the SCTP header), linearize o=
r
> segment it before queuing; alternatively, handle nonlinear skbs safely
> before calling skb_trim() in sctp_ulpevent_make_rcvmsg() (e.g., via
> pskb_trim() or ensuring chunk->skb is linear).
>
> Reproducer
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> A standalone ~100-line C reproducer (attaching a 4-insn SCHED_CLS program
> calling bpf_skb_pull_data(skb, 2048) to lo via BPF_TCX_INGRESS and
> sending an SCTP GSO message over loopback) deterministically triggers the
> WARNING immediately on a clean, untainted kernel:
>
>   https://gist.github.com/ilidanZtormrage/3ac261e41d217e2ce1d3880a7ac22ba=
d
>
> Crash Report (from clean standalone reproducer on 7.4.0-rc3)
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> ------------[ cut here ]------------
> skb_is_nonlinear(skb)
> WARNING: include/linux/skbuff.h:3346 at skb_trim+0x153/0x170, CPU#1: tcx_=
tmp/9402
> Modules linked in:
> CPU: 1 UID: 0 PID: 9402 Comm: tcx_tmp Not tainted 7.4.0-rc3 #1 PREEMPT(fu=
ll)
> Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.16.3-0-=
ga6ed6b701f0a-prebuilt.qemu.org 04/01/2014
> RIP: 0010:skb_trim+0x153/0x170
> Code: 5b 5d 41 5c e9 fe 77 15 f8 e8 99 1f 8f f8 e9 fb fe ff ff e8 8f 1f 8=
f f8 e9 40 ff ff ff e8 75 20 8f f8 eb d6 e8 de 77 15 f8 90 <0f> 0b 90 e9 ef=
 fe ff ff e8 a0 1f 8f f8 e9 62 ff ff ff e8 96 1f 8f
> RSP: 0018:ffffc90010bbf2b0 EFLAGS: 00010293
> RAX: 0000000000000000 RBX: ffff888023baa8c0 RCX: 0000000000000000
> RDX: ffff8880262f2640 RSI: ffffffff89b0c4f2 RDI: 0000000000000005
> RBP: 00000000000003b4 R08: 0000000000000000 R09: 000000000000038e
> R10: ffff888028ec2ee3 R11: 0000001801060478 R12: 000000000000038e
> R13: ffff888028ec24a8 R14: ffff88804d8de550 R15: 00000000000003c4
> FS:  000000002c490380(0000) GS:ffff8880e9262000(0000) knlGS:0000000000000=
000
> CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
> CR2: 000000002c49e000 CR3: 000000004d768000 CR4: 0000000000752ef0
> PKRU: 55555554
> Call Trace:
>  <TASK>
>  sctp_ulpevent_make_rcvmsg+0x417/0xab0
>  sctp_ulpq_tail_data+0xc2/0xf70
>  sctp_do_sm+0x3b50/0x5e50
>  sctp_assoc_bh_rcv+0x392/0x740
>  sctp_inq_push+0x25c/0x310
>  sctp_backlog_rcv+0x169/0x590
>  __release_sock+0x3a4/0x440
>  release_sock+0x1e5/0x280
>  sctp_wait_for_connect+0x1f3/0x750
>  </TASK>
>
> Best regards,
> Xinyuan Zhao
>
Hi, Xinyuan, Thanks for the report.

I will also address this issue when posting the next version of this patch:

https://lore.kernel.org/netdev/112afb6053d880d08bc768ecc72853357240ce29.179=
5789564.git.lucien.xin@gmail.com/#r

Thanks.
