Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059754;
	b=n2Le2zwLQSpV7uSvGoKKHTrUIjsUxjHUByuSOGWRsheREQZy7NYbnUH0nospcCy7ESp1
	 o2vhqIeCXRaDGWalJuTX8SNpWJ4XYNUgUPYKpJOGi1QQBMYOcnLyr2ICtyf85xPNb14zd
	 A7fi7UP7Jn2y2dlKdXKO6Zyb29l9vpJ/y/DGHb+xq87swsQbp0IxTeWm+AGwwh9CaqwxA
	 VHQ50QBJZcjP/XF2ej5ESMckYaWL8/1m8jOJ/HxKHWCwB/CLJYRL6sg9RQVHIFKqsKGso
	 vj41ccpc7HrwPsqLM7pz52319snaXxi8gbCbp3B+z3Xcmn8lkshT05vSbFPM+iWKVMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059754;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=BQ1qXI82C1GQnRTzxnPmimZox5OJD6CFDVifmX9aRgU=;
	b=cdg4sRRqrW1G1fC+b5WAdvR49L3If5osTxdJAECrDASkWe6xYxAcuYArYXqYWx3xVFuW
	 tyJ2ngS4k6lGUIciPhH39Vmb2QzBwohuXQrn0I2a/Qond8HMjEPXO2NFfLu6b7cyBvVhN
	 DUxHpyQGSIY3L5s48+Lf94amc3stQEbMXbDe4dk7nrmTCy3RndUE0KV/3d7vKj6bahUVW
	 2VPzB6qPVbG+VyzxWgqvlKBHv0RPj9s3eQ4dHXNEXyfgbDT/GiHpOfQxK57VjFk9tm2w/
	 b3OB2Un9qYHxwyO56QpOYSrfCb4T8AnYmmyimkSGvYQQZJeeYlWqDupNJmo05ckNjLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IU9GzsHx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B881606A333
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 17:29:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IU9GzsHx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B23351F000C1;
	Mon, 30 Nov 2026 17:29:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796059753;
	bh=BQ1qXI82C1GQnRTzxnPmimZox5OJD6CFDVifmX9aRgU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=IU9GzsHxKa2ZXWxg99KDoIriRxdt1G8wS8HjqfY2bEuq1er4rbH690C4GNTehJTxZ
	 aQBu94e7b6Nm1eKNmqbt+u/VeZmeLnZg0TKztUA5U96ZmVR7R4No++erdy2HizoOFD
	 WNTob7/G970HcR5wKzmjzORi0As5eaWIaENz/yGbvPlPvIqC+aetQeAD8N3R1ws97e
	 WaoJrZT+CcCAbrVcOM+rxpJ88f18XhtYQRg8XFR4rahXNbdqMBpUU1ocNLRV0vVS++
	 Jo9qD/IHJNi7S43IbBIl7P9eYkl35/WatONeqrJHDa/be4/7U6pszavdDaGxIfH0zW
	 osI/IJRQaq3Iw==
Message-ID: <614a1256-afe3-4021-bb83-1e18162880f5@kernel.org>
Date: Mon, 30 Nov 2026 10:29:13 -0700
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
Subject: Re: [PATCH iproute2-next 0/3] dpll: add missing type and capability
 names
Content-Language: en-US
To: Petr Oros <poros@redhat.com>, netdev@vger.kernel.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Ivan Vecera <ivecera@redhat.com>, Jiri Pirko <jiri@resnulli.us>
References: <20261126090516.4278-1-poros@redhat.com>
From: David Ahern <dsahern@kernel.org>
In-Reply-To: <20261126090516.4278-1-poros@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/26/26 2:05 AM, Petr Oros wrote:
> The kernel has three dpll uapi values that the tool does not know yet.
> DPLL_PIN_TYPE_INT_NCO is the type of the virtual pin that switches a
> zl3073x DPLL into NCO mode. DPLL_TYPE_GENERIC is the device type of
> DPLLs that are neither PPS nor EEC, and ice registers such devices.
> DPLL_PIN_CAPABILITIES_STATE_CONNECTED_OVERRIDE marks pins that can be
> connected while their device is in automatic mode. All three are
> already in the uapi header of iproute2. The tool prints such pins and
> devices with "type: unknown", refuses the two type names as filters and
> as id-get arguments, and leaves the capability out of its output.
> 
> Each patch adds one of the names to the tool and the man page. The two
> type patches add it to the bash completion as well.
> 
> Petr Oros (3):
>   dpll: add the int-nco pin type
>   dpll: add the generic device type
>   dpll: add the state-connected-override pin capability
> 
>  bash-completion/dpll |  8 ++++----
>  dpll/dpll.c          | 22 +++++++++++++++++-----
>  man/man8/dpll.8      | 22 +++++++++++++++-------
>  3 files changed, 36 insertions(+), 16 deletions(-)
> 

applied to iproute2-next
