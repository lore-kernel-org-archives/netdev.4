Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304630;
	b=G9aLcrzyz5/e38QvnuH4M2i2SkZxDgOjDQMrrzuWMihcMxUAZQaNTrXambs6CqnH9Awf
	 iBiBNx+3y2F+fO7/6Vjun0uo/ewmh+P+2Zh+Z7r57wGFAD50+rwXxFInq3gbBkMiROVa8
	 030hZqRwHrP/UJT9l8Puxq0eQMThMd0BgcRBQ4JhB15cWIcYzw/u23OkTXr+jAxGutcmh
	 g+r7S74XaaqvTVpkS9sC1XKB+39c5GobZzinzVp9EYjzT9Eu8GOx0eDpb/aYKkPansmg/
	 phj7QT5RKStMtD4kTdEzwsblkihDs9526rN0gikzibZ+2X5RtKVl9HVzRdSZ3TKqH+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=lLkyZTJvd/hX9t1kRBpeAonEKAPRuAMxojazo8XlBg0=;
	b=sfHNE5oQSD5UWxPVZxLY1I/+QTvkxEBQLMozR0qHe2AJ8orePSyOsAqh/62YgCHjE1O4
	 7KcESzhb31s5wT9EHpdH3IWHzZjaVcGXNAWgKyc+OVf8rXfx9jwOmLUFpXhNglQVVef2H
	 7yITNpovVgwgkg3imSXVOhLNltfvV1aGFsi7fcjkFWL9zWO+M/AJZRpTmpmiER61VGZAQ
	 brvtcnkBmGoALlvMnLoLNpiGM8vlogbBwRoYi4Z4uJJphNOx5bWCG4D3e3CpSikwl+fWT
	 +6wPCrwRJrvmRnk0bfYTdn4SlSuILcyM7cYPAW1uzDt3tWpWkbw5r/L9RmjVk1tj44g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZsW76jB8;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B190F606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 03:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B190F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZsW76jB8
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a759abf35so77714785a.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 19:17:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797304629; x=1797909429; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lLkyZTJvd/hX9t1kRBpeAonEKAPRuAMxojazo8XlBg0=;
        b=ZsW76jB8DvKT+Q8l8zEP8wq4b6cjionXoEzF9RNW25h8fX4nnAscRZALxxuGYN28mO
         NaAcvFVSQx8BYgriszPKXLIH6//BtBMFGUIUlcIPsML0OzLG6VcdkVWp0irKxgtoZ5uM
         iphz/IFYhoTJ9U/bvCOkljOAeDN/pl1tXTuR7+xC4wdxx83znEAhs5HXsV1zlSTBmizE
         NrpotDXdPplu/t21joTfgiVzqS0e354kpLUx1scMtgQ0w/c/MmPPcPHGOKeIXPpAVrlz
         gv8bbycvwxwoIMnxZHkx2YRQnREQohCWSvsfqyhZBMAdZURUqSA3/o4qpiJZ99QA8dzz
         Rd6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797304629; x=1797909429;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lLkyZTJvd/hX9t1kRBpeAonEKAPRuAMxojazo8XlBg0=;
        b=reSDKtcNw/qvidEVK7W/wVVTeLy+2XzDy8Z1gK/LjSm4K4+cTTAw0uwnUb7U0X7kAH
         37AXOC8VeJfdgGrb/rr2275zQRd8RP52C2913a9lvGZ+Ck6mtjTDn7GNbW3FHyTCdXFk
         Tl2KbZfvdB7CsTndZJW9vqMfBtDtno5yzvs03B7MRW9AO0d7GrkQqRys/rd7IZsgamsV
         XX9h2VGqQr/LmkFt14LN8x4dGsQQznp/BS/PfWZ/pDpvV03ktGDqVA1yO/FAndfm189v
         0iPcdM3RjQDUuo68llaUaBkKBN0N8zcjMPxrHNv1UP4xKrVFs4T9n+IqOyqyO4Rv0gX1
         lU5w==
X-Forwarded-Encrypted: i=1; AL+hErFYTjw5YlpLYbBdW8Gh/u4Z33elSEzX1lfF/9bohEGQrbnkRcYfz5SpX2b5REt3HypUyLcH3gY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9DBD59gz+PrO8T4+3XQNYYQtb57irGfT28OX1t9YpwwAgzKUeX
	47EDpCaWZr5zTKNo00bCxHroLeNLJmjDRv6m/HgDOpfzJ2/DXfeY6NkWoAZBgg66gEA8PCRo5+W
	Qmo6znX6nJQ==
X-Received: from qkpp5.prod.google.com ([2002:a05:620a:565:b0:949:4c6b:168d])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:25d3:b0:949:6027:7580
 with SMTP id af79cd13be357-94b0044bee6mr1554043685a.83.1797304628445; Mon, 14
 Dec 2026 19:17:08 -0800 (PST)
Date: Mon, 14 Dec 2026 22:17:07 -0500
In-Reply-To: <20261207-submit-sun8i-rxall-v1-v5-0-218cf8d99913@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207-submit-sun8i-rxall-v1-v5-0-218cf8d99913@gmail.com>
Message-ID: <willemb.318868f4d669c@google.com>
Subject: Re: [PATCH net-next v5 0/6] net: stmmac: support ethtool rx-all on sun8i
From: Willem de Bruijn <willemb@google.com>
To: James Hilliard <james.hilliard1@gmail.com>, netdev@vger.kernel.org, 
	Maxime Chevallier <maxime.chevallier@bootlin.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	LABBE Corentin <clabbe.montjoie@gmail.com>, Willem de Bruijn <willemb@google.com>, 
	Nicolai Buchwitz <nbb@tipi-net.de>, Ong Boon Leong <boon.leong.ong@intel.com>
Cc: Jakub Kicinski <kuba@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	James Hilliard <james.hilliard1@gmail.com>, stable+noautosel@kernel.org
Content-Type: text/plain; charset="utf-8"

James Hilliard wrote:
> On H616 the PHY can count a bad-FCS frame even when it does not appear
> in a packet capture. Enabling rx-all lets a capture see the complete
> errored frames the MAC can forward. On this hardware, a 64-byte frame
> with a bad FCS reaches DMA, but a 63-byte one does not, even with runt
> forwarding enabled. Both lengths include the FCS.
> 
> Patch 1 supersedes the standalone sun8i RX checksum-delivery fix [0]
> and can be applied on its own. Including it here lets all six patches
> apply directly to net-next.
> 
> The checksum drops were observed on H616. The register races between
> phylink, RX queue reconfiguration and the rx-all switch were identified
> in the driver and checked with forced callback interleavings on the
> host. I have not observed those races on the board.
> 
> [0] https://lore.kernel.org/r/20261125-submit-sun8i-rx-features-v1-v3-1-79273f18a028@gmail.com/
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> 
> ---
> Changes in v5:
> - Count short complete frames as length errors and keep frames too
>   short for an Ethernet header out of both receive paths.
> - Opt the checksum fix out of AUTOSEL and document the checksum and
>   split-frame handling that older RX paths need.
> - Pass the MAC context to set_mac() and also serialize RX_CTL0 updates
>   between phylink and XDP reconfiguration.
> - Make either skb path use software checksum verification for a frame
>   marked with a wire error. Document RXALL register ownership on reset
>   and at runtime. Route live RXALL updates through the standard stmmac
>   callback wrapper with the RX clock held.
> - Link to v4: https://patch.msgid.link/20261203-submit-sun8i-rxall-v1-v4-0-af22aec6ae13@gmail.com
> 
> Changes in v4:
> - Serialize live RX_CTL1 updates, including phylink pause configuration
>   and RX DMA start/stop, before using the register for rx-all. Sashiko
>   reported the ethtool/phylink race [1]; Codex helped implement and
>   check the locking change.
> - Record the H616 checksum status encoding and the two stmmac checksum
>   fixes needed for backports in patch 1.
> - Link to v3: https://patch.msgid.link/20261201-submit-sun8i-rxall-v1-v3-0-01aa6280e6ae@gmail.com
> 
> [1] https://lore.kernel.org/r/sashiko-outbox-247233@kernel.org/
> 
> Changes in v3:
> - Carry the checksum-delivery fix as patch 1 against net-next, superseding
>   its separate net submission and removing the external prerequisite.
> - Rebase onto net-next at 0a837a30e55b, following Willem's review.
> - Link to v2: https://patch.msgid.link/20261125-submit-sun8i-rxall-v1-v2-0-4de03fbde087@gmail.com
> 
> Changes in v2:
> - Drop the RX_CTL1 lock and leave DMA start, stop and mode setup unchanged.
> - Align the EMAC_RX_MD definition in a separate patch, as Andrew requested.
> - Apply rx-all alongside the other receive filters, independently of RX checksum reporting.
> - Link to v1: https://patch.msgid.link/20261122-submit-sun8i-rxall-v1-v1-0-607789772c56@gmail.com
> 
> ---
> James Hilliard (6):
>       net: stmmac: dwmac-sun8i: deliver RX checksum errors to the stack
>       net: stmmac: dwmac-sun8i: align EMAC_RX_MD with tabs
>       net: stmmac: pass the MAC context to set_mac()
>       net: stmmac: dwmac-sun8i: serialize receive control updates
>       net: stmmac: add common RXALL handling
>       net: stmmac: dwmac-sun8i: support ethtool rx-all
> 
>  drivers/net/ethernet/stmicro/stmmac/common.h       |  14 +-
>  drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c  | 196 +++++++++++++++------
>  .../net/ethernet/stmicro/stmmac/dwmac1000_core.c   |   4 +-
>  drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c  |   4 +-
>  drivers/net/ethernet/stmicro/stmmac/dwmac4_lib.c   |   3 +-
>  drivers/net/ethernet/stmicro/stmmac/dwmac_lib.c    |   3 +-
>  .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    |   7 +-
>  drivers/net/ethernet/stmicro/stmmac/hwif.c         |   2 +-
>  drivers/net/ethernet/stmicro/stmmac/hwif.h         |  10 +-
>  drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c   |   4 +-
>  drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  77 +++++---
>  11 files changed, 222 insertions(+), 102 deletions(-)
> ---
> base-commit: d61ae230f2f0abf745283676f206950e8e545bf8
> base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git main
> change-id: 20261122-submit-sun8i-rxall-v1-2666ccf2a020
> 
> Best regards,
> --  
> James Hilliard <james.hilliard1@gmail.com>
> 

This net-next series conflicts with recent net changes in
drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c; please rebase onto
current net-next and repost as v6.

pw-bot: cr
