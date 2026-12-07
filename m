Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666353;
	b=yRiP0CqhCdjCKYL2fqMutQDX6Zra4T4gNhD31xW/CuXVoFkL4eLTIVk9s+xmDEQZsvY1
	 9Ku4r/zbqUwz+PLvQLZTW7lyOOnYZvY/Vhi4K1a3E0PlA6+7Hhz0XEnQqfrEbIUmeOIEP
	 DPeXG/SO1UrboEt/vIw4N5BmvB3u9YElzoHITp3gA4gB5DdC33chT5cvFDui8Fyx2Ge0a
	 DwYYETyMaeP57G60rdIq5Uv4yNvKDe9LwXPxgwRc7aLXzoZAYy2WH0Zc6Ftx+aEvzNptp
	 +QaAaybGr8VIEVdIKOQjHSHsCUz6XVZzTxW8bnvGCYHN+a6wgFUTHJuGO6EIXZNJ/SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666353;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7hR199k0kIDHPtIBUmGaduapCzHIYED9RpyVkRJVhXI=;
	b=u17E/WDPoF0SSkqGbrj55zeXbkokYsVA+cf/81WxYA0QAG4/QpUduq9QxiV0nIN09ewM
	 mmsiTkejj7VemZq2yQoB/8UArF1W8yorEXsj/AX7acMbEmQWBbIQFAvyDbVScRfqIJWmm
	 DC/Z1TE1hy19cRuCkfy+R/iF956SayGvKTFxDaaNQWPO2YBMsK9QWh6b4LbjwPaEB10+G
	 aFsupZC5szW+D8OciRHBD+txfD7ZmAtsyIs3j7rk9zmFwuYG0U8lHEDiTBwqJgzyOQ8/B
	 ag8bZfgq8VUtixpWIfb9+gFx1nlDgMry8tTgjWTFJTsgtR9zdgzuYt6gjgNm00bAKlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HoF4yNzS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A991606A32D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 17:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HoF4yNzS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30B0D1F0093B;
	Mon,  7 Dec 2026 17:59:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666353;
	bh=7hR199k0kIDHPtIBUmGaduapCzHIYED9RpyVkRJVhXI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HoF4yNzSNuEf/bR0RIghQjrf73Gg3Mza/A4bpRrMPFmbKCRVoSn/5LEn+faoACwng
	 iyh5PitOA1W9/7U7luFCHo5oPN0g7cUUYSOhDX9CEai0977zB+cmgbYAbfcV1DVo8N
	 l8jtL3IiJNSKpt9IKIlNxVd68PPVFyf0BIOC1NnmdaGZPRaLiQVzPTLKBjo+etWKMq
	 dp3c3BKPZi+79dHmhCNyClpXgxhas8Ewf6wibcdSZoZ4I12AZcIVUyem6kSOGUPjQ2
	 CdecITaJ/w5qRXlbnHyvhfVdzTY7sBusePWpQWEUPVnmBxwZYsD3+tG/CWy/7waytG
	 3CZWqDrP0RDrQ==
Date: Mon, 7 Dec 2026 17:59:08 +0000
From: Simon Horman <horms@kernel.org>
To: Ahmad Byagowi <ahmadexp@gmail.com>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, jonathan.lemon@gmail.com, kuba@kernel.org,
	pabeni@redhat.com, richardcochran@gmail.com,
	vadim.fedorenko@linux.dev
Subject: Re: [PATCH net v7 4/7] ptp: ocp: recover SMA direction from both
 enable bits on bind
Message-ID: <20261207175908.GP192805@horms.kernel.org>
References: <20261127-timecard-driver-v7-0-ahmadexp@gmail.com>
 <20261127-timecard-driver-v7-4-ahmadexp@gmail.com>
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
In-Reply-To: <20261127-timecard-driver-v7-4-ahmadexp@gmail.com>

On Fri, Nov 27, 2026 at 11:22:59AM -0800, Ahmad Byagowi wrote:
> An IN: None request clears the input register. On bind, interpreting
> a clear input enable bit as an enabled output (SMA1/SMA2) loses the
> disabled state that is already represented by the register pair.
> 
> For configurable FB and ADVA connectors, use both enable bits. An
> enabled input or output selects the corresponding direction. If
> both are clear, report the disabled connector as IN: None. Keep
> the existing per-connector default if both bits are set, and leave
> fixed-direction hardware unchanged. Probe does not rewrite the mux.
> 
> Developed with coding-assistant support using v6 review feedback.
> 
> Fixes: b2c4f0ac53f3 ("ptp: ocp: Add ability to disable input selectors.")
> Link: https://lore.kernel.org/r/179579808276.3135.5382400825629748441@kernel.org
> Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>

I've forwarded an AI-generated as a separate response to this patch.
But I don't think that needs to block progress of this patch.

Reviewed-by: Simon Horman <horms@kernel.org>
