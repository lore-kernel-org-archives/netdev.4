Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256417;
	b=btS9hxW6Ev1D6AVQ9/gu6pVsM1HrD1yzx2StYM2K1Jos9JgL+k5+5/Z6xYrv+IVjqnEf
	 zunGf6LUKx/NHV9qa3lZrIdTKjjBw8jHoRoFhvbL+vhwOAL1R7bOlFfJA+zu+MGWwN1My
	 NXEtpYe0NPXAqycx6cEEUARPeXhAULthmEFghULgeQ3nDuP8imJO1dVVPxhdMvKD1FTE7
	 s9+iEcBQBCnvB/BV0rYCidHLWamAf9HUhAv0Ex8MgK23cVRifKgSK545XDGKUYO01NLuR
	 rs5GB2y3N8ulUdlpqbIRcl+CJgElmaJWUZ1iKECbFsEtnoLe1zDBYJBFJSjIWH3D3rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256417;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Xc5sIa2wxDee2tN0cXNp1dvAvcThmVAW/lRSjPGzVcE=;
	b=4SPFAsGRSU8uh4M1ZYm+YNI3iIuiOq1Z1whUtrjspzFxFE7WCQUJ3Yv8pVriKILNy538
	 1M2Q9UaKiAcawojfFRLtU0TvWTZJMkQ5HYYu9dIUOZBflPUgexSDtPN94niFwZHdg+9ka
	 NoougJaElTZzJqtLw9m0ty6Cwe+NAjbMlMoBK8eBrMQR8o8iwTsfLsODQa7cJubpurmsu
	 xdGJ32Z+Lbim7eDbDM6qtMWJLY2fk6G81qXf6Qqx9GLnPitXJE3pBkhOsLOR7XUl1Vmzr
	 AVQhP53o3L7vdvGWpBvmz3CvyQhn/W4ppd37HpM1w5w9ATljSIMv60NDeB6dou/zLpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xdcbEbC1;
	arc=none smtp.remote-ip=95.215.58.161
Received: from mta1.migadu.com (out-161.mta1.migadu.com [95.215.58.161])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D472C606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 13:53:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D472C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xdcbEbC1
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=VrOxyY2B7WhgpXiObvzw1d72W6irtGCWVNLOxuWd4yY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797256414; v=1; x=1797861214;
 b=xdcbEbC12Vd3Uo4O24YWGQX8z+47qcc2SCsqrYdaZd51h/ciW+hNYTEHee0gux6rO7Z9bx4K
 rLoBvuXgxEJKDlmXoOyvkki9bIFxeACkplanKYZPDoJfumAk2m3kSJ9VUepdm1l91yEt2kSdYK9
 YCBw6tFFdubx4E+k7AMpmuiA=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5402331b5605297d;
	Mon, 14 Dec 2026 13:53:34 +0000
X-Mizu-Trace-ID: 5402331b5605297d
X-Migadu-Flow: FLOW_OUT
Message-ID: <49ede6c0-3969-4d62-9d71-e7bee27e572b@linux.dev>
Date: Mon, 14 Dec 2026 13:53:33 +0000
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v3] ptp: ocp: add support for the ADVA TimeCard
 X2
To: Sagi Maimon <maimon.sagi@gmail.com>, netdev@vger.kernel.org
Cc: richardcochran@gmail.com, jiri@resnulli.us, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, willemb@google.com, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261210145804.58126-1-maimon.sagi@gmail.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261210145804.58126-1-maimon.sagi@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 10/12/2026 14:58, Sagi Maimon wrote:
> The ADVA TimeCard X2 (PCI ID ad5a:0420) keeps the PPS timestamper, the
> I2C controller with the board EEPROMs and the TAP CPLD of the X1, and
> adds an NMEA serial port.  It has no signal generators or frequency
> counters, its firmware rather than the host keeps the clock's time of
> day on GNSS, its FPGA image is not updated from the host, and its two
> SMA connectors are internal to the card, out of the user's reach.
> 
> Add a resource table for it on top of ptp_ocp_adva_board_init(), with:
> 
>   - no TOD block, since the firmware sets the time of day;
>   - no SMA op, since there are no connectors to configure;
>   - no SPI flash, since there is no FPGA image to write;
>   - a reduced attribute group: serial number, GNSS sync and CPLD status;
>   - has_cpld set, so the CPLD is identified and can be flashed through
>     devlink as on the X1.
>   - osa_version set: the image version register follows the layout of
>     the card's OSA software instead of the X1's - bit 31 marks the
>     loader and bits 15:0 hold the build - and devlink reports it as
>     4.<build>, the fixed tag 4 marking the new board.
> 
> The X2 is the first board whose init path calls ptp_ocp_tod_init()
> without a TOD block, and the first without SMA ops or an SPI flash, so
> allow all three to be absent.  ptp_ocp_tod_init() dereferenced bp->tod
> unconditionally; it now returns early when there is no TOD block.  When
> sma_op is unset, ptp_ocp_adva_board_init() sets up no PTP pins and no
> SMA state, probe registers the dpll device without pins, and the
> debugfs summary neither prints SMA lines nor decodes the PPS1 source:
> the X2 maps the gpio_reg window only for the CPLD I2C bus handshake.
> 
> ptp_ocp_adva_board_init() also derives the signal and frequency
> capabilities from signals_nr and freq_in_nr instead of setting them
> unconditionally, and a board without signal generators registers its
> PTP clock with no periodic outputs, so the X2 advertises neither.
> 
> When there is no SPI flash, a devlink flash update without a component
> fails with -EOPNOTSUPP, rather than letting ptp_ocp_find_flash() walk
> the children of an invalid pointer derived from the NULL spi_flash.
> The same check covers existing boards whose probe was granted too few
> interrupt vectors to register the SPI controller, which crashed the
> same way.  The CPLD component is unaffected.  Boards that have a TOD
> block, SMA ops and an SPI flash behave as before.
> 
> Update the documentation to match: the CPLD versions, the fw.cpld
> component and the cpld_status attribute now apply to the X2 as well, a
> flash update without a component is not supported there, and the fw
> version is 4.<build>.
> 
> The card also carries an AXI Ethernet MAC, which is added separately.
> 
> Tested on an ADVA TimeCard X2 with FPGA image 136.1089: the card
> probes, devlink reports the board, firmware and CPLD versions, read
> from the EEPROMs and the CPLD, and phc2sys tracks its PTP clock.
> 
> Assisted-by: LLM sparse
> Signed-off-by: Sagi Maimon <maimon.sagi@gmail.com>
> ---
> 
> Notes:
>      The hardware test in the commit message was run on v1; the v2 and v3
>      changes are build-tested only (W=1). A retest on the X2 will follow.
>      
>      v3:
>       - Commit message: the NMEA port is new on the X2 (the X1 has none);
>         the X2 is the first board to reach ptp_ocp_tod_init() without a TOD
>         block (ART has none but never calls it); the missing-SPI-flash check
>         also covers existing boards whose SPI controller was skipped for
>         lack of interrupt vectors. (Sashiko)
>       - Use a neutral extack, "No FPGA flash to update", since it also
>         applies to boards that have a flash but did not register it.
>         (Sashiko)
>       - Register the PTP clock with no periodic outputs on boards without
>         signal generators. (Sashiko)
>       - Decode the PPS1 source in the debugfs summary only on boards with
>         SMA ops; the X2 maps the gpio_reg window only for the CPLD bus
>         handshake. (Sashiko)
>       - Update the stale X1-only CPLD comments and the cpld_status ABI
>         entry to cover the X2. (Sashiko)
>       - Rebased on net-next.
>      
>      v2: https://lore.kernel.org/netdev/20261203122416.425770-1-maimon.sagi@gmail.com/
>       - Keep fw_tag static: 4 for the X2, so devlink reports 4.<build>.
>         (Vadim)
>       - Advertise OCP_CAP_SIGNAL and OCP_CAP_FREQ only when the board has
>         signal generators and frequency inputs. (Vadim)
>       - Check sma_op once before the SMA loops, and move the dpll pin
>         registration into ptp_ocp_dpll_pins_register(). (Vadim)
>      
>      v1: https://lore.kernel.org/netdev/20261130143150.326311-1-maimon.sagi@gmail.com/
> 
>   Documentation/ABI/testing/sysfs-timecard     |   4 +-
>   Documentation/networking/devlink/ptp_ocp.rst |  30 ++-
>   drivers/ptp/ptp_ocp.c                        | 264 +++++++++++++++----
>   3 files changed, 232 insertions(+), 66 deletions(-)


Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
