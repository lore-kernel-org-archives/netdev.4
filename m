Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492675;
	b=uzSwib+ojXkWG3w6XvtaewSfqRFImkdNXhs/0EC/QZ/qR3RfIDb76cEOi2E17j4n9q3A
	 +EtHCxzHiVYAzZuPXLlDWczkrNkseWPTDZPg/JECZQNnhNDRQbQxrTX2s6kD3YZ/P4vjF
	 1Gql1khMcZoiN/fgvWURIsSZcCt7zTgCOVcSg32t27nhXocV20bbEQBomiBxlWJow00mb
	 glY2n9urhF/Xsql4SmiaDBpynw3Y+7JWZMqzkFr5bL15zWS08fWTA5BlcxfDGmZKC6kdy
	 F/XBf0Hj9qpH6aeZdyFxTKVVPdlI5AogRe1xNFOwQblOnFMwyKXxLn8lTcBgAKCK2Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bSobQiiQe09ZULOrQgGsvTpHDd4jLn41bFIfacapUX0=;
	b=QSJPVBE31aYDuWOglmos6o0NX7QbDhJ43XQW3YUko49VVguaN0CC/ehATLwALi49UJ2F
	 q62HUG/dCyo6MIWcyCZLq/gZhbmDicf3gY/VfLiOTj3XP3efmMN8B5GzdfeUIlrUSuY6u
	 r1O+Kin4ZU+/2hv3Jjbs+vX5jbucjZ1dQaXdJTkQTLDcO8j/dY+y67moVl9N6K8uDTeBv
	 qqZvPQqERJbL2oh38EuP4abssRAlGOkj23+Mj6xKtUlurw321xyuyJx5Xv4wtXgwSLVvD
	 wLwJdVnFLWizL/OPZLAeljxArhrxKNV1eT0YhBQ5+kzPpEGdR5UXyjeGsoNkkmuJ52A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zT05JDDw;
	arc=none smtp.remote-ip=74.125.225.130
Received: from mail-wm2-f2.google.com (mail-wm2-f2.google.com [74.125.225.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE5AA606A683
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 21:17:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE5AA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zT05JDDw
Received: by mail-wm2-f2.google.com with SMTP id 5b1f17b1804b1-4bd7e8d86d4so6790825e9.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 13:17:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492673; x=1799097473; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bSobQiiQe09ZULOrQgGsvTpHDd4jLn41bFIfacapUX0=;
        b=zT05JDDwS0XYU4TR0M8GILPYjz27r8LX6QLr0tvS2Q7C2WFjBnuMqzbX4q3uPxA4dx
         hRke7ucHTwr8+FVBJMhVcgC6KPXT/YhqBgloY1ZSmL8uMWEgvjEkMP4S5kgA5JVY1x+7
         gidhc1hVQW1EdgqhXm1EzNZv9Ku04B1Sl8p6/M3tb3zlf5xstFZwSSVzBSoscxFwNRAE
         Riun0w8eTHmlDp6rvMkhweC2T2a7P7Pgff1088O8YnsI3w4ALlNjNgbsREis14sXAV8H
         z3XNgBNcm5tUMx0RDoJxfEGFQBxtfTOHIxbdP2+FPindAtZaDsPV9APfbdkiquXkqdoY
         Nunw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492673; x=1799097473;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bSobQiiQe09ZULOrQgGsvTpHDd4jLn41bFIfacapUX0=;
        b=hLT07LcCG5f1lKRIWJUEtSjJOvyaLjs9VPDoVedbhdjY5kIZWEe9QevQBBJQ7MZh8s
         HyNbGi7aO9zdnpcvNmnpJq4puzq4WBdCFIVeByWTmgLSpWw8i4oEEHXLt0tv4EnDdReu
         vuOf5deX7aj/GEhNgBE7XLxGbr2Gibmc2wNZQHfmq5yifHRuMVqb1yv4ue3TiisqkJ6x
         YMgST9D75rS4nWodRKv4BoCxKuGjIe80pduviS0uaFrUi9BEk/zqcQq2kY30OYGLWzQU
         g7Pw2rPoXDXmld7F7jKAJfOoNVwLPHSEgHe24xnTSkvIKFFM49Ol9w4poaWdp3xZZ8xX
         1Zng==
X-Forwarded-Encrypted: i=1; AL+hErHIeRajHRlydctCKYHEJv6NUT5B35b6p08KVEnbBWMa7DX+E+Hfm7Udsow9G0HAzoIt20ZkN+I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGl2FhBZa97TSrcPmkLOyvudsON3k7XTWoFMWASneQCaMGpkc5O
	Hvi8+N0cnmwzP8lZgicR57knftCM/QO7sMb/3Wh3WDlNpPL0DhVTbtW7
X-Gm-Gg: AZFdTZdJr97wojZhJ6jrG+DkrSr5RnrjIZWJz7miguVXqmP8Q7fbQMGK2ZuPCeeA9bH
	dzM9R2v/LwytOTSDck8k+DpyhCdsumvXB+Dahad4KYSuhy+u2UKspgFIDW7VKfoomFq5k3QSZam
	ahdH4wg3PkWDPBH6JMDsTPdJNeus4d9SHXK1q4YNuKaRGeDIpK8/CwODVxYYynd2n//pbEHQ5Q5
	RThigFQynoL8cbK+3jsjR6WXtwnLaolbaAYc19aNggfSI6Z4D76onO0nWVOadPQY4Kzl0gzGpMW
	23mHK89I+1lscWRM23MOc9qEH14zCEm613a4y+neKSX0ADutf4eJOTWF33xO3I5Ku0YnFgqu5EV
	hs/fwQvLTTOMKHWIMd91i3kzoz0kG9U3rbRuxw6RXbmsI/7mpT7iKnzi6nSUftbilhCeUUz0ooN
	qSwc4Rlw6MkF2S6vwrwAjRg0H5QigFU3Nl29QZIchyiyutqYLzei2hy2VNFeBcPKggEbzmSTJNI
	KN5Uw7IdMs1HoGQbu2in9gCXKhwFagFRZ02Ck8V+FxTj/UED3zKm13WKN3gfTyHOP0nDkXDhIwg
	GYomHkuafGK1aAR64DFyHF1pHqiC6kucGX3RppqoV3UhD3Pe1G9IT8SqtvGHNLwXCHK8W0oggbm
	XHPGaBcpO3kt/zQHQRBtwQ17Sw+yLPCC/
X-Received: by 2002:a05:600c:8b17:b0:4bd:7fd6:e23d with SMTP id 5b1f17b1804b1-4bdcf88fadamr343682755e9.4.1798492673050;
        Mon, 28 Dec 2026 13:17:53 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc8598d1fsm354198345e9.4.2026.12.28.13.17.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:17:52 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: jbrunet@baylibre.com,
	alastair@d-silva.org,
	andrew@lunn.ch
Cc: andrew+netdev@lunn.ch,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	andre.przywara@arm.com,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v3 5/5] net: stmmac: sun55i: Add support for Allwinner A733 GMAC210
Date: Mon, 28 Dec 2026 23:17:50 +0200
Message-ID: <20261228211750.467466-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261126064345.2569445-1-alastair@d-silva.org>
References: <20261126064345.2569445-1-alastair@d-silva.org>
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

Hi,

I tried v3 on an Orange Pi 4 Pro too, and I get a different result for the
clock. Here SYSCON_ETCS_INT_GMII is fine at 1 Gbps.

Unmodified v3 with the A733 properties (tx-internal-delay-ps = 2160,
rx-internal-delay-ps = 1800, the vendor's 12 and 10 steps):

  TCP to the board     946 Mbit/s
  TCP from the board   938 Mbit/s
  ping -f -s 1400      20000 sent, 0 lost

It's the same with the YT8531's CLKOUT turned off, so nothing comes in on that
pin, and also after five down/ups and one s2idle.

Alastair, I also tried your setup, with ERXIE set, no MAC delays, no RX delay in
the PHY and 1950 ps TX delay in the PHY, but on the internal clock. That gives
945 / 940 Mbit/s and 0 lost of 20000 as well. So I don't think
allwinner,rgmii-clk-ext is needed for this board. What did the stall look like
for you, and what delays did you have then?

The stall I do know from this board is the other way round. The PHY driver turns
CLKOUT off unless motorcomm,clk-out-frequency-hz is set, and with EXT_GMII the
DMA reset then times out.

ERXIE works well here. Without it, and with 1.9 ns from the PHY and nothing from
the MAC, I lose every packet, like Jerome on the Cubie.

It also makes a nice ruler for the delay steps. I stepped the RX delay through
all 32 values with ERXIE off and on. The 4 ns move the working window by about
20 steps, so one step is roughly 200 ps. That fits the 180 ps in this series and
not 100 ps.

For v3:

Tested-by: Alexander Grec <alex092lap@gmail.com> # Orange Pi 4 Pro

Thanks,
Alexander
