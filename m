Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796545905;
	b=J3Mp+vEgSQmXAUS0W0r2H0BcovgZC+1SpvW3EVp+IG87iXsooMWUF36J5ZRv08c/Uyqa
	 jzxK2b8Ka30IjnqhVmKj4aUgoUMhgnIlLnwRAofaWVfaRYxqyalcgJzKkQRNzFD4kU5aK
	 TrDguU5M97YAZH9dFJBfRIRNlG2XfaqLwnhwzNY0WSNjam3GtgBD0nYnwlLOK1z7nMzI0
	 vkMGFSomCRvctI853kKEBnHo1tuycDinznRm0YivjXbARyKvsQc9CzlUT5uQBMLZWBoJG
	 3n5+I31YSMpZp7R9mNDBESewNRoyYK1GCP+TCfFb8tYq3eG4hReCNW30+5F3eKaKxIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796545905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u/y/MAmEFNcNKrR2/f1egK9AWJwaOcx++yUTQjRUUsY=;
	b=Tx369hgJZelVRyjAhPjHZU29HuQEtbglZFtVYiFsaTPfoydceK7gdtuJQrfoo2zBkOLQ
	 34K0T5u8W+3Nl8S+D2H4WUyKTnWAGzTqbPyQjt52XV5qG1P/Kjal+Ruj2q3WuEaEk8XG3
	 rU3tmWLqRipR2y7PUeA+08OJtt6/VZ5WxrdT/+uF+BEjocovTy1K5ucUXcgg8cRj1zp9Y
	 G58N7wdE21D0TLUBKKc5W1G0k94/vzRrFbe7TQpLrPQL8OeUjZXlIDwmBP5nriJFus4of
	 JfrX57y8zm9Wwz32ScOncdyW/167bPFhip+s+1KWGCHpglUc9ms4lyf4M6pL3riWCpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="xEN4AX/u";
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67663606A322
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 08:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67663606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=xEN4AX/u
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so2612028a12.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 00:31:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796545903; x=1797150703; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=u/y/MAmEFNcNKrR2/f1egK9AWJwaOcx++yUTQjRUUsY=;
        b=xEN4AX/udjD4U97wOpNHlaj+MKTV+cJa5jM87FO1qj53kVp7bZFPwr3cRMxQKCsNRA
         Qh3d66+8P7z7Fu4SEo/ystS9iqFZsg9yUgtS4zUcdIM7ET6YF/QBfS0/9qKcwhM47bd5
         C2wPr0dVSDBt0hPgBrTu6ursX+7m4tOvwrZzdTftwVII7cpt9+ZiauK+mUQAMdf9Nb6T
         Q8lnE5vks0agVhPpCcmMbXVAwAPtlp7mrCXdBqrXw/lZyCd/eFwPbcvUKNTDVcrCKu3K
         iXSuSbqKI4Z+4tKzOsFDRhvgmNxRh0qvrzof58rbEXnX3LYmaUh/9Z1Qxa7sbXe7rBsS
         tUOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796545903; x=1797150703;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u/y/MAmEFNcNKrR2/f1egK9AWJwaOcx++yUTQjRUUsY=;
        b=ixb7AvhrX8f5bPll0gr9CyGxiSCq0qiDgS/zyqXRja4GF0v/lddlVyPWFMKLmJntP8
         cn/2TUqXFOTDvEYkbPvW03fekaE0E4Y1w5XRhpjeoBbIKeqzl6jl/pdGUkL7h1W80UxD
         Rr2lV30Lgv8L3Bt95DapAW2UvjVinfq86MKfDZFmcWkeC5b0lXv7h4MFFG3SzGjS4OPG
         L34lI34FJWGO14Z3trv7tZjFmObblSXuAfROplZ2wQm34Tl6jDMfh26bRPvUOhdv0Ueo
         XITpz6B5k3OfC9MGQ/0ddSgJY4Xri0G9xoJorR/TcCAeo6TeySvzOOYsqKhlc40hrLiw
         lcBA==
X-Forwarded-Encrypted: i=1; AL+hErEpZn1KgXoUzD2Ve+VkZNN++vn31jAhuhSE223P0PneGvZUGa5GIdnKcA8XEc/1PEebGiReUGE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBxCH40KZvY4O1cf+AiNrZaqsmvL0CtMm7VcBLDWqQEbdNFEeb
	28xZUDBK0BGvjtQjkCgfaEgkekGHXm+/BLiA8A9SnyB/XMEF9UzBjb6pqSLL41zCDQ==
X-Gm-Gg: AZFdTZcf8Y5DbIg408I6YULr4ZC+J1mm37PPHsNASw7yZD9Ohgm2cxcGlcwPseQW5eb
	8JiYGHo/DDGnZdi1hjUN9jOcQq6hNXzxED06q8oF1ldWfHlNxRChzKKG41VYG39T+IXMEwN6nWL
	brBMz4//+uiHHI70dGih/fsUswWU0OS4QD5DFZioUVrMhZONU73126rrEMnXUNdp2KbhVsGEmST
	rVJavrXgKPCVZcANzmd7uecWdX4CnlL0JOIAOJ00C4nAUu2LnBsv4P26Lkv4Gp4xdmAmK59qlKq
	pENNtBcFxLMjEB1Gl1IFpnFisORnfd4XtGuD5cdUaKY4iWAIJKeebGC3d+lwo/03IXOFwEXzOin
	RPT/NFTqURnNclGDdcVW6s89Jijiq6M0iRjWE+3B0p2CDd2D/SkOzW1jSKsZ7Lf30HG6GGtVOSm
	6+6JZj33JHovhzcPtGc+qJkhICkRiqlwhKxHSC15Ym/vqMD8ArFf2Ksq+4zgKRabdWxPwukL7aP
	FT79AvawhrZoNCTRGrHSRzaSqBVIQEbgWZ6eTmBySGQmFQeASbhcHV8EWpajxhjmq7UznQpGJsE
	uEz3Px8QruN5DkKIvkzsBxhUYeCa4UJ2UyO0F2Z3v9qf8EMd1ip+G/5MozraqwqzgfgbjTcyoCQ
	1FfzKNVZy+trWDqlM4ptW3mHf9RALbzFNcEirKcj2sZMuT+d5x8HXnJalQLdmU+0SMXBCM2xpwK
	JuU27JBrAJVlnZ59w+1JEPtpTxcp6aEMjc+UWUQOPxKtHRJUMG/jVn2UvVpskkf2ZPZMA3XNFvL
	7WAg4PqqYf4WH4H3x3Jr2jfCGmdATc4upoFTQLVClLFxvQSRlAf1LtygGxgfHai+tu1yuwg7Vg8
	em40lvL+3L7UM2Z5HMbctz9rDYNWLDnSyRTadaKwPlw=
X-Received: by 2002:a05:6402:371a:b0:6ba:9b7c:d897 with SMTP id 4fb4d7f45d1cf-6bcc1d0a519mr4016736a12.33.1796545902785;
        Sun, 06 Dec 2026 00:31:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affbb4.dip0.t-ipconnect.de. [84.175.251.180])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00924asm2483793a12.31.2026.12.06.00.31.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:31:41 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Pawel Dembicki <paweldembicki@gmail.com>,
	Joris Vaisvila <joey@tinyisr.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 0/2] net: dsa: tag_8021q: undo failed VLAN adds and a failed register
Date: Sun,  6 Dec 2026 09:31:37 +0100
Message-ID: <20261206083139.1730290-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

dsa_tag_8021q_register() leaves ds->tag_8021q_ctx pointing at a freed
context when setting up a port fails, and keeps the VLANs of the ports
set up before that one. Patch 2 fixes this; it was v1.

Sashiko's review and Willem de Bruijn's review of v1 found that the
failing port is not cleaned up either: dsa_switch_tag_8021q_vlan_add()
returns on the first error without undoing the ports of the switch it
already programmed. That is a bug of its own, also hit when a bridge
join fails, so patch 1 fixes it in the notifier handler for every
caller, and patch 2 relies on it.

The register bug was found by an LLM review (Claude). Both were
reproduced in QEMU (x86_64, KASAN) with dsa_loop given the tag_8021q ops
and test-only error injection, one run per case on net 6902a2bb708:

- setup of port 2 fails: without the series an oops in
  dsa_switch_tag_8021q_vlan_del(), with v1 or v2 clean;
- register fails at the CPU-port add for user port 1: without the
  series the same oops, with v1 VLAN 3073 stays on port 1, with v2
  every added VLAN is deleted;
- a bridge join fails at the CPU-port add of the bridge VLAN: without
  the series and with v1 VLAN 3088 stays on port 0, with v2 it is
  deleted.

Changes in v2:
- New patch 1: undo the partial add in dsa_switch_tag_8021q_vlan_add()
  (Sashiko, Willem de Bruijn).
- Patch 2: err_free comment corrected, mt7628 named (Sashiko).
- v1: https://lore.kernel.org/netdev/20261128185520.852955-1-julius@bairaktaris.de/

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (2):
  net: dsa: tag_8021q: undo a partial VLAN add on the ports of a switch
  net: dsa: tag_8021q: clear the context when dsa_tag_8021q_register()
    fails

 net/dsa/tag_8021q.c | 25 +++++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)


base-commit: 6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2
-- 
2.53.0

