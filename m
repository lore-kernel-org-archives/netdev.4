Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796481201;
	b=KRZtwge2ix3osnzKfh3FfsTtSiwM9Z9Kf7T9yiYWzUxHdLCcLYfNxCAvCLX43WXUiMFj
	 OqVsBCbHTy7i9smPZ68hx20xgzb+wTHbmpKehO9huN+KHCr2hy8Y62HNqdoUacxmr0ZMZ
	 WWV9eTKJVf3HwE3p4AzoO44OHmFhIPeVJYi8jlts5yTc9+d9iESCfaRW72BTGPwUXqsvM
	 xDhpe4CdHA6J7xWAE9BmbOy2NIhgD2o4pJiGw1D0upjk753KbYouJcIoDShjPVOd3rDuv
	 TWJHI8YYdwivtsHSxWgsNxnE0vkYR5KeLjZQ0eBSlZpS73cA8nLerlnbj+XLwzT/AFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481201;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=uBRLBrqak/15X/rqO2TSb8WBRO83Vu0HeioDMJq/uLA=;
	b=HcO9Qej3b6waHjQcr1ytYBPSoQBCxsKM3J/zrpWzrf1XDVNY1D2q7lRv/ppVX686uM8i
	 4MzkaDRCCPL44ZyVCaIeQ++SIP5DbvXObJkmYL7S2xWjUFf3mHREs0vOHwj2jNUiJyf7m
	 DdxHMRbrX1EsQ4jBuELQBoXCdCbn947eJuFVVD0vgCEiWqjJinJZOz6Z6IVHI2Hckaipd
	 aH0iUN03aHgd1K5RkV+G5omtZuv1XlaN8BCWXyES0FAIuu40uNoSLnBMwpBCLH2AWD9OK
	 uzwa1SEdR/Sp5HIpLivtcqwTWvAGERF/HGXVSkLGYSd5Q8f82Yl8mSa4tMrf+VSFdbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TsHNK3nk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66EE2606A332
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 14:33:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TsHNK3nk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 057461F00A07;
	Sat,  5 Dec 2026 14:33:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796481201;
	bh=uBRLBrqak/15X/rqO2TSb8WBRO83Vu0HeioDMJq/uLA=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=TsHNK3nk2fIrDJFAhnnRv0OZoi5iNSOL89LvRUHYVeLq6xvTsGqvQ3PQm0kcRTpJP
	 aRu0MuUq8l5z5R4fX6iA0bq5ZIYt4C4b4qA1qG1QUy0IniUgI2wHbOa4mQcSQ+1GcM
	 67kgpMDpFE2IsO1XafGaiHrGrd5VCXtlF3uQsbaeoOgK+P2bSBciNT+xyEO1iwVVS1
	 8xOzV51IiV9rZkqeH/pLgVWVXrQSXACsqmY5WzqOAOFaLDyhSq5lVy4y/B0ZbuaBkd
	 7KyxNZEKY24Q3l7x7FrgMEc0GNL2JBUZaJpLmMQSRYHBall1K9FnHA7r6dzw3NGmpM
	 kvT2YWySTmFzw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 5F6F0780043;
	Sat,  5 Dec 2026 09:33:20 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Sat, 05 Dec 2026 09:33:20 -0500
X-ME-Sender: <xms:sCAUa7knI5L7YRXctCL8wMxPm_ZjivLUUUQVrh-oNFAXj9fJ5dQIig>
    <xme:sCAUa5rzwraucwaBiAWxGIRlgIDzwGe0aKrvJM3k3W2NFh5DF2mTjr7pnOA9p0tGE
    Yj2KIMjIONNeoy856QHkM7FEaatXxSAYLyqlYWvnx7Dcq3cqUEubnms_g>
X-ME-Proxy-Cause: dmFkZTF+D/cpG4MonUS0a7ulAR6coQykss34LP9YmImFDiQgoFrAM59Enpxk6wxRbJPp8q
    bS0erj0HbpeQ/B1tMmgG3GZkEdnZW2ZoM31N+2QgxoDmsqriTlGJrcFk3aCg1D033nLcyE
    /HRNV5H3x6FwLg1XQve33TdlGQfGK2yPFcb5WWKCNVpbEeoDFTpJT67J4U1CTdHor7KNI1
    NSfQRhCzU6oDTQEqP9zq0ZWB/xfZU81MIHPXbJmH7DlnWAeaqgZhpo01oXYr61mfpDIE7j
    ULCWAfMhxA07rTJzdi1QzCJFwhJv7/ReawKUyJQiIDUQkU3yzR6sL4PVa3c83e3aRjAURn
    cR5+CmZE+zL03e7EbuWn0qNMQfaePTRpbDC4BKH1iTyHovJYgPMoV7LhX7z1IeuZWv26Br
    kTxYDhVXC+NjFtRDo/WW00fmULsoNAElymlRdZAHoIu/cEdTUqvRGFeTV7KZaMitDKqXCn
    tXKjthOo1jYfGi8+d4BC4avXMHX/qJJbtCOQieP/RWed5H5/QOu6OV1g7Pt0tz0LNuDgRf
    3K03wSh89UL8rGnTT+oJLnq7FW0XZlETY6UWYY3t/QVGVOU5BfwFFWirrzCJT7tqYENxfv
    Y+G5eZBGGc6v5Urf76VoFvtxaiNuab7VUPmbqyo6i9z3ucJ4sos4CYQhCDCA
X-ME-Proxy: <xmx:sCAUa3IjtkrSLpS6FfRpybVNP7iLrmMSbjzwK-sCCy6sVgvQFz4QgA>
    <xmx:sCAUa9aHS_u2Q8neY-hThd8OiedylobGugb3BLfQZ2A6jRIF7BnoEw>
    <xmx:sCAUax_2vpO0y6LRlCEYhWFQXiLMiFQ9WjeMUVKNEGcAunuona8BNQ>
    <xmx:sCAUa2YTss6a5rBGiRUI4pwkHr38_qr1ccGVrkcI6pkBRumOolo6Rw>
    <xmx:sCAUa9O6_Jw1LXckcHhQF0bkA4EOrst1EYqDiK4e0x_J0UCn0pnIjBpF>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 05772F60088; Sat,  5 Dec 2026 09:33:20 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 05 Dec 2026 09:32:58 -0500
From: "Chris Mason" <mason@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 bpf@vger.kernel.org, netdev@vger.kernel.org
Message-Id: <1796479968.1.15379.0@kernel.org>
In-Reply-To: <sashiko-outbox-251568@kernel.org>
References: <20261205012513.15379-1-mason@kernel.org>
 <20261205012513.15379-2-mason@kernel.org> <sashiko-outbox-251568@kernel.org>
Subject: Re: [PATCH bpf 1/2] bpf: Don't use an unset inner transport header
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Sat, Dec 5, 2026, at 8:30 AM, sashiko-bot@kernel.org wrote:
> Can casting skb_inner_transport_offset(skb) to s16 clobber valid offsets
> >= 32768 and fail to reset offsets < -32768?
>
> virtio_net_hdr_tnl_to_skb() can set inner_transport_header from csum_start
> up to U16_MAX - 1 via skb_partial_csum_set().  Under the s16 cast, offsets
> >= 32768 sign-extend negative and are overwritten with off.

That takes a made-up virtio header.  Every segment repeats all of the headers,
so with 32 KiB of them, none would fit an Ethernet MTU.

> An unset inner_transport_header at 0 then has an offset below
> -32768, which wraps positive under s16 and skips the reset.

The decap still gets this one right.  bpf_skb_clear_encap() takes the larger
of the two headers, and that's the outer one then.

> Does resetting a wrapped inner_transport_header to off misplace it when
> skb->encapsulation stays set, while leaving the GRO bug unfixed?

It looks like this doesn't make anything worse.  A wrapped offset is about
65,000 bytes into the packet, so qdisc_pkt_len_segs_init() already drops it
without the patch.

The GRO bug is real, and Julius Bairaktaris has posted a fix for it:

https://lore.kernel.org/all/bf33ad6cb30391be0c7f80b4714fd96e9874ebd3.1795884313.git.julius@bairaktaris.de/

-chris
