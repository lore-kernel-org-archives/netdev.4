Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313623;
	b=DiuWSdnY1B8kIOWgtoG6UW0Xkiz2X2CjdNzUW+rUy6aJD1hO317gM7vDdAu8zAueksL4
	 9PVw5GjgOwQFNWs/xpwsSnCCkcZpZFXAFOLnvBja9cKy/UB557z/l0Y26O21woD1uIZAk
	 0bz/I+PX2TOvkz3wEQCFq/2PlmxxSZ4asuKjmB3+l1r07L9eHUZGGS9GcstQyjpTCGDyl
	 RzwnVXz1CE9G9z3aaJhGgYGuYUMjb3Cn0pTs1O+J442EAGTjXSXETz/CosYKFkykv1U5x
	 of3CEMtwgAYSZrqG0miASsAlBXK3aCgtfpRtb2opZA9NDSnHz93RuakCanpPpic3pfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313623;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=CD/MISffjD9N2VS6DWGfLJ90t+urSvHhjZZqlhlDcjs=;
	b=Y3kqaGj2S+gHM3n1hxr2OPToGbb41Vl280HiNsB61naFpTXYAP+vA/q158EBX2cn0Sio
	 YoY9JTez7R3nCr2m21f4m3J1GKyJB29P1f+Eq/fiCjjv2D5+/+CCzf+/tAENbWwqzmgyO
	 bCeDnc//Sw6IIAlqxYyHtSSX5hVcbjcZWPjlJ6dGqKCN0+YCH53WMOa77dNdA+2Ruji8x
	 aEtFbo6k3eCp/ocnJAOGo20RwMWDeRE1Rb1P1FKx+rwiTH82THzZFh0HWZRjTDL0irNu6
	 mui75IxnL6NgnyXftUK4Qn+ha6XioG8h83WDHL9lKYOLmbmvwI1fGHAWJ2S5wNTQZ0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=wWVEjU6k;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0CE6606A333
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 16:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0CE6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=wWVEjU6k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796313623; x=1827849623;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=3QkH2fJTFzG4we2bCUaUP2VFZAjwiFmQSQGdGmWEZlc=;
  b=wWVEjU6kjzdDXYupS2hi5Zo4QnhJiJ+hQgZFs3PowWmCkwcjIg+HOR18
   Kq2pc/W6sPgHe8OdT3hhwZtfSNQi5Bs50jH3BECkZ8E5gYbkjWtfV1DKm
   j7tdWgpQ15GvPciw6h1ktBbQAXqdwpGCxNwrUURk1qyEKi37JgJK/QGBe
   LJ5WC+iO8x+dMYvdK4h4F1EpW8QrAYyynY7G7U+4UFEVTBVQcQaG2GHfd
   i2j42soMgYE4Y0eZqZ+uW6A/N/XQCjVNWnQ0ImGfgDc3MW9YjGjKs3n5x
   cuZlXSWJrcVy7pW4hmyDGMBSrjy4NbbHZFbpMAKNu5+mIp/R7gAQrqIT2
   A==;
X-CSE-ConnectionGUID: MXU4LUiaQN+vq3X3B9VoTw==
X-CSE-MsgGUID: kS0wnppkRQifEYCTdu+nCA==
X-IronPort-AV: E=Sophos;i="6.29,248,1794898800"; 
   d="scan'208";a="298830559"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:00:22 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex2.mchp-main.com (10.10.87.31) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 3 Dec 2026 09:00:20 -0700
Received: from DEN-DL-M70577.microsemi.net (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Thu, 3 Dec 2026 09:00:18 -0700
Date: Thu, 3 Dec 2026 17:00:17 +0100
From: Daniel Machon <daniel.machon@microchip.com>
To: Andrew Stellman <bugs@stellman-greene.com>
CC: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Willem de Bruijn
	<willemb@google.com>, Felix Maurer <fmaurer@redhat.com>, Luka Gejak
	<luka.gejak@linux.dev>, Fernando Fernandez Mancera <fmancera@suse.de>,
	Shaurya Rane <ssrane_b23@ee.vjti.ac.in>, Xin Xie <xiexinet@gmail.com>,
	<netdev@vger.kernel.org>
Subject: Re: [PATCH net] net: hsr: don't take the PRP RCT from host frame
 payloads
Message-ID: <20261203160017.g7tuthwkhem4jot6@DEN-DL-M70577.microsemi.net>
References: <20261202165002.49988-1-bugs@stellman-greene.com>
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
In-Reply-To: <20261202165002.49988-1-bugs@stellman-greene.com>

Hi Andrew,

> From: Andrew Stellman <astellman@stellman-greene.com>
> 
> prp_fill_frame_info() looks for a Redundancy Control Trailer (RCT) at
> the end of every frame, including frames sent through the PRP master.
> If a UDP payload ends in bytes that look like an RCT, the frame goes
> out with no new RCT, with the payload's sequence number and the LAN ID
> written into the payload, and hsr->sequence_nr isn't advanced.
> 
> Skip the RCT check for frames received on the master port. Frames sent
> through the master that already end in a valid RCT now get a second
> RCT instead of having theirs reused.
> 
> Fixes: 451d8123f897 ("net: prp: add packet handling support")
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
> ---
> Tested on mainline 19cc08c1a6a6 (7.4.0-rc5) in arm64 QEMU with KASAN: a
> UDP payload with such a tail went out as a 106-byte frame with a changed
> payload before the fix, and as a 112-byte frame with the payload intact
> with it.
> Found with Quality Playbook
> (https://github.com/andrewstellman/quality-playbook) running Claude Opus
> 5.5; the fix was drafted with OpenAI GPT-6 (Codex).
> A reproducer is available on request.
> 
>  net/hsr/hsr_forward.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/net/hsr/hsr_forward.c b/net/hsr/hsr_forward.c
> index 44f6d9c83180..6cec0d36e9e8 100644
> --- a/net/hsr/hsr_forward.c
> +++ b/net/hsr/hsr_forward.c
> @@ -682,7 +682,8 @@ int prp_fill_frame_info(__be16 proto, struct sk_buff *skb,
>  	/* Supervision frame */
>  	struct prp_rct *rct = skb_get_PRP_rct(skb);
>  
> -	if (rct &&
> +	/* Host frames have no RCT yet, even if their payload looks like one. */
> +	if (rct && frame->port_rcv->type != HSR_PT_MASTER &&

What about the interlink? Same check should apply there.

>  	    prp_check_lsdu_size(skb, rct, frame->is_supervision)) {
>  		frame->skb_hsr = NULL;
>  		frame->skb_std = NULL;
> -- 
> 2.53.0
> 

/Daniel
