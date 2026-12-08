Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691754;
	b=PGuM8MTH80aHjhc1sB0EiYp/xN7ec3plCU7If8fSVSRTcaLQcPcUr9vHYIIqYoMaiqIN
	 2wfC0T+MKNBiGwDRJECVQLM9Kui/pembWjZIvDNtdXb23ESsMkET4FzcpaiqqJhtd5X+g
	 AK6su87RUt/VUCrLkVrO17qmXWQP9hg7v61Fvw+JTgPai0PVXLlMgF4c8u48dtYTnq2va
	 SlGknN+AAWWpZvXg+uPvo1g+pFtT8wEx9Fdn5V5gSzc/mO9SPwwcZhCpvXxfK4CSGe6AS
	 1bbJA/x1g1ojmn+p3RVuPVgeE/ebik5MT0A3E/UPJ7P5acjadcAxvhGGIvAp6HMbbwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691754;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=0aWziqAYDXRPMK+mO6VIM3a2qymBxvBjRMjpHS0Jfnk=;
	b=CzFKaGi4vnBWp0Cn5qC0kAarbh0ifL3dKWH17Mq0ihE9RtghffdxUiEpqALBHMsWxf7s
	 9aDVmSppwrvhXkagYNXHXAlhSWFXE+ObuLIvjQRXBjjqRXWAcfxXPz3GiTPlg6V8fhV4C
	 UX0FGkPHKBBKQQMcZVrIWzOBBxja1dqbt80viNz2OHuDF3hlw6K3WnsyY0ZVOvn07vn3W
	 mWdgwAebLMf70zSN1AZVgMGzYtKHUErMuVkmVbvorqYBLPvX38u4KbUw/m5l0Qc95BgID
	 FkfJbXWDSdtJUTPK+FotsjEYQebTmiNvAUVL5AEZJJCYitHtiFGvx6HiOg7K8nDoOIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=nxk4bheW;
	arc=none smtp.remote-ip=109.224.244.21
Received: from mail-24421.protonmail.ch (mail-24421.protonmail.ch [109.224.244.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BAEB606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 01:02:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BAEB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=nxk4bheW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1796691751; x=1796950951;
	bh=0aWziqAYDXRPMK+mO6VIM3a2qymBxvBjRMjpHS0Jfnk=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=nxk4bheWVoTOYdkpIqf7hJV0hOWNIfoF0Vfs3JsbBIVq9UTSqo+5J4SuyLsTtBTTw
	 K7ix9J2vuAv9y/yq/2FkA7pqAlqX+KoOtjzXs05G369PNpFZvx2KjXR5xm63+tTyj0
	 FAVl350UhfyPkDVDWyIU4qLZS2S+WiS/S2VOFMCjRpGFbNLk65tZlYugORX0P53DPn
	 mu6S7hPvxZ64SzVZnNNkHHljcpTurX4iZyHbxgoOWLAloIIgbCc2z3lHnpnhKuQjkj
	 T5f58I3M7V3FwFR3TPKwucv97qAFxhCLow+1I7yagEKZzFZwupJPPmL3eKGhvJLj4r
	 53M5fTC9D69Tg==
Date: Tue, 08 Dec 2026 01:02:24 +0000
To: netdev-bot+sinfo@kernel.org
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Martin Schiller <ms@dev.tdt.de>, "David S.Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, linux-x25@vger.kernel.org, netdev@vger.kernel.org
Subject: Re: [PATCH net] net: x25: serialize route updates with device teardown
Message-ID: <179669173687.79752.3690619016330033069@jaeyeong.cc>
In-Reply-To: <179665011275.3307.2130044112483811880@kernel.org>
References: <179664974081.59020.2605713911817216042@jaeyeong.cc> <179665011275.3307.2130044112483811880@kernel.org>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: 63a0387594e9a8d2f03c6f8c3f80425d55dc5c17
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

This issue was found by a static analysis tool and reproduced on a KASAN-en=
abled kernel. Racing route insertion with lapbether device teardown left a =
route referencing a freed net_device. Reading /proc/net/x25/route then trig=
gered a slab-use-after-free in string(), called from x25_seq_route_show().

