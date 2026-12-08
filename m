Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691761;
	b=gOvSrU96rCPYDJmZCnbHU/KNIVoR4bMUPyl9fKriKyNZBPIvs4Swp60ff2WtBWlbMLkC
	 nhTzbnn5Wl84Mez2UU1kbx44Eg6iILO01/YE65ZQwjIkW28Mg25oJa1L2PNmwvifTee3O
	 yRIydZGu/PY1oNWRRoZaFqaFo/7snKuZnhEmbE8Gc0aVP/QydpTfBAETpkL0cZ8mXG3Ua
	 tuIyqedgGsGGOdZ6meBhs94ok/wA8LlE/rhAPJDhyxIsSMHWRTRBGYFost84Ua8Qzh1qK
	 YMZYad/tRRpREYvdm8TujDSfjG2DxyQyIn7TFeaQvakTsKNnfBmB/J1+86XRc6VhAhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691761;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=h+TigspQGwnR6iarPqNFlgh/pbyiNzHWR6v1eqkDDzQ=;
	b=F0xdmPmijTLFY8oS1MX+GhWijEe74EADSC1od7S6+jBmOUSbTo0RLU6imPEKGWo8k6uF
	 dmxhZAeIkynIBf8mXtRiPMqkAAe0owEfURTnnaG+oaRVHXiHOYp+Jb0Tsng6ekgmKr0eX
	 /ENLbLaK8oFu+YXTHoqLN+zTCw5Qt9aw/L8vFmCM+M4DUkWC15N8bgTTzjygZ++4sdTi6
	 KqKHZkBocQtvBnV2jYRdx+xGMbzghTjSk9ipQUWLKO7njQ9G5J0/9i/b/74KtAkxG+xlF
	 YOzbaHBCjQ5wad9Lh6cvYSTGafR7MdwviyDsmDb1m4zPdWDqBblWmwvXfl/1rasO3cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=LC+yt5m2;
	arc=none smtp.remote-ip=109.224.244.20
Received: from mail-24420.protonmail.ch (mail-24420.protonmail.ch [109.224.244.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 101A4606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 01:02:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 101A4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=LC+yt5m2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1796691758; x=1796950958;
	bh=h+TigspQGwnR6iarPqNFlgh/pbyiNzHWR6v1eqkDDzQ=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=LC+yt5m2c4b5+YyWC2QH5v4gZAISGOSiT60KtjxT/0/t5EEFaSn90NTlTukEQMbKE
	 HYKsDaYvaBOSEjKyZAfEemW/pCU5SZamJ2t94qzcvl+4TKl/OmoKdXh1GTRfPE/Hr3
	 hIOdjP8xThgFfJCUIltcnANOve8m883tsDMzCDvCyEt2ZKZ4S7XEOPPlqCrVS15IIZ
	 3ziXlkaOR3cBC6hFpCI0dY4nlgK0k8ICu78+5tWuQB0knZDKZzpIC5+XZTl84bqd8D
	 9oBmXSqML/yuwW4inqsQ8KBwKVv9bMcgYWDm7nega6OP1vrojJEu0qSmHUz+i9PZAG
	 NvNzN2Bo/N00A==
Date: Tue, 08 Dec 2026 01:02:33 +0000
To: netdev-bot+sinfo@kernel.org
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Samuel Mendoza-Jonas <sam@mendozajonas.com>, Paul Fertser <fercerpav@gmail.com>, "David S.Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org
Subject: Re: [PATCH net] net/ncsi: lock the channel queue while selecting a TX channel
Message-ID: <179669174922.79752.11740249420683710890@jaeyeong.cc>
In-Reply-To: <179665011976.3307.12195288198294246263@kernel.org>
References: <179664975203.59020.15320931917946647738@jaeyeong.cc> <179665011976.3307.12195288198294246263@kernel.org>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: f0ae3285b4c42059039f4bbca2e735ed7993d017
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

This issue was found by a static analysis tool and reproduced at runtime. A=
 Configuration Required AEN removed the channel currently visited by ncsi_c=
hannel_is_tx() with list_del_init(). The configuration worker then looped i=
ndefinitely on the self-referential node, stalling NC-SI configuration. The=
 SysRq backtrace showed ncsi_channel_is_tx() called from ncsi_dev_work().

