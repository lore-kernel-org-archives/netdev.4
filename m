Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797301840;
	b=YfHSdfQZVjz7u6pj8dcl1DFEynHzbqo0FGUKWlovCf6jDyHspK+zFoMa0sqHIeKudioD
	 fvHqKlhAUvYWTos/A7GBTnuaRcCA4sWsY0abGGj/ad/O3/hhk0Q1cGmNty5Oo/ve1oxQy
	 ghpRSnGQH7nPgFEB0UyWGZTNDHriNjMdCMhePbp2atLYbJ2qrGnhXbXuLeBusLaDzGl+c
	 QQs1mvbWhxJ3LL9ETRCpACffOhEyVlfRyBOMPPIW/JSHkqLsLgwMysACSANQ1CIzdz0bR
	 +57PYPV+E+ijbzfOyXT8ZlTeFEAXFtV8B03VbHsuFL3puhx38yQMW1oFtgNpKuCcY1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301840;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=tQvdceRS2loXBgmbQbDIpwfSDPwjq83Kz430vJBqA3o=;
	b=cg42B3oy0APdkczogGPi0DxB+r6B2u6bj/cAhLLqwkjOxtRF3tGgr/T9QkQD/N6FaXvB
	 Y8iFg/kFGV2qDVJHYbRFp0V+9al5gvHruw+g98Ikpg3l78UnOqty6E2bRDLif0AJny+02
	 LFsbTaucFsY9FQ105hIsBDq5xnaj3xNpCGwx0YpDub/qcHoNDsUYK+OwL0T6poyNz+qsK
	 eMbtftSkxqpbn3NxVNWvjItrCt8JoSM8o+jtxy99pMEGLdnzczY+oEWN1ejr3xYq9MyNi
	 nQrC1pQ+bgX4TLcaOEyYGINS6/5G7CEdC1tlXLvY11aq4kwttCADLYjSXyDoWZcvDvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ugreen.com;
	spf=pass smtp.mailfrom=ugreen.com;
	dkim=pass header.d=ugreen.com header.i=@ugreen.com header.a=rsa-sha256 header.s=pkvm2402 header.b=Q7HLHP5C;
	arc=none smtp.remote-ip=54.204.34.130
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EB64606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EB64606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ugreen.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ugreen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ugreen.com header.i=@ugreen.com header.a=rsa-sha256 header.s=pkvm2402 header.b=Q7HLHP5C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ugreen.com;
	s=pkvm2402; t=1797301679;
	bh=tQvdceRS2loXBgmbQbDIpwfSDPwjq83Kz430vJBqA3o=;
	h=From:To:Subject:Date:Message-Id:MIME-Version;
	b=Q7HLHP5C/BGR7WXuSZadSc2gvDQNEmCwaZU6hQb6Zw7MdR8GEsuIJiV2jKpTidXl0
	 6QXxF/44HlOE+LCxHL1q1jDY44Jvmv88duHrOCufThE8QZ4/CQ+0tTzpjQPJ/fn0ne
	 LqYdMIZpvBCmQcgjmbAzYvimPLp+qBdgz/Nv3qys=
X-QQ-mid: zesmtpsz3t1797301664tc7fc7abd
X-QQ-Originating-IP: iTjtu2zFzuHqW9/Z8quuOHfLPNVHK+vMOYXXyJlChiI=
Received: from localhost.localdomain ( [27.46.123.44])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 15 Dec 2026 10:27:37 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 4292773752034037343
EX-QQ-RecipientCnt: 11
From: "swing.chen" <swing.chen@ugreen.com>
To: Richard DeFrese <richard.defrese@proton.me>
Cc: netdev@vger.kernel.org,
	hanson.wang@ugreen.com,
	Heiner Kallweit <hkallweit1@gmail.com>,
	nic_swsd@realtek.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Vlad Banea <montrealtango@gmail.com>
Subject: Re: [RFC PATCH net] r8169: order TX completion reads after observing cur_tx
Date: Tue, 15 Dec 2026 10:27:33 +0800
Message-Id: <20261215022733.819303-1-swing.chen@ugreen.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261213020948.1098190-1-richard.defrese@proton.me>
References: <20261204023642.2933576-1-swing.chen@ugreen.com> <20261213020948.1098190-1-richard.defrese@proton.me>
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:ugreen.com:qybglogicsvrgz:qybglogicsvrgz5b-1
X-QQ-XMAILINFO: M182XWJxg1fqwzzd+VD7WtLle3y0Qlee1uv/dV+I1WRtKppdJ/NKfFAF
	YukTD2y7xR8RpQmk7V8YlokCf4n/2TJtJPaUfV1XnE+iwKQWwXs/rayo8SZXeXNJv8+McIp
	9vPvJp4walJD8nhRHKysoT+iDciEK/5HBzVpEGepCb9dPpTDwtig0lFnaAiHfC9Y9I2mu1R
	WumFliG70OMGkg3Po5USKRHILWyHxJ04HBbZYI3S5KbXga/VXuPwa2xK12UQ9Qw8O515n0V
	ZuoTAk+VHaG7p/TN/k9VwvTjAusU4R8osupslEanW5ZRQniRwgMXSHkhd22XBXQzFSCUEuN
	IleW8sr/z6GbDayKhJvhAVkD9eHhKqMbX5W0kmAl5oRVbBGOZrqZ9vJ1/YAmOoGkwwPZJkD
	NZEsTrUV7dgh3pq3cmI1o9L8JEbOpm5Ub6VvzDSby670D3XIYpUyjUFPXpL0jxFO+ioOCtV
	vBUF9kVAdRBx5dPEmyd1CtIdXR+oCARCC3QMS1KahJHEmrgsnuwjfz8etb9a8vSjjlgnBzn
	m5YaieifEkPkPIasGlhw3/FAkK6/Bbkgqxl6mZGlDCI7XklpqR8MESUfu0rluk/HusAPtcp
	FTRWlpgSHzUKArJRJIiex+d4azd5opZpGdOju5M8jULwCx3baEJoNLBMevvGKG7u8P8qgmj
	oB2ctBhaElYIYlxsOdSsVRQ/641zVKhNVfYyXxNfwVI2Lvphn1TSS1K9DhDS1/QeECsAhpZ
	4auqK23w8tXD/5BPCz/0K0tfqkUgvjETzBdkZOORauj87oXB/nZEFKaHy1r3jg85I1IwEL1
	7dDBe68KgOjyn/JvqQip7ISFGIwFmg6g3eFwG0YEJnTx073gjXIQIrrCTbLfxYsWt2vCKBM
	O5+k2PWQTMLngZGU1yHccmzGryMNwMrVoOhy9SFjFsD95cfLeYxe4uIhx2xlTNn/+Sv9x3A
	+XRLzXF4UYIgMIjw4Mq5GmDGHbJyA5r6/Hl62TpRNeL0aEoXAxbIv9yjVgOviKWKj6csTNv
	fER2aRNwitQJODSzeGm7O+t59QY7o=
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-RECHKSPAM: 0

Hi Richard,

On Sun, Dec 13, 2026 at 02:10:08AM +0000, Richard DeFrese wrote:
> A data point: on my board the rtl_tx() hunk alone (smp_load_acquire()
> of cur_tx; xmit side and BQL accounting unchanged) removes the stall.

Thanks for the detailed testing. The one-to-one correspondence between
stale descriptor reads and all 162 Tx timeouts is particularly helpful.

I moved the BQL accounting before dma_wmb() in the RFC to order it
before handing the descriptor to the device. As you point out, though,
__netdev_sent_queue() already precedes the smp_wmb() that orders the
update of cur_tx. The acquire load in rtl_tx() should therefore cover
the BQL reads on the completion side as well.

I'll keep the existing smp_wmb() and the BQL accounting where they are
in the next revision, and add a comment at the acquire load explaining
the pairing. We'll check separately whether this change alone also
resolves the DQL panic on our RK3588C boards.

Thanks for tracking down the Fixes commit and offering to test the
next revision.

Best regards,
Swing
