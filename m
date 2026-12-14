Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242255;
	b=TtZj7pka5eMyPnTezt7ihZmmed6o7RA6FV/Mu85j1i69EJmDAcY6ROR0TgeejOmdnjw8
	 tpXzAJyAGeWuuy+hxWASYj8WlfY6N5OLYsqZXZWD3C2RqO6OnuDnu4ukn2LnHQ4RkQ5JQ
	 J8XPnM65i0CUfap1JVDx/7l/qiiwQrSW/YTfT20auFXZO5wc+13PsH45+BO4DV4vNolcz
	 bOinXLtAW7Glrua7ZS5Ggy+VPF+/vm5QfTipw0ZDHxd4odKEbbJfe+S1dCWegS88g9xBR
	 /NFqfAoXtFFh5dc6PY87M38GeHJYTlssL2eXDkRzqh/hQ6IdkuRzvTp4GIh+tgk0G1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242255;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=wAsF5xXZEyUxVwpt27BZHpkSPtV+0k8mMzNtcaDYqYA=;
	b=aoPyAVfY0MLQ1nLJ9z05tUA35v14tb6h4wsYh8wOYNMR1Jk/wn7vjyp0VaZA2+RO85Lj
	 0pgmt13KQxwvaaKOM7uoSbLppkxwd2ezZPyMkm+jQmNyDkDjBMtdm6QNtkiMuKSyxnhkD
	 WT/FeaKA2rFL/SU8W7e02BapID/RrnjLdQkzmNRdjnCSDM8+wVdde2w5+GEw42WCTj31e
	 +zHhaxmlxXlv8NuSVFBnrghdcskbjGzIHtRcNJLUxLaTG7e40keq5dseECmXE2GLW5+/n
	 2zZPhFEh3I61+KMQeUQ3g7B73oYsxrY/er8XF1k/A0m10MBgsOjizbiyYMwp6JU78sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="aRXt/QAS";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C52606A331
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 09:57:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00C52606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=aRXt/QAS
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 261711A19FD;
	Mon, 14 Dec 2026 09:57:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DADAD60223;
	Mon, 14 Dec 2026 09:57:31 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F158611ED2C00;
	Mon, 14 Dec 2026 10:57:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797242251; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=wAsF5xXZEyUxVwpt27BZHpkSPtV+0k8mMzNtcaDYqYA=;
	b=aRXt/QAS7+uAn3x2kqpekJnRy5099C1N4lWhogolyy/fP4YjTK+3XA5mF2bcEsUPFQV6Ap
	HTCS03EsFkm4P48m/a8CIdcFERcAcLwsHV0zgijspGmtBD+EfnN5YGC3tG3m160GzfqzWX
	LPQi6e1HK8bfqNqg4fIKokoXEnv3QRhEAsZz2g1jwd3HOz6kDWIbaSGLxwKuXmEX8YwnW9
	bOFcHefeBKmsSYSMD62TE0LzNHlN9rn+NF8DgcpNxJ5G9mTD9nwEWIB6kPRbFo7n44tIHi
	fR0rAWOLmNmHwNCsllGmymY1Ezgo9ekzpVbJJkd7QSDBxDo9CqnjBxUzcVcKlQ==
Message-ID: <d2396fec-ddf5-4c69-a53c-ac061b7e9a0f@bootlin.com>
Date: Mon, 14 Dec 2026 10:57:28 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH net] docs: networking: ethtool: Fix the C33 PSE substate
 list
To: Carson White <carsonwhite060@gmail.com>, netdev@vger.kernel.org
Cc: Andrew Lunn <andrew@lunn.ch>, Jakub Kicinski <kuba@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org
References: <CAMrKeeFe7BYfWAecjC+adkWZtB=S=N0Mvc1b_n7gerVH2Uk6zw@mail.gmail.com>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <CAMrKeeFe7BYfWAecjC+adkWZtB=S=N0Mvc1b_n7gerVH2Uk6zw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/12/26 04:50, Carson White wrote:
> From: carson white <carsonwhite060@gmail.com>
> 
> The kernel-doc directive for ETHTOOL_A_C33_PSE_EXT_SUBSTATE lists
> class_num_events and pd_dll_power_type, which have no corresponding
> substate enums in the UAPI header. It also omits mr_mps_valid, so
> the generated documentation lacks the detected underload and open
> connection values.
> 
> List the eight substate enums in header order and remove the repeated
> introduction. This leaves the PD_DLL_POWER_TYPE state unchanged.
> 
> Coevon indexed the enums in include/uapi/linux/ethtool.h for comparison
> with the directive. Running kernel-doc -Werror on the updated list
> produced all eight enums, up from seven. Codex assisted with the
> comparison, the edit and the commit message.

Reviewed-by: Kory Maincent <kory.maincent@bootlin.com>

Thank you!
-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

