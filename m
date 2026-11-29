Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795939448;
	b=1Zs4j2108ZKlRj7Qh7VWiiMOTpnC/p5ptcqUvsZO/5Uk7RcK2/CvdAwAKFQFJmgZk3xr
	 vYesRPQ95+lNVGMcg/xnKmCGQVLbgOQ51fjeJ83/aGQwH5XCSOTIR+XtrvUHX6DMBdBjY
	 ISQ+tY583z1H6yC6uQweaZnZIwbLWF1c2TJeFg6lXIneWwXw8TXgUTq58fperXmX3llG2
	 w8p/vqTdfeBtA7+qrhkTTUfLA6wSwDUbVcFxXPuUd0WDci+PtEcQ/Wnl+EC845D4YzeWn
	 wBz5+GagRARzBY+9x9NSwJYlvijOEXU+XmgFBfLcrmuNhAVzE471xLAhjickN63aU7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795939448;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=2p3yGaGyNoC9BYW6u8qt+PhpbRdT80xnUF6VZSY6HZw=;
	b=3zXdKh1xl/ZIn5Pvn5OOAnixCryrq2j6XaetPt3BQRTjoEqH4EQavzW0j0xM7V3b0ckE
	 PVrw8UXeSWFAwsspx7vJXVn8c8VaSykh/zgu9VLkMd42vcQt5Dq/SWM07Z3JZzw+dk0Yh
	 jgNFr9S4vrDdOsW5ookdaCFxwKL062Znv4iTUTLqcaMvAqNkWjwP7NIZ0i3u4d/vewyFQ
	 fAIb5wqsxzOF187dsUlCQKSoiMxZLvyierXKgU2oA2tT8WgK5vSm1+UCY7XzGj9rhCrU4
	 t7Hgh/A6sDTxI+jrfJC8o2ORa+2thEjzaK6yPwJYSo8cO35Oe/ELpg3ZPoCvb8z6+CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=RgveosvL;
	arc=none smtp.remote-ip=109.224.244.118
Received: from mail-244118.protonmail.ch (mail-244118.protonmail.ch [109.224.244.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4400606A31C
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 08:04:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4400606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=RgveosvL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1795939437; x=1796198637;
	bh=2p3yGaGyNoC9BYW6u8qt+PhpbRdT80xnUF6VZSY6HZw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=RgveosvLvnzrXSvSAZ2ncKg2DltMeEaqikkMSjBDTM2mn2hln7/8+558wqLZ1w7Se
	 wf6ggN9new56cJ/qUlrArY/ctI9elzScbBsO65JgH7Nb/hutgAHa45Idcd8o2MVjF4
	 RykykF8hCty4Sum+YtJsFi1seA+vrpNCgFDe3UYwijl42ezRqEdIhUG8Ddd6WY+hV8
	 15QgDVm8d/PDONKr3HnCO3PCtADg9v3AXYKPO55O/yf/OlaLzCsbqCUET0emGOSiEt
	 tyHxcHQhNznrx0udCtNgYBcRbiCL9YQZqtHAn6pVNs2JmxjgxyMPflOtsZPMeRkj2/
	 EgtNaMgzv22FA==
Date: Sun, 29 Nov 2026 08:03:50 +0000
To: netdev-bot+sinfo@kernel.org
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, bpf@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] ice: fix XDP ring leaks on setup failures
Message-ID: <ImokWxi-fpVfkOgEpFXL98HW_WOhvwYkhzNlE_4JIvmN_COSZGfZD8GHAQc4awqVtUsQ3qx_jenS8JBQCjhEhln6P7MmrDkl2B0qrKNTCgc=@jaeyeong.cc>
In-Reply-To: <179593223468.3305.16477800614102184859@kernel.org>
References: <20261129055937.273668-1-lee@jaeyeong.cc> <179593223468.3305.16477800614102184859@kernel.org>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: 0833c64524d91b0c6c5c3f655d17d5fcb9109ccd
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

Hi,

This issue was found by a static analysis tool, and the patch was tested
under QEMU.

Thanks,
Jaeyeong

