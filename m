Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796883056;
	b=stxSyikjATZRsCz2UBZAQvYt1ZrsmHlwKhZ+P0hfp5HeGKZUn9Nks4fsPqQ6gGdAO5yy
	 11RmH82/oC899SJj0Yzu+vpKpN5lT2ineGsQrllJZl+yxK8bXv8owQz5MVFfBXYTIDUfy
	 ZTCPwaxYJ+jB66MY1Phkf81HvS5ps58M/80iLKdVJPWF6h84IVmXF637/m78GwBNZTvYq
	 U6zakHqnBmeaBCBH/oT/OAHy899vorUbMmfDNzLylJbqQr8Nf9RH3DwYRwNbX3FNG8XKO
	 C5I+jdhbVAZlcNtr9wh7NFmPsklMPD+ua0gc7KsUdRxpFkOkopWU3LnqMcfAYgPAkPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796883056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=3E3mX5P0lxWr2/2OIeOX6qcJb4j2lhzIcbOdHnL3hp4=;
	b=LpMgMnhbWowG+tspYGP3C5jWJxY4ry0x436R5WWixH/GS9ipUkZGaqt9HRqYwjLZtDQj
	 fN40WUXoTt7SL8reIyG/AUTOM4KlYSmTz1hdV6aLfjUySazdQwIVue9Z3jKy/SRZiMCSp
	 dQ3SDUjNGUf8jbuVhoKxfDOoZw+BmvUn4Ibs5IKLq45h9walNxQHJf52+K1arCXLZ3Cg2
	 iEn/AM7SbX1ab9hWJpNDoMMEjW14KbfHFN4O+YmrORXXm1PlckJhDkRO5JN0N/zR1ougm
	 tS4fPorrijlBwEbuwF1cYHvN9ReSaXfnoKH9jyPM3FQdtjTANAuxj/6QlX9asws7R4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GU24OFqL;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E70D2606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 06:10:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E70D2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GU24OFqL
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so889007a91.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 22:10:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796883055; x=1797487855; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3E3mX5P0lxWr2/2OIeOX6qcJb4j2lhzIcbOdHnL3hp4=;
        b=GU24OFqLYNKludyWehItvdTBEkEvWIpPfh1t8AuNzaVMrdyIip9I2Z0UcDkYa9bMuf
         Z2hDSjiSHQLhKJgMRsGDaMB2PNQZW359jAn7ZV4llAWzST1AH3DRx9bUvFV/6SdvMhZe
         QL4avND4OhWRSNTpKbcwXD7DJzU8tHhKWlT9UkkXWsAix0rV3s/ZffM892FGwdIKnFVu
         dtWqbPdEoB4N8KQ50jAAsrHcOhHyrSsMxxXstbqlEXLatSYnwMmIks3+zlJhb4rx2bdi
         YODsEBIuSQbsQxX+Rd+Zfx5ZA5BCj8Ad4vAtKEOGbhE4fJ+QsVKJ7sw75+A+H9do8GJr
         CQww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796883055; x=1797487855;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3E3mX5P0lxWr2/2OIeOX6qcJb4j2lhzIcbOdHnL3hp4=;
        b=kXSSv6G7wlm/cXHO3yzyUyZpf/Ah8xqA1KobJ4mQ6mGRnAgnFx/IKefklydn/hWNNW
         Aze6fDHGee/j/6dhiR+XG19spGuxNW2fVp4rA5/M0RkWCPkYSe3kyY6dLWne9Vl1k8X3
         QEYue6F9cow/Lwq26Fk2/ywjh8NUIRlyal6IpIzArNVot6mXcHC90TDJOW77LZJbMHsc
         WZTeN2hZsflzxD6eF9quxdZj0aJpb15RS01CbCifzSFV+gXaKDWBZF63R4iohFtDA0Mq
         hVDI4Xe0ban8bg+Dg6mzHZUs/0YZbJVPm4bqCO03cgI5fyXhR7FPQUNlKAoL+9vo8U/H
         q8oQ==
X-Forwarded-Encrypted: i=1; AL+hErFg24VkUd+qupH95JMUW+MTEVJHYFTMMBDGPFG2NC9eMMKBWYCqPLTINhKMUVjjNj2fb1g3vxA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeVwWdc3Kzqo0nSX8GRF2pOJFf9AbszlfAQbfM6QG46GxED4CM
	eFOsBxyCS0FJojPZVH4ZcW4YN/ezDuACKi74BWi7uTkzf3zWMltdaHgx
X-Gm-Gg: AZFdTZcml9NUq+Djcc0FIEAXQIQh+q+FiniDYfwCVkxrU9R6gB7MGJMHWJ8mE89s9cu
	oEpf85moON9CA5rHB5NpSxklqYB8rkhVPtTxDnGNn5KeAjoaC4CkiRQCOdh0h9si8WMfGsydd5j
	AjWBiPqD65nvBtstjTi2Z96v3x1UNuovgarLXxsMpp5+TJ02hDMN4whMXllxtboebVdFYkFf10V
	+15yx/qGC9ixMLNytf9rR1wEcwaJ5v7QBeN1z4DZF90zZxmSuShMxt/T5ooYz7FKYP5WPKgURNc
	ln9y+fH2ezU4V+OPwnNY8VfBr9gU8m/qZyTI1pyOLgvwWjBWlAkMXyT1udfr/gAy+0UC/1Bfcw/
	s/g+axVB0HZpQhwvw5jCZjHOEH2QLSesEPKzwgRKlobjl3lPWdcuNvBPilbtwiJ6eIVZMdLjJq8
	Gi964qOuOUwBrTR5YSndDBMFMjMZZIQb2DYsYAInyFsNfP8YdVQeMRb9u3WDHU+92T5N/42V0OP
	eOUFN8VxVhlfg0s3LtFbui5NKq4ZfPhZQ7hhOS27OnwOCNkR/m4NbVkBK3ypA/LbVspHvIXlcMU
	vI69X0zra4v3eXPdJvJLz7frkUZXbJAG/z1F5huZdBIh+EKUYS1plUXAa4ixX+Vet241NdCuriI
	P/kpiK7Zie8YWDtt2otYfF/bO
X-Received: by 2002:a17:90b:3c02:b0:3b7:e55b:c579 with SMTP id 98e67ed59e1d1-3b86f7335f4mr3864912a91.63.1796883055231;
        Wed, 09 Dec 2026 22:10:55 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d399203sm2316308a91.7.2026.12.09.22.10.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:10:54 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Wei Fang <wei.fang@nxp.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Frank Li <frank.li@nxp.com>, Shenwei Wang <shenwei.wang@nxp.com>, Richard Cochran <richardcochran@gmail.com>, imx@lists.linux.dev, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 1/2] net: fec: ptp: guard PPS enable and adjfine when PTP clock is disabled
Date: Thu, 10 Dec 2026 14:10:48 +0800
Message-ID: <179688304897.3484646.1135672304776450911@gmail.com>
In-Reply-To: <179684288104.3148.2757972105626924328@kernel.org>
References: <20261207070110.2593457-1-shunsheng1218@gmail.com> <20261207070110.2593457-2-shunsheng1218@gmail.com> <179684288104.3148.2757972105626924328@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for the review.  This v1 series has been superseded and all
three points are addressed in v3:

  https://lore.kernel.org/all/20261210060936.3482778-1-shunsheng1218@gmail.com/

Specifically, v3:
- Guards fec_ptp_pps_disable() under fep->tmreg_lock and disarms FEC_TCSR
  before gating clk_ptp.
- Starts fep->perout_timer under fep->tmreg_lock in fec_ptp_enable(),
  cancels it in fec_ptp_clock_off(), and checks both fep->ptp_clk_on and
  fep->perout_enable in fec_ptp_pps_perout().
- Allows PPS disable (on == 0) while the PTP clock is gated by clearing
  fep->pps_enable and fep->ptp_saved_state.pps_enable without touching
  MMIO.

pw-bot: cr
