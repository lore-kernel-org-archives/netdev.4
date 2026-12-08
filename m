Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722010;
	b=uFstTGyl34EeDymrHmQLlURv2YxW9l52cCtYWRk44gMAjtTGRbbvIKr5YUdTlH2vbRZ4
	 m9ZELBsGqwEYfEyJgxHng1q7Q5XbIcGNXuE28GxJi5PME+pJce61/chrQ2We4xHQCT2KM
	 Qql4RIYMDLXyi6kI67+peYqLQmtSYXSUSeJXc206buaWa9fyHV2KhO+L/cT3uB8mjBioP
	 vikcrO5jMbU7+PCs0WBHUK8p6L5ji2LCRonYlR5RC5o6GLEZJoxzXdvYiLBzJRAxJHxBe
	 Ym2yY6Vl8sJMgxl4EMX7DF9vOI/SUTwysHwCsbApWArxRuyPmUxhF0Fo4bi53nDsdfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722010;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=/hbRo2qC8HnkKapoWKJOVuFRUfabuYzvEjFmRA/k014=;
	b=TtBjcZVnAUJt+uHjLftM8fbbB5DmUs5PqvaVz+Rf0o4Rx18q3ryd+xFu0rFw6QQfR9bX
	 +pnIcixuuD7/G2cMLGbY3GFQ5Kw1KBgtHqV7RgKCi1/5QPZUup64Yzx/kHsVCksEr8vyA
	 1p9OKuvfXI9m5KiXLGtYKyDMJYCJdYNwAxitZceKkR1jljPRpom9jJq16xIX5apjMadRK
	 oSoIzWXqE/11LK4JLnnBACrnl3zbEHzYiiqZCHPwBSKSsrVWoFwbfCMf1grCK28jr0vwl
	 Oy4a+Es95h5/GnuTCZVzL313HHY1ot29aOaTVREoQ2FIKDSsc7xRxIO6zdD880kMVfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Fpgrxik9;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E40B606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 09:26:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E40B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Fpgrxik9
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 23214C08C92;
	Tue,  8 Dec 2026 09:27:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8869960259;
	Tue,  8 Dec 2026 09:26:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 50A1311EA090A;
	Tue, 08 Dec 2026 10:26:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796722006; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=/hbRo2qC8HnkKapoWKJOVuFRUfabuYzvEjFmRA/k014=;
	b=Fpgrxik9N/D/11CPFluEQssdjUdh54CynnmzTMm0SAJKGGZWTNiOWN/7zQB86YehHjFowD
	tBI/R/Wrp6XRaRJRBXX4sYYmrXrDQVeLYx1+iVwpbJDNBSvL7hrwlWtWOs9F6UeX5A8RfP
	stCZ4u2lAvEEL4iqCiVxqFpfKf9xfWzd8t/b9BLhwNLob/CD3mupt6doz+qM2w4Bc7g/jY
	b2yJ/Mo1PF+LdU5NjBauW8aPNQBV66WhtoBrFjU2RunDe436GmJFlXJR5PHDvWYGw7zPD9
	y1W4X+VBfQapxRNsAcY0qxJaKNLlrjOMPZIczfpqM3NnIY2LdgtUTC+fINOHBw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Roshan Kumar <roshaen09@gmail.com>
Cc: linux-wpan@vger.kernel.org,  netdev@vger.kernel.org,  Alexander Aring
 <alex.aring@gmail.com>,  Stefan Schmidt <stefan@datenfreihafen.org>,
  Andrew Lunn <andrew+netdev@lunn.ch>,  "David S. Miller"
 <davem@davemloft.net>,  Eric Dumazet <edumazet@kernel.org>,  Jakub
 Kicinski <kuba@kernel.org>,  Paolo Abeni <pabeni@redhat.com>,  Yousef
 Alhouseen <alhouseenyousef@gmail.com>
Subject: Re: [PATCH net v2 0/2] ieee802154: hwsim: fix PIB lifetime during
 teardown and error unwind
In-Reply-To: <20261206080036.2769662-1-roshaen09@gmail.com> (Roshan Kumar's
	message of "Sun, 6 Dec 2026 13:30:34 +0530")
References: <20261206080036.2769662-1-roshaen09@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 08 Dec 2026 10:26:41 +0100
Message-ID: <87ld6086ni.fsf@bootlin.com>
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
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

On 06/12/2026 at 13:30:34 +0530, Roshan Kumar <roshaen09@gmail.com> wrote:

> Miquel asked me to forward Yousef's teardown fix after no v2 was posted.
> Patch 1 preserves Yousef's authorship and existing Signed-off-by. It moves
> the final PIB lookup and free after unregistering the hardware, uses
> rcu_access_pointer() as requested, and corrects the Fixes tag after check=
ing
> the file history.

Thanks for the respin. Looks good to me.

Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>

Cheers,
Miqu=C3=A8l
