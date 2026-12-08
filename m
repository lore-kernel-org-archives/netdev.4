Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796702602;
	b=X2k+gPSg64CahmFFaV9IaGX2K82niW3ic+/VJbMObcO29fgiaCHF7A3MNOiaV2wmK9lV
	 tc1eh8O7/tZRebpcZohfheSwJ1izR8Dp4kumU+CheSa16/1yIxQg6QuZ4xbbhabq6I9k4
	 XYoOFRuZPR9Ntj69CzTXcB5eSDGbkEtZWNMRgmFfe8TmuVd+f9uLLMmTwNfHd4xstq9kO
	 hQ+S0weAEPQHjonxUtFc4f7fYAWoyCzorLQoq8bvMFKnHWFAuHGiVFngVheXJ6PqPW/tm
	 f3ab11PI8Bhd1UkKTsJOLPgJnaneJaACR+EeXNd0prBkwWVDzymzUcnrJgdYrxD1p7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796702602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/OBNI02v2WdSQGUg3untCdzptwSosuP+YxI49143Gec=;
	b=qYWGZHXjmXJPUO9yHjbazlVcBee/Dmb1vHZ8GR1FhHRxVCvaZM28TDUq17P0RMujCRl7
	 5KiqzjElnzbpnqTAsg2gglcGhfE3eCOEtFjVcHrLe6vYAQuWpWsg4YCtMHSU5DcLVly8y
	 iyesY8manbVfCrVdDYrY/mdg4nJhR3Fy1vnq+KkyuiAr8G5/RfGFbRT1IlFLZhQkbakgn
	 o6NMnNdmR0AM0RxVAmnLAMGKHw/xRYItYy208vYKk4nJruE2ev0TCt+kSNOoVJL12564Y
	 nb+oB8goFW9Ix4jPnukHyrurB2E5iIfX1uDaZlDTxdkA5e4CyvzR6GkVPNLTGvV6v/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=PHIxZPtG;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF056606A32F
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 04:03:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF056606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=PHIxZPtG
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so2365290a91.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 20:03:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796702601; x=1797307401; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/OBNI02v2WdSQGUg3untCdzptwSosuP+YxI49143Gec=;
        b=PHIxZPtG27puDU7tU+xoX5deMpNwCyhN6rF1n7qfH+8xAae/v1wL2YYsmUdENnvlDs
         BGXL4omWY16KT2TPJcEyRW2I/HmSKrw+QNiVSlgwInTWOkq3tTrWVgqExBB5Kfvv/9SV
         u7TffwpsnVAnWdi3Bmo1ow+CDYOvnLIBbAKUJh/SKN5lVBiU+pSw2lcJxSRqeZ/EBIkr
         azl+QmlUuoeO03yObSrvZ7aIKE9agih6tLxnsn4QGJ51IuJtuSRRE6RmZFwHdzJ9317y
         Qjesq3S5bDx3qtUoYw43SN2YwSz3EazuU/DC3WifUidSXWYTbEKLVKxKObeC7n27DxOO
         eFLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796702601; x=1797307401;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/OBNI02v2WdSQGUg3untCdzptwSosuP+YxI49143Gec=;
        b=nk6/RINSDLGV0urJKEYJ8oO9tLleHbzbzHFe8ZbCd+jTgwgzZnfn8fM1qcAOZISorT
         E53tQ1BreSHJKCdg0d5bP7FGwKpBV5RKo9wLh59CvGTf3R6j4J7/RWhhLMe+jJm62JH0
         V2nE/9qZmEWqMH1epFKnISXIGkd3WA12C4HuflF7LJC8bkczDUNp4V2D4mO6VutmR+z9
         ASnwa19H7Mo4b/uwegpe4VKhJW2YNz3lJ7jk+D4CqhowtbuTp75XWtytZfLOkvIKQFkY
         apT24I+8GSPlxmYtc1Gzyg/K1IMwLYztHxpxh2ioFOHsPLVibDpe2YHzEBqG4iYLyUN1
         DSuA==
X-Forwarded-Encrypted: i=1; AL+hErEqVKJGZm4dCMb3xexx09b12zUO0bsTWecnH6mODCIMXEdnLfLHtoHFO7fjNZ7I2XzgdoG0p/c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtlRQ7H0XBimXpp/9UGPj8Vp+bJnnKaZ2G2Sla9bE/hnpR4p94
	1Kr6yxV3NXzyaas7kii99QQPBLW4ig9jnFd+Qz2gHEoJ9KhAkvvjRBE/mE9rnKh/FXzhpCKdAQA
	EShGna2uvfVToCVrlDWIpKV092V5XqrISc5K8dJ9Z54zyuGjawC4g
X-Gm-Gg: AZFdTZci+8rLvM+or/WHPt6I8lYcrdx88IWzPLlFPFtAm5QVePYTsKlIdDV7SR5PLlb
	dTW2tmtSov+xYzubPTgdv/Lv80JLCw4iKClGl+Yzn40NfxJoOMwWRmPNsTRMfGmFJHMoljGoUNp
	QJ+LFkbCbyj6AMVGBOWvzbntRPHOY4LeUDlBAZ6vDm4l4kS5hKouLVLpgGlL0bh4I/ViKimrFFf
	VzyVn5rRrlhoJwm1kE9JfskqhpgckCuDcwXguS05n0wtCBp1S2KI/+JyEFoz15twrtzF/GlZ7af
	SWSqjoHT8axjkuvJdsT5Jaf1Me2IBvB51Dfn8aJO+s/MmtuLR1hDdaqRewplhsBY7JPHLwCAkef
	ZfVMD2NXjOrtM8gDdP0RFQJkvK8E=
X-Received: by 2002:a17:90b:5242:b0:3b5:a3:442c with SMTP id 98e67ed59e1d1-3b5e069791dmr12076802a91.48.1796702601262;
        Mon, 07 Dec 2026 20:03:21 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84f7acefdsm299555a91.2.2026.12.07.20.03.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 20:03:21 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Willem de Bruijn <willemb@google.com>
Cc: netdev-bot+sashiko@kernel.org,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net] udp: drop skb extensions before deferring the free of a consumed skb
Date: Mon,  7 Dec 2026 20:03:20 -0800
Message-ID: <8c40a433-901b-4e6a-8852-24202501eb5a@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <willemb.2492d2d4eba8@google.com>
References: <c3d49b69-bd8d-4c34-b02d-60b64d175610@mid.andrii.net> <179608303318.3146.3152537105022972219@kernel.org> <willemb.2492d2d4eba8@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Willem de Bruijn wrote:
> You responded that that is not reproduced. But if it is reachable,
> let's fix this in one go.
>
> Also since the TCP patch is getting a respin. They can go in the
> same series.
>
> Unless there is a smarter way, detecting a frag_list and doing the
> same for those skbs is straightforward loop.

Agreed. I will reproduce the reassembled case and fix the fragments in
the same patch, and post UDP and TCP together as a v2 series by Friday,
11 December.

One catch with the loop, going by the code: a reassembled multicast
datagram reaches each socket as a clone sharing one frag_list, so two
readers could reset the same fragment's extensions at once. Not
deferring an skb with a frag_list avoids that; I will compare both.

Andrii Tereshchenko
