Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796249126;
	b=fCxwZblORGc0mONTABc2SBgPUio7AYVeTk+E8zPf3/L9C64qTUUwaVLrmjAxJJErIJIU
	 jTvUoy3oqPftXkSWf+Anb5lHe/nrZGo3IQCvkB/pe9h+B7zGUDmy+m+tYSRZ+qP2uf8Ne
	 wy/e+tUraiW1UY7SQCPwnvotibbh8pnyB5yx74cG8L23SYiTyfIFSSurAC9/+NlmnSVgJ
	 dthmOO0DtYgc8CZzejpl+ohvf9kvQe5vOE1V9CGX2u0rrw3DQu8z4JwLG2ohYqKImkLOl
	 mT1CEn8i6bWGdGScptp4eGNUpLXrdqGJfxp4YHSj9Tl9V7DoVQfW5H4ggwqM/usLPUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249126;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=7LjW2eNkJoGtO0loXeSE7x9hTDj60pirc4CXESs/ZUw=;
	b=k6OQifxghvx/Iox/Qa54SJOtU13VWGVLUlXPYoIzBz98kjmk08j1lIOe7iUjZU/m3zD7
	 7qONadDJXMhjG1tz9XvrN7cZMou3fZDcMTlV3aHR6ISGw8ghmDV6wUAm2GV3x22K/xEtW
	 cP4itQfdZfpR7Kj4yscPwctcqcH2h6v5SKfMqo7M2QWxPVJz5dk8pgsW2QOyjuI3T0QWu
	 piygPW99gW8EXrdWUF4CoOQ8b4v9Arh9D3CzueqMQXKRntb4iq8qTQdj56iREeR4a9Z/a
	 VK8ksSo/4VXyyhelM/4ZqOHVRs7Or84ROO+qn0HRlcbF+07KjnVViM2ICAxGIKC63qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=VAdbpB85;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E64B1606A322
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 22:05:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E64B1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=VAdbpB85
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 884911A18F6;
	Wed,  2 Dec 2026 22:05:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 475F06075F;
	Wed,  2 Dec 2026 22:05:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5A3D211EA1DF4;
	Wed, 02 Dec 2026 23:05:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796249119; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=7LjW2eNkJoGtO0loXeSE7x9hTDj60pirc4CXESs/ZUw=;
	b=VAdbpB85Ppl5vXUpd44YAcMO3gi+0wfdASpCm3xY7/DSLyOMkmRdFZDphOu0r8qVFufw1n
	FrMGCxCVCCKDQHArt4FWQR7y97qnHzrKO4KHQIB9VQ0o2X1Nd9IWYL8tQiKVnffD+vVzzh
	QyuehaqrL2wDwPwrAz2rBch784ey8L0CFmPUaVVU357GDVMmkXZ59nvPGbDxibHR7x4OHV
	knYTaQFbZTxvLFVI9KpDzVAvgPred7qQ8S5l6hbBNHQUAFru857QE8cTPF9tLTvjDZ7Sfp
	2SjujDgRfPqgmlRLhhTzko7vQLNsBDqC//HsQwY+o8hOy37ayxxEgVrPnqUxsA==
Date: Wed, 2 Dec 2026 23:05:17 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Frank Li <Frank.Li@nxp.com>,
	Shubham Patil <shubhamsanjay.patil@amd.com>
Cc: Jeremy Kerr <jk@codeconstruct.com.au>,
	Matt Johnston <matt@codeconstruct.com.au>,
	linux-i3c@lists.infradead.org, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, meaganlloyd@linux.microsoft.com,
	git@amd.com
Subject: Re: [PATCH v3 0/3] i3c: account for controller transfer limits
Message-ID: <179624910432.687852.5466388686639944728.b4-ty@b4>
References: <20261124060651.1987454-1-shubhamsanjay.patil@amd.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124060651.1987454-1-shubhamsanjay.patil@amd.com>
X-Last-TLS-Session-Version: TLSv1.3

On Tue, 24 Nov 2026 11:36:48 +0530, Shubham Patil wrote:
> Targets advertise MRL and MWL, but these values do not account for smaller controller transmit and receive buffers. This can cause client drivers such as mctp-i3c to request transfers that the controller must reject.
> 
> Add controller transfer limits to the I3C core, publish the independent DesignWare transmit and receive buffer depths, and make mctp-i3c use the effective target/controller limits.
> 
>  Changes in v3:
>   - Rename controller limit fields to max_tx_bytes/max_rx_bytes.
>   - Use FIELD_GET() and a u32 variable for the RX capability register.
>   - Use sizeof(u32) to convert FIFO depths to bytes.
>   - Add the DesignWare databook reference for RX_BUF_SIZE.
>   - Shorten patch 1's commit message and update patch 3's subject prefix.
> 
> [...]

Applied, thanks!

[1/3] i3c: Add helpers to get the maximum transfer size for a device
      https://git.kernel.org/i3c/c/5d498156ba9d
[2/3] i3c: dw: Track the transmit and receive buffer depths separately
      https://git.kernel.org/i3c/c/7580c0588b4c
[3/3] net: mctp i3c: clamp transfer lengths to the controller limits
      https://git.kernel.org/i3c/c/12b01f08bfc4

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
