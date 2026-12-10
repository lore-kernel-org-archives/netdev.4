Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898731;
	b=0mNwwM0g+0qbLipOM8m37rnExdvCE05B1+2Vgft4uBY1XEJTYfAPQ6EEdrySlGiUcmem
	 YqWsOEVGRHxoaGhY4j9tPcmszeIkvdvBE9kZ7esOCrSojTpcqWvYnUvcYM2xOpodcqJ88
	 pWvFAEN0YamC9wnaEvRWNavMfnriB4V6n8mgP25Ig1z+HqNIGS36SAm9s9hLjvopVY8Dy
	 u/YJGi3i1zs/YxcZ5gFqn197vWG3hl3g3sx61Q9wMq75p0rtU6ZL1FLhya8tXL+xEGJAV
	 Vx/O4pbZ1/J+rx2z8DERNspE/HZDZPoDt4CQJW0F0HeEjtt+iuH9T5JPbEe3MrwmhzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898731;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=/kFFx2I8NdUK5hMv4DnJVSPVK8Mg+2xDavuskZTeNU0=;
	b=YysHoFe7nXSkrtPQoeC6t35JNjhimOKKjOiqiqudDZLyX89UxSYEtPJ3hXkjDFWxMTqV
	 3SA44IwebfqlRqoLk58W11j6LMjqQqOPw2KEY4xfRVkJ1uHL6l7+Kq6fIORfcFRUFIn4G
	 1MM8hpMh2bLBbW8WxXnSrq1Me/PdGiiKPtgx+8++Y8maI8N53kzUoYFhoqb/C/oeh7TNt
	 yaqERA9rOpzMQHkgr+67k5rKyx7hrFcWaqwGSh9DKK9/IdbDC+MvpyD0d+dRYRWgI/jtx
	 j6njqP5P/rlz2gEFq2A/vO5uiHPA01pHMagbNZ5OCfIvhHVvU6Ve+jv8xjVnyMPRqWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=vDunyTth;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 853B9606A334
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 10:32:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 853B9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=vDunyTth
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796898730; x=1828434730;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=ag48hZ6iGt/GkW/sWQLIHHJMFCj39rfXP3EgUcPUifY=;
  b=vDunyTthG1gNI1LQNqh5oK086X9VVpqPp+2KbToCs1tOKANAsIztLJdb
   KjGoYx1UsEKG0z3w9VunLcQ3dmEdyyhFgKzzvLmrCmH2DUCAkcMMYu00C
   1Oc93NLANEgpXiZPTndUyLuPMmsRp+AeCTRLMa8RtDdVuI0ao55BTXQKK
   Mxlb5e/meCNB78LKpquexYBG+HvpG6MMfuxJXLlu/AS1Hxv1HVwzuq+Ne
   o+65cm8PljRSqza0H6apL6S7RtO01MCIyFWfGUbXk7X6Xaoy9eUk/8AxT
   VVgRpU54blz9OeCjHLn5s9B7bV2axv8y6kMf1D6DpbiHylX5jW+tddXA2
   w==;
X-CSE-ConnectionGUID: 27r4lfadS+K7Nwu1OsNRRQ==
X-CSE-MsgGUID: jZ4JwofiSdes8NWNwYc7IA==
X-IronPort-AV: E=Sophos;i="6.29,89,1794898800"; 
   d="scan'208";a="66719109"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 03:32:09 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.87.71) by
 chn-vm-ex1.mchp-main.com (10.10.87.30) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 03:32:09 -0700
Received: from DEN-DL-M70577 (10.10.85.11) by chn-vm-ex01.mchp-main.com
 (10.10.85.143) with Microsoft SMTP Server id 15.1.2507.58 via Frontend
 Transport; Thu, 10 Dec 2026 03:32:06 -0700
Date: Thu, 10 Dec 2026 11:32:06 +0100
From: Daniel Machon <daniel.machon@microchip.com>
To: Andrew Stellman <bugs@stellman-greene.com>
CC: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Willem de Bruijn
	<willemb@google.com>, Felix Maurer <fmaurer@redhat.com>, Luka Gejak
	<luka.gejak@linux.dev>, Fernando Fernandez Mancera <fmancera@suse.de>,
	Shaurya Rane <ssrane_b23@ee.vjti.ac.in>, Xin Xie <xiexinet@gmail.com>,
	<netdev@vger.kernel.org>
Subject: Re: [PATCH net v2] net: hsr: don't take the PRP RCT from host or
 interlink payloads
Message-ID: <20261210103206.bfs2jdxkzidolbst@DEN-DL-M70577>
References: <20261203204854.21502-1-bugs@stellman-greene.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261203204854.21502-1-bugs@stellman-greene.com>

> From: Andrew Stellman <astellman@stellman-greene.com>
> 
> prp_fill_frame_info() looks for an RCT at the end of every received
> frame, including frames from the PRP master and the RedBox interlink.
> If a payload ended in bytes that look like one, the master frame went
> out 6 bytes shorter, with its payload changed and a sequence number
> taken from it, and the interlink frame did not appear on slave egress
> within a 15-second capture.
> 
> Skip RCT recognition on master and interlink ingress. Frames from
> either port that already end in a valid RCT are now handled as
> untagged frames, so that RCT is no longer reused.
> 
> The issue was found by Claude Opus 5.5 running Quality Playbook, an
> LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex), this changelog with
> OpenAI GPT-6 (Codex) and Claude Opus 5.5, and both were reviewed by me.
> 
> Fixes: 451d8123f897 ("net: prp: add packet handling support")
> Fixes: 841afc9143ee ("net: hsr: add PRP interlink (RedBox) datapath and duplicate discard")
> Suggested-by: Daniel Machon <daniel.machon@microchip.com>
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
> ---
> v2: Also skip the check on the interlink port, as Daniel Machon
> suggested. hsr_get_node() has the same test but only uses san for
> LAN A and LAN B, so it is unchanged.
> v1: https://lore.kernel.org/netdev/20261202165002.49988-1-bugs@stellman-greene.com/
> 
> Tested on net 90ae4042bd9f (7.4.0-rc4), arm64 QEMU/HVF, generic KASAN:
> both cases failed on base and passed with this fix.
> A reproducer is available on request.
> ---
>  net/hsr/hsr_forward.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/net/hsr/hsr_forward.c b/net/hsr/hsr_forward.c
> index 44f6d9c83180..86d72325afe3 100644
> --- a/net/hsr/hsr_forward.c
> +++ b/net/hsr/hsr_forward.c
> @@ -682,7 +682,8 @@ int prp_fill_frame_info(__be16 proto, struct sk_buff *skb,
>  	/* Supervision frame */
>  	struct prp_rct *rct = skb_get_PRP_rct(skb);
>  
> -	if (rct &&
> +	if (rct && frame->port_rcv->type != HSR_PT_MASTER &&
> +	    frame->port_rcv->type != HSR_PT_INTERLINK &&

Thanks for adding the interlink. However, looking at this, would it not make
more sense to use positive logic here? If the frame has an RTC and arrives from
LAN_A or LAN_B:

    if (rct && (frame->port_rcv->type == HSR_PT_SLAVE_A ||
        frame->port_rcv->type == HSR_PT_SLAVE_B)

Should accomplish the same thing. Feel free to argue against it if you disagree.

>  	    prp_check_lsdu_size(skb, rct, frame->is_supervision)) {
>  		frame->skb_hsr = NULL;
>  		frame->skb_std = NULL;
> -- 
> 2.53.0
> 

/Daniel
