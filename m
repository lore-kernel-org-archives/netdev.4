Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796211218;
	b=GHgA+3LQz9V7DeSTmxGjgN8BEFUCp+KuUmIUiVXiEyaww6mOjRl3FmkCamLyQ7Sp/Lo+
	 CweQl06fjWKg+4svNConCiCdDJXaP1BUwDFFWlg5J0tWaf9+s8Kv+8SgXDHSb3VvvVhFu
	 SSLMHZxr5Ua0ZMfyHeuI2oLRWv00W9Do+rTjtlBwjvwz79mqYXxhGZ65QzGN+Rah02nre
	 H4n1f73nEwqzLRf32mNYfoLZXqEZ8KIYMzuoEkL8iNlJVRtrO1qidbminTgZxEqtrHFqG
	 Qm2llPI+7ps69Mn48V1EFwXlLK8VNG863XwaUKrVjIc7UMoZ/0Sch48Tb7ExNvGMJEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6KW7AaNYtGSkNccMpXE0BdzWwfYPWWuuPK5+P+d8sdE=;
	b=dyEWbl/JQJdD5QHr4GdSNMqWqEb2tDCXiPz8Jdg7H0I/JPNQFLyr2IyUEH/SkjPv+fJi
	 rwB0HDTTbSs64kAOjLr++lF6CXfdDZ4RefeH+QQapzcsLH6qy3D+nf7Op+RFLy3M5gD1I
	 ftboIWUzl6PHRLvJxdqt1cG8hQgQgzar+YZwRYRcT588WJdIc30irW948f3V/h2gX3iZm
	 HCbDJhGY0VP0BOqbgvBg4787N3ajO90o2/VQUwrlRnfR865LxVVoRP1Mf2gXVzvile93H
	 bisglT4BiKmkOt8dx3w1WRCdWNlfpsz5WO1xcMK4HVWPu3G9TfR1G8fxH9ufA9qHVHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qy2nQHpq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5478E606A325
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 11:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5478E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qy2nQHpq
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-91e7af9a67fso79146566d6.2
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 03:33:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796211217; cv=none;
        d=google.com; s=arc-20260327;
        b=hYUdwZ/MkqSsF94TWjMY1A5tg3JJ6YQklLNaALi/Scc226ZHyCWIDj9D8D5ueHi1IB
         dk1tVS+jnLt4W/twtV4bFGRpdZNrVWlHGY3FxNa+AALdi3S228H1I2KUruxI8zTXYSXQ
         gky45uKUrGRefYU7tMDvGqDkro3cGIDorXHTdb3v4vWooUxq1sT8peZa9x3Pdsr2FyKS
         BW5Lc2aV1EYhKr3LGWK6/8UQ7BZ4qc6HztWj7xhEWK1P3aypYUbTzdbgH1eInqkyfj2m
         SLMbqe2/T6wVx/VXWE9gr+ezMfum8vVEUROOsrW5OaGSQkvlH21LKqE6bU6SKR/nsXNL
         VouA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6KW7AaNYtGSkNccMpXE0BdzWwfYPWWuuPK5+P+d8sdE=;
        fh=f4DB3jEiwK6EwLhaqNOqVveETcm7S+Z8N4bLaeAa2m4=;
        b=iZzc8wXZQ/YTyVTBrCaQihk/oSEgcgajlcPxrYfErr5vHbpmKLU8wVmCJdx7KdA1QN
         DaulepDlyFpWDLAhQbae/jV/MzjDk5oaOY2pUUaGT2bXU/hFd5bk3QjDo/B8KQROG5+b
         VmuP/sY5Cb6fSZwXbnnP8xPcd75eWJ+7QnHZ1NiYxXIPwNEH9pVUk2SEKdtumzGWAq3Y
         f/Xepjcl4GOaMIufyZ7fIAdRVPfluz9P2sOVlTz/bYx/4p2WfJUjcO0pEuvL2OJ2wMrN
         ieNqiYZhogGkMG3BuUxIAsFIQogkq41jkzmjuVkQIOM/TqUxEZq45WzDozp2xFHOVxN0
         RETw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796211217; x=1796816017; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6KW7AaNYtGSkNccMpXE0BdzWwfYPWWuuPK5+P+d8sdE=;
        b=Qy2nQHpqbnHhzai3PpYZr8+Q3ljaD70++nZcSxNw2q83o4scEImqXSplmkOU2UZrw+
         nXTWZEUOq8yBfO2Y9AUnzqYla1RGzbGF+POaJbuXjKqiWuITF/4gU0gbKL409kZ1YeQh
         QaNG62ncmdEY9Jdi+HuiIsqGd4RgNMRCIKGz6s4W9RflIf4tM0hCoT5TeYVdwDafgIVV
         mmmQc2qz7fHbEtGAdPs2T9e3VM83dLKgVGvjDjLaja82NIMHxd/pXfiMqyZKxcd3PbN7
         18nwrOK3evSY1+TJ2amN0ZsEw7FOTuysV9QErvfnkshrLiQuAv5umw0lvxvPECF6V2U4
         WRoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211217; x=1796816017;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6KW7AaNYtGSkNccMpXE0BdzWwfYPWWuuPK5+P+d8sdE=;
        b=LRyMBaCO5MzAmLzrCHpwEwkGycW84dSYz6rxh6+MWSmU4IF+jpsuobXz4cOtbYlhSn
         z0d8m2zxnDPic9FhS75du/cpH2BFlxsaKmGc5RhoSJ0hafW9vZ8SAHYE8agzuIC64fYU
         wBbUMTmtHo+7FtQ5N4tzkTUQYS7k9Q8xUtjULBXINpEQNKD3OvtLyY2gBeqbuUHxV0nV
         NgpjPGHJt/HZFFiyXWKcEo5EVEMBUJDiVHeRQgKa/DyY1Gq1Yoy7fOxeI1Pyt3baaB2F
         EQNGx9QFZWE8iTa6IWqvUe3O4ZyLLGCr8HbHQmwttpeJ/ljuGLeTjms4jabjAukaWcGG
         5VLg==
X-Forwarded-Encrypted: i=1; AL+hErGZOB8TRp1hPWUorD6JuxOYBqMOGi51bVfjSaZDVm12PA/CfqWmBiLCuRcyU5x274lFSP4RBCw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/6hLtyABFJxjwtOO6xsuk7JThxmfxfwjqYikRRGVsV8z8FHci
	wkndl91rFPqv0j+rWansTkeH61Zqm96V1HTy/MYUROHgLJJgrTxYBiafgvZ1qGlgDRr7eBNRo4L
	7MFxbE0xanzDp/ky8/zCEU7KZoFTDhU0=
X-Gm-Gg: AZFdTZfxGzmIgZgr/wW55AJSwlzobVQyNzmEZCvAw6PhtAmjJvYV/qUeqpEWzQxJCHd
	00F+SSgiMEBRKp+e8/roxUH49wn4R16hOyAuqlhp0zdInXgnD9v1i/HcdDQZ0/naYMars8LbU/Y
	yKtjyzyU0GK/CayWxdVEwqjxuJ0mVI0EMPXmLNTtO+j0UyfJkJ0LduVYrr9jlkLemYO4OeAC5yX
	uitFP5ycAjyEb2VO5vaMnIh0a0b0ufvSsDIopBzO+GrUn9o2Wp0huf6LoIlf0N2MmtWcwp+zuWo
	LGYbO6ScDExXNsAiMjRQWXc6w6g9NGHA6cOr9tMo2lg3dsLBg596EpyLraQOt9vXgBdvU579qR8
	jnxTadnXyhlYVQUzxa2+mZjIl76MvRZfzOpt+Dg==
X-Received: by 2002:a05:6214:5682:b0:921:743f:849 with SMTP id
 6a1803df08f44-921743f0b9dmr552620236d6.20.1796211217071; Wed, 02 Dec 2026
 03:33:37 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201091256.3000677-1-zxyan0222@gmail.com> <37f2c70f-d37a-4022-a5d3-b2863db7c940@bootlin.com>
In-Reply-To: <37f2c70f-d37a-4022-a5d3-b2863db7c940@bootlin.com>
From: zhu xin <zxyan0222@gmail.com>
Date: Wed, 2 Dec 2026 19:33:24 +0800
X-Gm-Features: Aa3M54rvxKKVfRYURMp8AYfDRxmPoCZhsMdXls5LNmBvK-DhsnxTqqZWXWS5C88
Message-ID: <CAP7veTLihDiX348nW-Jqp_q8MJCgbKqGpBe2aj8W_7vdN=jBtw@mail.gmail.com>
Subject: Re: [PATCH net] net: stmmac: remove STMMAC_DOWN
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Jose Abreu <Jose.Abreu@synopsys.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, ClarkWilliams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev, 
	bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Maxime,

Thanks for the review.  I saw the sashiko review result.

Regarding the use-after-free in stmmac_xdp_xmit() that sashiko flagged
(racing with XSK pool teardown): the old STMMAC_DOWN check never covered
that path either, so this patch doesn't change it.  Since it's orthogonal
to the interrupt-storm fix here, I'd rather address it in a separate
patch than fold it into this one.

As for this patch, I'll keep it as v1 without resending.

Thanks,
Zxyan

On Wed, Dec 2, 2026 at 5:04=E2=80=AFPM Maxime Chevallier
<maxime.chevallier@bootlin.com> wrote:
>
> Hi,
>
> On 12/1/26 10:12, Zxyan Zhu wrote:
> > STMMAC_DOWN was introduced by commit 34877a15f787 ("net: stmmac: Rework=
 and fix
> > TX Timeout code") to mark the window where stmmac_reset_subtask() runs
> > dev_close()/dev_open().  However, the flag is only ever set and cleared
> > inside stmmac_reset_subtask(), yet most of its call sites treat it as i=
f
> > it meant "interface is down".  That mismatch is not just misleading, it
> > is the source of an interrupt storm.
> >
> > On a PREEMPT_RT system, fault-injecting an uncorrectable dwxgmac2 safet=
y
> > error (src3 FSM RX parity) while traffic is running makes
> > stmmac_global_err() schedule stmmac_reset_subtask(), which does
> > dev_close()/dev_open().  While dev_close() blocks in synchronize_net()
> > waiting for an RCU grace period, a pending level-triggered DMA interrup=
t
> > makes the handlers bail out early:
> >
> >         /* Check if adapter is up */
> >         if (test_bit(STMMAC_DOWN, &priv->state))
> >                 return IRQ_HANDLED;
> >
> > without clearing any interrupt status.  The level IRQ stays asserted, t=
he
> > interrupt counter storms from ~2.7k to ~14M in about 28 s (~500k irqs/s=
),
> > starving the rcuc kthread so the RCU grace period never completes:
> >
> >         rcu: INFO: rcu_preempt self-detected stall on CPU
> >         rcu:     0-....: (7499 ticks this GP) ... rcuc=3D7499 jiffies(s=
tarved)
> >
> >         __wait_rcu_gp
> >         synchronize_rcu_normal
> >         synchronize_rcu_expedited
> >         synchronize_net
> >         dev_deactivate_many
> >         __dev_close_many
> >         netif_close_many
> >         netif_close
> >         dev_close
> >         stmmac_service_task
> >
> > The board then panics on panic_on_rcu_stall.
> >
> > The STMMAC_DOWN early-returns do not actually protect anything: the
> > concurrent teardown is already serialized by free_irq(), which
> > synchronizes with in-flight handlers before freeing the DMA descriptors=
,
> > so the interrupt handlers can run normally during the reset window.
> > Remove the flag entirely and let the handlers clear the interrupt statu=
s
> > as they normally do.  This matches the direction suggested by the stmma=
c
> > maintainer: the flag only causes problems while the call sites already
> > work without it.
> >
> > The remaining uses are covered by existing mechanisms instead of a
> > dedicated flag: stmmac_service_event_schedule() is already guarded by
> > STMMAC_SERVICE_SCHED; stmmac_xdp_xmit() and stmmac_xsk_wakeup() now tes=
t
> > STMMAC_RESETING, which stmmac_reset_subtask() sets before dev_close() a=
nd
> > clears after dev_open(), so the whole reset window (including the
> > ndo_open() half, where netif_running() is already true before the DMA
> > rings are rebuilt) is rejected; and stmmac_reset_subtask() is guarded b=
y
> > STMMAC_RESET_REQUESTED plus STMMAC_RESETING.
> >
> > With the fix, on a local board (dwxgmac2), injecting the same safety
> > error while traffic is running completes the reset cleanly and the main
> > IRQ counter no longer storms.
> >
> > Fixes: 34877a15f787 ("net: stmmac: Rework and fix TX Timeout code")
> > Suggested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> > Link: https://lore.kernel.org/netdev/20240327110142.159851-1-cathy.cai@=
unisoc.com/
> > Signed-off-by: Zxyan Zhu <zxyan0222@gmail.com>
>
> Thanks for working on this. The commit log is quite verbose and the
> "why" is drowned in details, if you need to resend when sashiko/clashiko
> look at this, feel free to reduce a bit the commit message or even
> better, write it by hand :)
>
> Anyway,
>
> Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
>
> Maxime
>
