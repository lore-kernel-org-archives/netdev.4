Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414510;
	b=Z4/eDZHD5LyhFC7nGCFNWXZg1joZp/epO6+pkxFFbO0EKcdApdULrfIEses3WuHdO8HJ
	 s/6AQ8P/6tac2zGk488RXVuZKlEeTW42QQnn3Uluop57bcRcFq92bVjBSmIlDAcpuK6RS
	 H/FZ5hOnLj24e9jsme/VBzaP/a7klEZ4Iucgd+9Sp+JQDK9X8FPRnvW5t/7TfMl0ttDGV
	 RTosBEekor2Jb+p+MVt1MEiwJGhTbtMfnnwEwVqPs8H9FGdh52vBBZZTLw5l/4ZQU7OQ+
	 bGcUCZ6I/Tch3D4QR3Hj2q8J1zEcvHA/KTfsXbG/TkrzAqS1ld+wo8z5VCyeFblwacA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414510;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=E894pH8Wk95wDXDEDR51LbZZkjCZRFP/P1AwJ5IqEvQ=;
	b=yd6F/ue7Mg2poQztFsAPM+C6O+4boTpaSBQCoCjIWXzzxv20ktFuG3/ljZXNvW8R8Gh+
	 P0BcXG76Q73Ds5UX+CYSxo/TM8L4qnsb+kuk0ohBViWhOzxINHsViucH3F26JqRFy1ozA
	 zdkVy+dGtEcpjGzBlNoR+YI9pA7BwzNTUSSu7cQ8ZuSDOaGL+SXYy+0qJ/e2V3odNJziO
	 728GDaUy0OCAFH74mib5SpugGSFdf5vT7hhInaufIgt2h3WBiS9yiKB9sg62n4mm20QmM
	 8L3P/dJNMcWvA95I+esRXc/BXYeHvOv3mRBC01wB4Esl36eLkN/+Lv1AbV6UTVx/oEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=euApmnR0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07F3D606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 20:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=euApmnR0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05AC81F00A06;
	Fri,  4 Dec 2026 20:01:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796414509;
	bh=E894pH8Wk95wDXDEDR51LbZZkjCZRFP/P1AwJ5IqEvQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=euApmnR0YyS3Ei/qsT5Z1jeVKJwv+xZZZoCXsxknZ3gW4J86uGIzLjrkkzDOg1+0O
	 ejtnNkuJyRrxBsy9Qf8X6Ych8tzZFi00O6xxRCxK5b9Fe5xhSaFB6kpsp6InCgjgC1
	 YKKxpKCm1wrnNLJsZx8L4lmi9qr2WtroAXPofFowWAIPmst6BEVZJzm/Jv9caza2nj
	 Q17c8/GkQF/sQDt7HYOwkCpC7gKhAkqk/JFBTLtRI89t3SO3F6joahZddn1Gah+jIT
	 vmDqd6NHnpSfEfGgdddE98XmzaopeQh3mIxjEK1THYB35LJTTsUjtEYocfjGj9mAP3
	 ho4XB6FkHLWRA==
Date: Fri, 4 Dec 2026 20:01:44 +0000
From: Simon Horman <horms@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: ahmadexp@gmail.com, netdev@vger.kernel.org, richardcochran@gmail.com,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, vladimir.oltean@nxp.com,
	vadim.fedorenko@linux.dev, andrew+netdev@lunn.ch, arnd@arndb.de,
	john.stultz@linaro.org, rmk+kernel@armlinux.org.uk
Subject: Re: [PATCH net v6 2/2] ptp: disable unassigned timestamp channels on
 unregister
Message-ID: <20261204200144.GF192805@horms.kernel.org>
References: <20261126-timecard-core-v6-2-ahmadexp@gmail.com>
 <179579937848.3135.14198689317939903929@kernel.org>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179579937848.3135.14198689317939903929@kernel.org>

On Fri, Nov 27, 2026 at 05:09:38PM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 3
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] ptp_disable_all_events() in drivers/ptp/ptp_chardev.c now
>   sends PTP_CLK_REQ_EXTTS with on=0 to every channel below n_ext_ts,…
> - [Low] The changelog says a coding assistant helped 'develop the core
>   fix and regression tests' and that 'The regression harness exercises…
> - [Low] The commit author is 'ahmadexp <ahmadexp@gmail.com>' but the
>   Signed-off-by is 'Ahmad Byagowi <ahmadexp@gmail.com>'.
> - [Low] ptp: ptp_disable_all_events() triggers spurious dev_err() on
>   idt82p33 removal

These look like legitimate concerns.
Please look over them and address them as appropriate.
Likewise, please examine the AI-generated review of patch 1/2.

-- 
pw-bot: changes-requested
