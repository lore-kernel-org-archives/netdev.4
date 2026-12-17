Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538796;
	b=I5B3oSg7sgcVrUSqBZKiv0pmX2ogcmmAorKGiAnttRJDP9rc1vepOIDMxKzzlGhLt3jT
	 BCNvtRzgtUMcxiD0RkAJ1WyhWKXlEQ1jt3RVl8uGF20R91w8ACc27NWaHGUuqatSlOmSp
	 heD7ZNvyipm9NTuEkKJlaMZ+9HBKie+dQahyMblUAY3pxbQKFkgi4tBrm5sc9D6yLrM6v
	 3ONZ9DJiuLV6carz/rHEMDuXrmIu2ECd9ZcOdGfaLaBQ93v7JhrGV22+1+vwynPQbk/iZ
	 auSJQ79qPI/pTNawld2xhHgVP+aoXMj7VW09aFkCduq6xrLsfyBvoQGZcrW2kCqJNuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538796;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=45cGFDamFsxYvOLSI3FmfyarOzAZDuOlqU3O4+xewP4=;
	b=fBz8W5if2yL6RgeLIS+hEA2Svmtco7NpQrU6ONe3nGd0KmXKsznYKybD+5Qc8qCb1RNq
	 ytHErIkDXRMD6SN5gURyRZTyNXV+9mfmGw7uq3wO8jRVBfz3xeVXkyg7UD0hQW6hPyuhR
	 DKcGukBQeJxoIP4SdrjBevsLPyOKjV6Tla/9pOm5x+3JbGUzIPmnd75AoE7+XXK01G0um
	 Q+dqODyNtHjSplCsdncpllhDqh9sRSyIraVp7xPGnJ9erRWJhsmf6Afbq+fTHTK0fKpP8
	 2IN8w64U72RRP9WeTVOJP9BcGlUwQmzoNGqVD3rtGJx7e7yhctsd5aIV8MaP+l441Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Qhe6sNfb;
	arc=none smtp.remote-ip=109.224.244.122
Received: from mail-244122.protonmail.ch (mail-244122.protonmail.ch [109.224.244.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35AE1606A33E
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 20:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35AE1606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Qhe6sNfb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797538791; x=1797797991;
	bh=45cGFDamFsxYvOLSI3FmfyarOzAZDuOlqU3O4+xewP4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Qhe6sNfbX54CWlerSgqb4nv2MDUSbhdAjHX+HWb9TnO2OEoJ61LkqkU1n7oHBvGvY
	 qcuD/Cp7gI8365iJEvjXQdQnDapEsB/0FxWQi+5X1K9Zb8JjE5wq+1rnp8VaB7HH/G
	 uMhh5OY9GGvm66oXqH2USZntfl3T80GLHgETzRf35Wdu3C1QtuJOwBTzPLy16ly6s6
	 G02YRqZT9KlCIE93U7kWL5jVddlqG+cAiYVoRr9aOAxVo1vEqS6Xf8Os1XuFvA4zS8
	 aJZxM882RwTdQBfdhjLlS3ZnyNliTcYvqUgAxV4aISChdBKwX9vnTpjGoAfw60LRKb
	 kQzp22e5/a61w==
Date: Thu, 17 Dec 2026 20:19:39 +0000
To: "swing.chen" <swing.chen@ugreen.com>, Hanson Wang <hanson.wang@ugreen.com>
From: Richard DeFrese <richard.defrese@proton.me>
Cc: netdev@vger.kernel.org, Heiner Kallweit <hkallweit1@gmail.com>, nic_swsd@realtek.com, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Vlad Banea <montrealtango@gmail.com>, netdev-bot+sashiko@kernel.org
Subject: Re: [PATCH net v2] r8169: order TX completion reads after observing cur_tx
Message-ID: <20261217201841.807855-1-richard.defrese@proton.me>
In-Reply-To: <179749697004.3147.7533372420061426373@kernel.org>
References: <20261215054141.1102872-1-swing.chen@ugreen.com> <179749697004.3147.7533372420061426373@kernel.org>
Feedback-ID: 216883557:user:proton
X-Pm-Message-ID: c074d9c7610a94e25d3e8731f0ce7e7345883214
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Sorry for the length; this answers all three points. The last part,
on the 6.1.84 BUG, is mainly for Swing and Hanson.

On Thu, 17 Dec 2026 08:42:50 +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: High]
[ ... ]
> Richard's 0 out of 200 result suggests this direction is rarer than the
> cur_tx one.
>
> Would a matching smp_store_release(&tp->dirty_tx, dirty_tx), or an
> smp_wmb() before the WRITE_ONCE(), be needed to close this direction as
> well?

My 0 of 200 result says nothing about this direction; the reason is
below. None of this is an objection to v2, and my Tested-by stands.
What goes into the changelog or a v3 is Swing's call.

As in my earlier mails, an AI coding agent (Claude Code) did the work
below at my request: the code reading, a userspace model and the
draft of this mail. I have read it and will answer for it. The runs
marked "tested" are earlier ones; the only new checks on the board
were "ethtool -k" and the IOMMU group.

Those 200 reads were on 6.1.y. There rtl_tx() calls
netdev_completed_queue() before it stores dirty_tx, and
netdev_tx_completed_queue() does smp_mb() whenever bytes !=3D 0 (with
CONFIG_BQL). So the memset()s were ordered before the dirty_tx store.
The exception would be a poll that reaps only descriptors that are
not the last of their packet. That needs SG, which is off on the
board (the 6.1.y default for this chip, not changed by my test
scripts; confirmed with "ethtool -k" now, not during the runs).

In net, since commit 1a31ae00482c ("r8169: use new macro
netif_subqueue_completed_wake in the tx cleanup path"), v6.4,
WRITE_ONCE(tp->dirty_tx, ...) comes first and that smp_mb() no longer
sits between the memset()s and the store. From reading the code, a
store barrier before publishing dirty_tx looks right to me there. I
have not tested one, and my 6.1 setup would not show a difference.
Whether it belongs in this patch or in a separate one is for Swing
and Heiner.

> The code change itself looks correct for this. Since the patch is tagged
> for stable, could the changelog mention that DMA from a freed or unmapped
> buffer was possible?

Two runs bear on this (tested, same board and load as in my reply to
the RFC). In the "unmodified + recorder" run from that reply, which
prints nothing from rtl_tx(), each of the 162 recorded stale reads
was followed by a Tx timeout, so each time the device evidently found
the descriptor already cleared.

An earlier detector, not reported before, did print. Like the
recorder, it read opts1 again after a barrier (smp_mb() here); when
that showed DescOwn it did a pr_warn() in rtl_tx(), before the unmap,
and then went on with the stale opts1 as the unmodified driver does.
Its barrier also ordered the later loads, so the unmap and the free
used the new skb, address and length. In 200 reads it logged 36 stale
reads and there was no Tx timeout. I take that to mean that with the
clean-up delayed by the print, the device fetched the descriptor
first each time, and rtl_tx() then unmapped and freed the buffer.
Whether the device was still reading the buffer then I cannot tell.
No IOMMU is in use for this device (the SoC's SMMU nodes for PCIe are
disabled in the device tree, and it has no IOMMU group), so it would
not have shown as a fault here.

> Could the body describe the DQL panic and say this patch is not yet
> confirmed to fix it? Alternatively, could the Reported-by and Link for
> that report be dropped until the fix is verified?

That is Swing's call. Hanson's report raised the missing barrier
that v2 adds; if the tags stay, the body could say that the
BUG he reported is not confirmed fixed.

I should also narrow what I wrote in my reply to the RFC, that "the
acquire load covers the BQL ordering Hanson asked about". It does,
but reading 6.1.y again, that read was already ordered there for
unshared skbs, which I had missed. So, although I called the stale
read "the mechanism Hanson described", I do not see how the missing
barrier alone produces the dql_completed() BUG on 6.1.84. This is
from stable v6.1.84; I have not seen the vendor tree. Hanson wrote
"I may be missing an ordering guarantee that already covers this",
and for the BQL read I believe there is one:

rtl8169_start_xmit() stores num_queued (__netdev_sent_queue()), then
DescOwn, then smp_wmb(), then cur_tx. rtl_tx() adds to bytes_compl
only for an entry that has an skb, and the next statement is
napi_consume_skb(skb, budget). With a non-zero budget that calls
skb_unref(), which does smp_rmb() for an unshared skb. (Budget 0 goes
through dev_consume_skb_any(), which has the same smp_rmb() on both
of its paths.) So the completion side has loaded cur_tx, passed a
read barrier, and only then loads num_queued in dql_completed(). It
must see that packet's charge, stale opts1 load or not. I may be
missing a path here as well.

That barrier is a side effect of skb_unref(), not something the
driver asks for. In net an unshared skb allocated on another CPU no
longer goes through skb_unref() there, since commit e20dfbad8aab
("net: fix napi_consume_skb() with alien skbs"), v6.19. The acquire
load in v2 orders the BQL read either way, so the changelog sentence
about BQL state is right for net.

For the 6.1.84 BUG there is another candidate. It is from code reading
and a userspace model of the ring and BQL arithmetic, not reproduced on
hardware, and it assumes how the chip treats the odd slot. Swing noted
in the RFC that the vendor baseline lacks commit c71e3a5cffd5 ("r8169:
Fix possible ring buffer corruption on fragmented Tx packets."); stable
has it since v6.1.93. Without it and with SG on, a short one-frag skb
that gets padded leaves its skb pointer P in a slot with len 0, after a
first descriptor of len 60, with 60 bytes charged. A reset before
rtl_tx() has reaped that first descriptor (a Tx timeout on a stalled
ring, link down, or a "PCI error" reset, which v6.1.84 can take on any
chip version as it predates commit 10ce0db78700 ("r8169: avoid
unsolicited interrupts")) leaves P there, since rtl8169_tx_clear_range()
skips entries with len 0, and netdev_reset_queue() zeroes the BQL
counters. When that slot is later the first or a middle descriptor of a
multi-descriptor packet, rtl_tx() completes P->len =3D 60 bytes whose
charge the reset wiped, and dql_completed() hits the BUG_ON at the next
poll that drains the queue. That would fit "delta =3D 0x3c" in Hanson's
four oopses and "exactly 60" in the RFC. Against it: SG is not the 6.1
default for this chip, and it needs a reset within one ring lap before
each BUG.

The acquire load removes the Tx timeouts behind some of those resets,
so it would make such a BUG rarer without fixing it; a BUG-free
acquire-only run would not clear this candidate. "ethtool -k eth0"
on an affected unit and the r8169 lines in dmesg before each BUG
("Link is Down", "PCI error", NETDEV WATCHDOG, the last printed only
once per boot on 6.1.84) would tell the two apart, as would a run
with only the 6.1.y backport of c71e3a5cffd5 (0c48185a9530) and
without the acquire load. I can post the model if it is of use.

Richard

